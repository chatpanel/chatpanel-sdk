//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_test_provider200_response.g.dart';

/// ContextTestProvider200Response
///
/// Properties:
/// * [ok] 
/// * [error] 
/// * [status] 
@BuiltValue()
abstract class ContextTestProvider200Response implements Built<ContextTestProvider200Response, ContextTestProvider200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'error')
  String? get error;

  @BuiltValueField(wireName: r'status')
  int? get status;

  ContextTestProvider200Response._();

  factory ContextTestProvider200Response([void updates(ContextTestProvider200ResponseBuilder b)]) = _$ContextTestProvider200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextTestProvider200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextTestProvider200Response> get serializer => _$ContextTestProvider200ResponseSerializer();
}

class _$ContextTestProvider200ResponseSerializer implements PrimitiveSerializer<ContextTestProvider200Response> {
  @override
  final Iterable<Type> types = const [ContextTestProvider200Response, _$ContextTestProvider200Response];

  @override
  final String wireName = r'ContextTestProvider200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextTestProvider200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType(String),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextTestProvider200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextTestProvider200ResponseBuilder result,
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
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextTestProvider200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextTestProvider200ResponseBuilder();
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


