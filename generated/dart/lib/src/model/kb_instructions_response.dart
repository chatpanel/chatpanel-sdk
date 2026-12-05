//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_instructions.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_instructions_response.g.dart';

/// KbInstructionsResponse
///
/// Properties:
/// * [instructions] 
@BuiltValue()
abstract class KbInstructionsResponse implements Built<KbInstructionsResponse, KbInstructionsResponseBuilder> {
  @BuiltValueField(wireName: r'instructions')
  KbInstructions get instructions;

  KbInstructionsResponse._();

  factory KbInstructionsResponse([void updates(KbInstructionsResponseBuilder b)]) = _$KbInstructionsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbInstructionsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbInstructionsResponse> get serializer => _$KbInstructionsResponseSerializer();
}

class _$KbInstructionsResponseSerializer implements PrimitiveSerializer<KbInstructionsResponse> {
  @override
  final Iterable<Type> types = const [KbInstructionsResponse, _$KbInstructionsResponse];

  @override
  final String wireName = r'KbInstructionsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbInstructionsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'instructions';
    yield serializers.serialize(
      object.instructions,
      specifiedType: const FullType(KbInstructions),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbInstructionsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbInstructionsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'instructions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbInstructions),
          ) as KbInstructions;
          result.instructions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbInstructionsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbInstructionsResponseBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


