//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'kb_extract_request_steps.g.dart';

/// Absent or `false`: no record. Record in each field's `trace.steps` what every stage was given and passed on: what the search found and by which lanes, which passages the model was shown, what it proposed and why a value was refused (gateway 0.206.0+). `text` also keeps each call's `prompt` and the model's `answer`, word for word (gateway 0.210.0+).
@BuiltValue()
abstract class KbExtractRequestSteps implements Built<KbExtractRequestSteps, KbExtractRequestStepsBuilder> {
  /// One Of [String], [bool]
  OneOf get oneOf;

  KbExtractRequestSteps._();

  factory KbExtractRequestSteps([void updates(KbExtractRequestStepsBuilder b)]) = _$KbExtractRequestSteps;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractRequestStepsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractRequestSteps> get serializer => _$KbExtractRequestStepsSerializer();
}

class _$KbExtractRequestStepsSerializer implements PrimitiveSerializer<KbExtractRequestSteps> {
  @override
  final Iterable<Type> types = const [KbExtractRequestSteps, _$KbExtractRequestSteps];

  @override
  final String wireName = r'KbExtractRequestSteps';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractRequestSteps object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractRequestSteps object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  KbExtractRequestSteps deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractRequestStepsBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(bool), FullType(OneOf1Enum), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


