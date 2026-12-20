//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_policy.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_policy_response.g.dart';

/// KbPolicyResponse
///
/// Properties:
/// * [policy] 
@BuiltValue()
abstract class KbPolicyResponse implements Built<KbPolicyResponse, KbPolicyResponseBuilder> {
  @BuiltValueField(wireName: r'policy')
  KbPolicy? get policy;

  KbPolicyResponse._();

  factory KbPolicyResponse([void updates(KbPolicyResponseBuilder b)]) = _$KbPolicyResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPolicyResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPolicyResponse> get serializer => _$KbPolicyResponseSerializer();
}

class _$KbPolicyResponseSerializer implements PrimitiveSerializer<KbPolicyResponse> {
  @override
  final Iterable<Type> types = const [KbPolicyResponse, _$KbPolicyResponse];

  @override
  final String wireName = r'KbPolicyResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPolicyResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'policy';
    yield object.policy == null ? null : serializers.serialize(
      object.policy,
      specifiedType: const FullType.nullable(KbPolicy),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPolicyResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbPolicyResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'policy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbPolicy),
          ) as KbPolicy?;
          if (valueDes == null) continue;
          result.policy.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbPolicyResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPolicyResponseBuilder();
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


