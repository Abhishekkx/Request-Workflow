// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestItem _$RequestItemFromJson(Map<String, dynamic> json) => RequestItem(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  quantity: (json['quantity'] as num).toInt(),
  status:
      $enumDecodeNullable(_$ItemStatusEnumMap, json['status']) ??
      ItemStatus.pending,
);

Map<String, dynamic> _$RequestItemToJson(RequestItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'quantity': instance.quantity,
      'status': _$ItemStatusEnumMap[instance.status]!,
    };

const _$ItemStatusEnumMap = {
  ItemStatus.pending: 'pending',
  ItemStatus.confirmed: 'confirmed',
  ItemStatus.notAvailable: 'notAvailable',
};
