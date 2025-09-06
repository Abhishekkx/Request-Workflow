import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/request.dart';
import '../models/request_item.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

// Available items provider
final availableItemsProvider = FutureProvider<List<RequestItem>>((ref) {
  final apiService = ref.read(apiServiceProvider);
  return apiService.getAvailableItems();
});

// User requests provider
final userRequestsProvider = FutureProvider.family<List<Request>, String>((ref, userId) {
  final apiService = ref.read(apiServiceProvider);
  return apiService.getUserRequests(userId);
});

// Pending requests provider (for receivers)
final pendingRequestsProvider = FutureProvider<List<Request>>((ref) {
  final apiService = ref.read(apiServiceProvider);
  return apiService.getPendingRequests();
});

// Request creation provider
final requestCreationProvider = StateNotifierProvider<RequestCreationNotifier, AsyncValue<Request?>>((ref) {
  return RequestCreationNotifier(ref.read(apiServiceProvider));
});

class RequestCreationNotifier extends StateNotifier<AsyncValue<Request?>> {
  final ApiService _apiService;

  RequestCreationNotifier(this._apiService) : super(const AsyncValue.data(null));

  Future<void> createRequest(String userId, String userName, List<RequestItem> items) async {
    state = const AsyncValue.loading();
    try {
      final request = await _apiService.createRequest(userId, userName, items);
      state = AsyncValue.data(request);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  void reset() {
    state = const AsyncValue.data(null);
  }
}

// Request confirmation provider
final requestConfirmationProvider = StateNotifierProvider<RequestConfirmationNotifier, AsyncValue<Request?>>((ref) {
  return RequestConfirmationNotifier(ref.read(apiServiceProvider));
});

class RequestConfirmationNotifier extends StateNotifier<AsyncValue<Request?>> {
  final ApiService _apiService;

  RequestConfirmationNotifier(this._apiService) : super(const AsyncValue.data(null));

  Future<void> confirmRequest(String requestId, String receiverId, List<RequestItem> updatedItems) async {
    state = const AsyncValue.loading();
    try {
      final request = await _apiService.updateRequestConfirmations(requestId, receiverId, updatedItems);
      state = AsyncValue.data(request);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  void reset() {
    state = const AsyncValue.data(null);
  }
}