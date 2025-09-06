import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/request.dart';
import '../../models/request_item.dart';
import '../../providers/request_provider.dart';

class RequestReviewScreen extends ConsumerStatefulWidget {
  final Request request;
  final String receiverId;

  const RequestReviewScreen({
    super.key,
    required this.request,
    required this.receiverId,
  });

  @override
  ConsumerState<RequestReviewScreen> createState() => _RequestReviewScreenState();
}

class _RequestReviewScreenState extends ConsumerState<RequestReviewScreen> {
  late List<RequestItem> _reviewItems;
  bool _allReviewed = false;

  @override
  void initState() {
    super.initState();
    _reviewItems = widget.request.items.map((item) => item).toList();
    _checkAllReviewed();
  }

  void _checkAllReviewed() {
    _allReviewed = _reviewItems.every((item) => item.status != ItemStatus.pending);
  }

  @override
  Widget build(BuildContext context) {
    final requestConfirmation = ref.watch(requestConfirmationProvider);

    ref.listen(requestConfirmationProvider, (previous, next) {
      next.whenOrNull(
        data: (request) {
          if (request != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Request processed successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            ref.read(requestConfirmationProvider.notifier).reset();
            // Refresh pending requests
            ref.invalidate(pendingRequestsProvider);
            Navigator.of(context).pop();
          }
        },
        error: (error, stack) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $error'),
              backgroundColor: Colors.red,
            ),
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Review Request #${widget.request.id.substring(widget.request.id.length - 6)}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Request Details',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('From: ${widget.request.userName}'),
                    Text('Created: ${_formatDate(widget.request.createdAt)}'),
                    Text('Items: ${widget.request.items.length}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Review Items:',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _reviewItems.length,
                itemBuilder: (context, index) {
                  final item = _reviewItems[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      item.description,
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      'Quantity: ${item.quantity}',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              _buildStatusIcon(item.status),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: item.status == ItemStatus.confirmed
                                      ? null
                                      : () => _updateItemStatus(index, ItemStatus.confirmed),
                                  icon: const Icon(Icons.check),
                                  label: const Text('Available'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: item.status == ItemStatus.confirmed
                                        ? Colors.green
                                        : null,
                                    foregroundColor: item.status == ItemStatus.confirmed
                                        ? Colors.white
                                        : null,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: item.status == ItemStatus.notAvailable
                                      ? null
                                      : () => _updateItemStatus(index, ItemStatus.notAvailable),
                                  icon: const Icon(Icons.close),
                                  label: const Text('Not Available'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: item.status == ItemStatus.notAvailable
                                        ? Colors.red
                                        : null,
                                    foregroundColor: item.status == ItemStatus.notAvailable
                                        ? Colors.white
                                        : null,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (!_allReviewed || requestConfirmation.isLoading)
                          ? null
                          : _submitReview,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: requestConfirmation.isLoading
                          ? const CircularProgressIndicator()
                          : const Text('Submit Review'),
                    ),
                  ),
                  if (!_allReviewed)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        'Please review all items before submitting',
                        style: TextStyle(
                          color: Colors.orange[700],
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIcon(ItemStatus status) {
    switch (status) {
      case ItemStatus.pending:
        return const Icon(Icons.schedule, color: Colors.orange, size: 32);
      case ItemStatus.confirmed:
        return const Icon(Icons.check_circle, color: Colors.green, size: 32);
      case ItemStatus.notAvailable:
        return const Icon(Icons.cancel, color: Colors.red, size: 32);
    }
  }

  void _updateItemStatus(int index, ItemStatus status) {
    setState(() {
      _reviewItems[index] = _reviewItems[index].copyWith(status: status);
      _checkAllReviewed();
    });
  }

  void _submitReview() {
    ref.read(requestConfirmationProvider.notifier).confirmRequest(
      widget.request.id,
      widget.receiverId,
      _reviewItems,
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}