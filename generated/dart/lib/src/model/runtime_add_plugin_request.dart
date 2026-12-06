//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'runtime_add_plugin_request.g.dart';

/// RuntimeAddPluginRequest
///
/// Properties:
/// * [manifest] - An engine manifest
@BuiltValue()
abstract class RuntimeAddPluginRequest implements Built<RuntimeAddPluginRequest, RuntimeAddPluginRequestBuilder> {
  /// An engine manifest
  @BuiltValueField(wireName: r'manifest')
  JsonObject get manifest;

  RuntimeAddPluginRequest._();

  factory RuntimeAddPluginRequest([void updates(RuntimeAddPluginRequestBuilder b)]) = _$RuntimeAddPluginRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuntimeAddPluginRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuntimeAddPluginRequest> get serializer => _$RuntimeAddPluginRequestSerializer();
}

class _$RuntimeAddPluginRequestSerializer implements PrimitiveSerializer<RuntimeAddPluginRequest> {
  @override
  final Iterable<Type> types = const [RuntimeAddPluginRequest, _$RuntimeAddPluginRequest];

  @override
  final String wireName = r'RuntimeAddPluginRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuntimeAddPluginRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'manifest';
    yield serializers.serialize(
      object.manifest,
      specifiedType: const FullType(JsonObject),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RuntimeAddPluginRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuntimeAddPluginRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'manifest':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.manifest = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RuntimeAddPluginRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuntimeAddPluginRequestBuilder();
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


