import 'dart:math';
import '../models/request.dart';
import '../models/request_item.dart';

class ApiService {
  // Mock data storage
  static final List<Request> _requests = [];
  static final List<RequestItem> _availableItems = [
    RequestItem(id: '1', name: 'Laptop', description: 'Dell Laptop', quantity: 1),
    RequestItem(id: '2', name: 'Mouse', description: 'Wireless Mouse', quantity: 1),
    RequestItem(id: '3', name: 'Keyboard', description: 'Mechanical Keyboard', quantity: 1),
    RequestItem(id: '4', name: 'Monitor', description: '24 inch Monitor', quantity: 1),
    RequestItem(id: '5', name: 'Headphones', description: 'Noise Cancelling', quantity: 1),
    RequestItem(id: '6', name: 'Webcam', description: 'HD Webcam', quantity: 1),
    RequestItem(id: '7', name: 'Printer', description: 'Laser Printer', quantity: 1),
    RequestItem(id: '8', name: 'Scanner', description: 'Document Scanner', quantity: 1),
  ];

  // Get available items for selection
  Future<List<RequestItem>> getAvailableItems() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    return _availableItems;
  }

  // Create a new request
  Future<Request> createRequest(String userId, String userName, List<RequestItem> items) async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate network delay
    
    final request = Request(
      id: _generateId(),
      userId: userId,
      userName: userName,
      items: items,
      status: RequestStatus.pending,
      createdAt: DateTime.now(),
    );
    
    _requests.add(request);
    return request;
  }

  // Get requests for end user
  Future<List<Request>> getUserRequests(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _requests.where((r) => r.userId == userId).toList();
  }

  // Get pending requests for receiver
  Future<List<Request>> getPendingRequests() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _requests.where((r) => r.status == RequestStatus.pending).toList();
  }

  // Update request with confirmations
  Future<Request> updateRequestConfirmations(
    String requestId,
    String receiverId,
    List<RequestItem> updatedItems,
  ) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    final requestIndex = _requests.indexWhere((r) => r.id == requestId);
    if (requestIndex == -1) throw Exception('Request not found');
    
    final request = _requests[requestIndex];
    
    // Determine new status
    final confirmedItems = updatedItems.where((item) => item.status == ItemStatus.confirmed).toList();
    final notAvailableItems = updatedItems.where((item) => item.status == ItemStatus.notAvailable).toList();
    
    RequestStatus newStatus;
    if (confirmedItems.length == updatedItems.length) {
      newStatus = RequestStatus.confirmed;
    } else if (confirmedItems.isNotEmpty) {
      newStatus = RequestStatus.partiallyFulfilled;
      
      // Create new request for unconfirmed items
      if (notAvailableItems.isNotEmpty) {
        final newRequest = Request(
          id: _generateId(),
          userId: request.userId,
          userName: request.userName,
          items: notAvailableItems.map((item) => item.copyWith(status: ItemStatus.pending)).toList(),
          status: RequestStatus.pending,
          createdAt: DateTime.now(),
        );
        _requests.add(newRequest);
      }
    } else {
      newStatus = RequestStatus.pending;
    }
    
    final updatedRequest = request.copyWith(
      items: updatedItems,
      status: newStatus,
      updatedAt: DateTime.now(),
      receiverId: receiverId,
    );
    
    _requests[requestIndex] = updatedRequest;
    return updatedRequest;
  }

  // Get all requests (for demo purposes)
  Future<List<Request>> getAllRequests() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_requests);
  }

  String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString() + 
           Random().nextInt(1000).toString();
  }
}