//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_prefer_group_one_of.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'kb_prefer_group.g.dart';

/// A step in the order of authority: a tag, several tags of equal standing, or `{ tags, always }`.
///
/// Properties:
/// * [tags] 
/// * [always] - An extraction reads this step even when an earlier one answered — for what amends it.
@BuiltValue()
abstract class KbPreferGroup implements Built<KbPreferGroup, KbPreferGroupBuilder> {
  /// One Of [BuiltList<String>], [KbPreferGroupOneOf], [String]
  OneOf get oneOf;

  KbPreferGroup._();

  factory KbPreferGroup([void updates(KbPreferGroupBuilder b)]) = _$KbPreferGroup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPreferGroupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPreferGroup> get serializer => _$KbPreferGroupSerializer();
}

class _$KbPreferGroupSerializer implements PrimitiveSerializer<KbPreferGroup> {
  @override
  final Iterable<Type> types = const [KbPreferGroup, _$KbPreferGroup];

  @override
  final String wireName = r'KbPreferGroup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPreferGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPreferGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  KbPreferGroup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPreferGroupBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(String), FullType(BuiltList, [FullType(String)]), FullType(KbPreferGroupOneOf), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


