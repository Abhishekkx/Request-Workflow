# Backend Server

Simple Node.js/Express server for the Request Workflow App.

## Quick Start

1. Install dependencies:
   ```bash
   npm install
   ```

2. Start the server:
   ```bash
   npm start
   ```

3. Server will be available at:
   - HTTP API: `http://localhost:3000`
   - WebSocket: `ws://localhost:3000`

## API Endpoints

- `POST /api/auth/login` - Login
- `GET /api/items` - Get available items
- `POST /api/requests` - Create request
- `GET /api/requests/user/:userId` - Get user requests
- `GET /api/requests/pending` - Get pending requests
- `PUT /api/requests/:requestId/confirm` - Confirm request

## Demo Data

The server includes mock users and items for testing.