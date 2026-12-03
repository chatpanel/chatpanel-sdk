//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'destination_input_models.g.dart';

/// DestinationInputModels
@BuiltValue()
abstract class DestinationInputModels implements Built<DestinationInputModels, DestinationInputModelsBuilder> {
  /// One Of [BuiltList<String>], [String]
  OneOf get oneOf;

  DestinationInputModels._();

  factory DestinationInputModels([void updates(DestinationInputModelsBuilder b)]) = _$DestinationInputModels;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DestinationInputModelsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DestinationInputModels> get serializer => _$DestinationInputModelsSerializer();
}

class _$DestinationInputModelsSerializer implements PrimitiveSerializer<DestinationInputModels> {
  @override
  final Iterable<Type> types = const [DestinationInputModels, _$DestinationInputModels];

  @override
  final String wireName = r'DestinationInputModels';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DestinationInputModels object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    DestinationInputModels object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  DestinationInputModels deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DestinationInputModelsBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(BuiltList, [FullType(String)]), FullType(String), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


