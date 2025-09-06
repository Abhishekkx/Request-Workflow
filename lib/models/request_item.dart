import 'package:json_annotation/json_annotation.dart';

part 'request_item.g.dart';

enum ItemStatus { pending, confirmed, notAvailable }

@JsonSerializable()
class RequestItem {
  final String id;
  final String name;
  final String description;
  final int quantity;
  final ItemStatus status;

  const RequestItem({
    required this.id,
    required this.name,
    required this.description,
    required this.quantity,
    this.status = ItemStatus.pending,
  });

  RequestItem copyWith({
    String? id,
    String? name,
    String? description,
    int? quantity,
    ItemStatus? status,
  }) {
    return RequestItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      quantity: quantity ?? this.quantity,
      status: status ?? this.status,
    );
  }

  factory RequestItem.fromJson(Map<String, dynamic> json) => _$RequestItemFromJson(json);
  Map<String, dynamic> toJson() => _$RequestItemToJson(this);
}