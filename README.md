# Request Workflow App

A Flutter mobile application that simulates a real-world request and confirmation workflow with two distinct roles: End User and Receiver.

## 🎯 Features

### End User Features
- ✅ Create new requests by selecting multiple items
- ✅ Submit requests to the system
- ✅ View submitted requests with real-time status updates:
  - **Pending**: Request submitted, awaiting receiver review
  - **Confirmed**: All items confirmed by receiver
  - **Partially Fulfilled**: Some items confirmed, others reassigned
- ✅ Track real-time progress without Firebase

### Receiver Features
- ✅ View all new requests assigned to them
- ✅ Review requests item by item
- ✅ Confirm availability of items individually (Available/Not Available)
- ✅ Submit confirmation results
- ✅ Automatic status updates and reassignment of unconfirmed items

### System Features
- ✅ Role-based authentication (End User vs Receiver)
- ✅ Real-time updates via polling (WebSocket ready)
- ✅ Partial fulfillment handling with automatic reassignment
- ✅ Clean state management with Riverpod
- ✅ Professional, minimal UI design
- ✅ Comprehensive error handling
- ✅ Mock backend server with REST API

## 🏗️ Architecture

### Frontend (Flutter)
- **State Management**: Riverpod for clean, maintainable state management
- **Architecture**: Provider pattern with separation of concerns
- **UI**: Material Design 3 with clean, professional interface
- **Real-time**: Polling mechanism (easily extensible to WebSockets)

### Backend (Node.js/Express)
- **API**: RESTful endpoints for all operations
- **Real-time**: WebSocket support for live updates
- **Storage**: In-memory storage (easily replaceable with database)
- **CORS**: Enabled for cross-origin requests

## 📱 Screenshots & Demo

### Login Screen
- Simple authentication with demo accounts
- Role-based login (End User/Receiver)

### End User Flow
1. **Dashboard**: View all submitted requests with status
2. **Create Request**: Select items and quantities
3. **Real-time Updates**: See status changes instantly

### Receiver Flow
1. **Pending Requests**: View all requests awaiting review
2. **Item Review**: Confirm each item individually
3. **Status Updates**: Automatic request processing

## 🚀 Setup Instructions

### Prerequisites
- Flutter SDK (3.8.0 or higher)
- Node.js (16.0 or higher)
- Android Studio/VS Code with Flutter extensions

### Backend Setup
1. Navigate to backend directory:
   ```bash
   cd backend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the server:
   ```bash
   npm start
   ```
   
   The server will run on `http://localhost:3000`

### Flutter App Setup
1. Navigate to project root:
   ```bash
   cd request_workflow_app
   ```

2. Get Flutter dependencies:
   ```bash
   flutter pub get
   ```

3. Generate JSON serialization code:
   ```bash
   flutter packages pub run build_runner build
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## 🔐 Demo Accounts

| Role | Email | Password |
|------|-------|----------|
| End User | john@example.com | password123 |
| Receiver | jane@example.com | password123 |
| End User | bob@example.com | password123 |

## 🛠️ API Endpoints

### Authentication
- `POST /api/auth/login` - User login

### Items
- `GET /api/items` - Get available items for selection

### Requests
- `POST /api/requests` - Create new request
- `GET /api/requests/user/:userId` - Get user's requests
- `GET /api/requests/pending` - Get pending requests (for receivers)
- `PUT /api/requests/:requestId/confirm` - Update request confirmations
- `GET /api/requests` - Get all requests (demo endpoint)

### WebSocket Events
- `NEW_REQUEST` - Broadcast when new request is created
- `REQUEST_UPDATED` - Broadcast when request status changes

## 🏛️ Project Structure

```
request_workflow_app/
├── lib/
│   ├── models/                 # Data models with JSON serialization
│   │   ├── user.dart
│   │   ├── request.dart
│   │   └── request_item.dart
│   ├── services/               # Business logic services
│   │   ├── auth_service.dart
│   │   └── api_service.dart
│   ├── providers/              # Riverpod state management
│   │   ├── auth_provider.dart
│   │   └── request_provider.dart
│   ├── screens/                # UI screens
│   │   ├── auth/
│   │   ├── home/
│   │   ├── end_user/
│   │   └── receiver/
│   └── main.dart
├── backend/                    # Node.js backend server
│   ├── server.js
│   └── package.json
└── README.md
```

## 🔄 Workflow Process

1. **End User** creates a request with multiple items
2. **System** assigns request to available receiver
3. **Receiver** reviews each item individually
4. **Receiver** marks items as Available/Not Available
5. **System** processes the confirmation:
   - If all items confirmed → Status: **Confirmed**
   - If some items confirmed → Status: **Partially Fulfilled**
   - Unconfirmed items are automatically reassigned as new request
6. **End User** sees real-time status updates

## 🧪 Testing the App

### End User Testing
1. Login as `john@example.com`
2. Create a new request with multiple items
3. Submit the request
4. Check "My Requests" tab for status updates

### Receiver Testing
1. Login as `jane@example.com`
2. View pending requests
3. Review a request item by item
4. Submit confirmations
5. Observe automatic status updates

### Real-time Updates
1. Keep both End User and Receiver apps open
2. Create request as End User
3. Process request as Receiver
4. Watch real-time status changes

## 🎥 Demo Video

*[Demo video would be recorded showing the complete workflow]*

## 🔧 Technical Decisions

### State Management: Riverpod
- **Why**: Type-safe, compile-time dependency injection
- **Benefits**: Better testing, no BuildContext dependency, automatic disposal

### Real-time Updates: Polling
- **Current**: HTTP polling every few seconds
- **Future**: WebSocket implementation ready in backend
- **Reason**: Simpler implementation, reliable, easily upgradeable

### Backend: Node.js/Express
- **Why**: Quick setup, JSON-native, WebSocket support
- **Storage**: In-memory (production would use database)
- **API**: RESTful design with clear endpoints

### UI/UX Design
- **Material Design 3**: Modern, consistent interface
- **Minimal Design**: Focus on functionality over complexity
- **Professional Look**: Clean cards, proper spacing, intuitive navigation

## 🚀 Future Enhancements

- [ ] WebSocket real-time updates
- [ ] Push notifications
- [ ] Database integration (PostgreSQL/MongoDB)
- [ ] User management and registration
- [ ] Request history and analytics
- [ ] File attachments for requests
- [ ] Advanced filtering and search
- [ ] Multi-language support
- [ ] Dark mode theme

## 🐛 Known Issues

- None currently identified

## 📝 License

This project is created for educational/demonstration purposes.

---

**Built with ❤️ using Flutter & Node.js**