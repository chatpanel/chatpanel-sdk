//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_remove200_response.g.dart';

/// ContextsRemove200Response
///
/// Properties:
/// * [ok] 
@BuiltValue()
abstract class ContextsRemove200Response implements Built<ContextsRemove200Response, ContextsRemove200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  ContextsRemove200Response._();

  factory ContextsRemove200Response([void updates(ContextsRemove200ResponseBuilder b)]) = _$ContextsRemove200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsRemove200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsRemove200Response> get serializer => _$ContextsRemove200ResponseSerializer();
}

class _$ContextsRemove200ResponseSerializer implements PrimitiveSerializer<ContextsRemove200Response> {
  @override
  final Iterable<Type> types = const [ContextsRemove200Response, _$ContextsRemove200Response];

  @override
  final String wireName = r'ContextsRemove200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsRemove200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsRemove200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsRemove200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextsRemove200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsRemove200ResponseBuilder();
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


