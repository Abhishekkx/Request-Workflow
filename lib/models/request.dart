import 'package:json_annotation/json_annotation.dart';
import 'request_item.dart';

part 'request.g.dart';

enum RequestStatus { pending, confirmed, partiallyFulfilled }

@JsonSerializable()
class Request {
  final String id;
  final String userId;
  final String userName;
  final List<RequestItem> items;
  final RequestStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? receiverId;

  const Request({
    required this.id,
    required this.userId,
    required this.userName,
    required this.items,
    this.status = RequestStatus.pending,
    required this.createdAt,
    this.updatedAt,
    this.receiverId,
  });

  Request copyWith({
    String? id,
    String? userId,
    String? userName,
    List<RequestItem>? items,
    RequestStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? receiverId,
  }) {
    return Request(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      items: items ?? this.items,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      receiverId: receiverId ?? this.receiverId,
    );
  }

  factory Request.fromJson(Map<String, dynamic> json) => _$RequestFromJson(json);
  Map<String, dynamic> toJson() => _$RequestToJson(this);
}