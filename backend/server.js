const express = require('express');
const cors = require('cors');
const WebSocket = require('ws');
const http = require('http');

const app = express();
const server = http.createServer(app);
const wss = new WebSocket.Server({ server });

// Middleware
app.use(cors());
app.use(express.json());

// Mock data storage
let requests = [];
let users = [
  { id: '1', name: 'John Doe', email: 'john@example.com', role: 'endUser' },
  { id: '2', name: 'Jane Smith', email: 'jane@example.com', role: 'receiver' },
  { id: '3', name: 'Bob Wilson', email: 'bob@example.com', role: 'endUser' }
];

let availableItems = [
  { id: '1', name: 'Laptop', description: 'Dell Laptop', quantity: 1 },
  { id: '2', name: 'Mouse', description: 'Wireless Mouse', quantity: 1 },
  { id: '3', name: 'Keyboard', description: 'Mechanical Keyboard', quantity: 1 },
  { id: '4', name: 'Monitor', description: '24 inch Monitor', quantity: 1 },
  { id: '5', name: 'Headphones', description: 'Noise Cancelling', quantity: 1 },
  { id: '6', name: 'Webcam', description: 'HD Webcam', quantity: 1 },
  { id: '7', name: 'Printer', description: 'Laser Printer', quantity: 1 },
  { id: '8', name: 'Scanner', description: 'Document Scanner', quantity: 1 }
];

// WebSocket connections
const clients = new Set();

wss.on('connection', (ws) => {
  clients.add(ws);
  console.log('Client connected');
  
  ws.on('close', () => {
    clients.delete(ws);
    console.log('Client disconnected');
  });
});

// Broadcast to all connected clients
function broadcast(data) {
  clients.forEach(client => {
    if (client.readyState === WebSocket.OPEN) {
      client.send(JSON.stringify(data));
    }
  });
}

// Routes

// Authentication
app.post('/api/auth/login', (req, res) => {
  const { email, password } = req.body;
  
  if (password !== 'password123') {
    return res.status(401).json({ error: 'Invalid credentials' });
  }
  
  const user = users.find(u => u.email === email);
  if (!user) {
    return res.status(404).json({ error: 'User not found' });
  }
  
  res.json({ user });
});

// Get available items
app.get('/api/items', (req, res) => {
  res.json(availableItems);
});

// Create request
app.post('/api/requests', (req, res) => {
  const { userId, userName, items } = req.body;
  
  const request = {
    id: Date.now().toString() + Math.random().toString(36).substr(2, 9),
    userId,
    userName,
    items: items.map(item => ({ ...item, status: 'pending' })),
    status: 'pending',
    createdAt: new Date().toISOString(),
    updatedAt: null,
    receiverId: null
  };
  
  requests.push(request);
  
  // Broadcast new request to all clients
  broadcast({
    type: 'NEW_REQUEST',
    data: request
  });
  
  res.status(201).json(request);
});

// Get user requests
app.get('/api/requests/user/:userId', (req, res) => {
  const { userId } = req.params;
  const userRequests = requests.filter(r => r.userId === userId);
  res.json(userRequests);
});

// Get pending requests
app.get('/api/requests/pending', (req, res) => {
  const pendingRequests = requests.filter(r => r.status === 'pending');
  res.json(pendingRequests);
});

// Update request confirmations
app.put('/api/requests/:requestId/confirm', (req, res) => {
  const { requestId } = req.params;
  const { receiverId, updatedItems } = req.body;
  
  const requestIndex = requests.findIndex(r => r.id === requestId);
  if (requestIndex === -1) {
    return res.status(404).json({ error: 'Request not found' });
  }
  
  const request = requests[requestIndex];
  
  // Determine new status
  const confirmedItems = updatedItems.filter(item => item.status === 'confirmed');
  const notAvailableItems = updatedItems.filter(item => item.status === 'notAvailable');
  
  let newStatus;
  if (confirmedItems.length === updatedItems.length) {
    newStatus = 'confirmed';
  } else if (confirmedItems.length > 0) {
    newStatus = 'partiallyFulfilled';
    
    // Create new request for unconfirmed items
    if (notAvailableItems.length > 0) {
      const newRequest = {
        id: Date.now().toString() + Math.random().toString(36).substr(2, 9),
        userId: request.userId,
        userName: request.userName,
        items: notAvailableItems.map(item => ({ ...item, status: 'pending' })),
        status: 'pending',
        createdAt: new Date().toISOString(),
        updatedAt: null,
        receiverId: null
      };
      requests.push(newRequest);
      
      // Broadcast new request
      broadcast({
        type: 'NEW_REQUEST',
        data: newRequest
      });
    }
  } else {
    newStatus = 'pending';
  }
  
  const updatedRequest = {
    ...request,
    items: updatedItems,
    status: newStatus,
    updatedAt: new Date().toISOString(),
    receiverId
  };
  
  requests[requestIndex] = updatedRequest;
  
  // Broadcast request update
  broadcast({
    type: 'REQUEST_UPDATED',
    data: updatedRequest
  });
  
  res.json(updatedRequest);
});

// Get all requests (for demo)
app.get('/api/requests', (req, res) => {
  res.json(requests);
});

const PORT = process.env.PORT || 3000;
server.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
  console.log(`WebSocket server running on ws://localhost:${PORT}`);
});