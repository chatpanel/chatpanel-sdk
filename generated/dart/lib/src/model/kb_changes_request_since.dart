//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/date.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'kb_changes_request_since.g.dart';

/// A date, or a time in ms. Without it, everything.
@BuiltValue()
abstract class KbChangesRequestSince implements Built<KbChangesRequestSince, KbChangesRequestSinceBuilder> {
  /// One Of [Date], [int]
  OneOf get oneOf;

  KbChangesRequestSince._();

  factory KbChangesRequestSince([void updates(KbChangesRequestSinceBuilder b)]) = _$KbChangesRequestSince;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesRequestSinceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesRequestSince> get serializer => _$KbChangesRequestSinceSerializer();
}

class _$KbChangesRequestSinceSerializer implements PrimitiveSerializer<KbChangesRequestSince> {
  @override
  final Iterable<Type> types = const [KbChangesRequestSince, _$KbChangesRequestSince];

  @override
  final String wireName = r'KbChangesRequestSince';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesRequestSince object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesRequestSince object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  KbChangesRequestSince deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesRequestSinceBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(Date), FullType(int), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


