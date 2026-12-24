//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_catalog_choice.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'kb_catalog_field_values_inner.g.dart';

/// KbCatalogFieldValuesInner
///
/// Properties:
/// * [value] 
/// * [meaning] 
@BuiltValue()
abstract class KbCatalogFieldValuesInner implements Built<KbCatalogFieldValuesInner, KbCatalogFieldValuesInnerBuilder> {
  /// One Of [KbCatalogChoice], [String]
  OneOf get oneOf;

  KbCatalogFieldValuesInner._();

  factory KbCatalogFieldValuesInner([void updates(KbCatalogFieldValuesInnerBuilder b)]) = _$KbCatalogFieldValuesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCatalogFieldValuesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCatalogFieldValuesInner> get serializer => _$KbCatalogFieldValuesInnerSerializer();
}

class _$KbCatalogFieldValuesInnerSerializer implements PrimitiveSerializer<KbCatalogFieldValuesInner> {
  @override
  final Iterable<Type> types = const [KbCatalogFieldValuesInner, _$KbCatalogFieldValuesInner];

  @override
  final String wireName = r'KbCatalogFieldValuesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCatalogFieldValuesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCatalogFieldValuesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  KbCatalogFieldValuesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCatalogFieldValuesInnerBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(String), FullType(KbCatalogChoice), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


