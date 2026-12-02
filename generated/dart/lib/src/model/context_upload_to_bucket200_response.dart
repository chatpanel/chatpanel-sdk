//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_upload_to_bucket200_response.g.dart';

/// ContextUploadToBucket200Response
///
/// Properties:
/// * [ok] 
/// * [key] 
/// * [building] 
@BuiltValue()
abstract class ContextUploadToBucket200Response implements Built<ContextUploadToBucket200Response, ContextUploadToBucket200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'key')
  String? get key;

  @BuiltValueField(wireName: r'building')
  bool? get building;

  ContextUploadToBucket200Response._();

  factory ContextUploadToBucket200Response([void updates(ContextUploadToBucket200ResponseBuilder b)]) = _$ContextUploadToBucket200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextUploadToBucket200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextUploadToBucket200Response> get serializer => _$ContextUploadToBucket200ResponseSerializer();
}

class _$ContextUploadToBucket200ResponseSerializer implements PrimitiveSerializer<ContextUploadToBucket200Response> {
  @override
  final Iterable<Type> types = const [ContextUploadToBucket200Response, _$ContextUploadToBucket200Response];

  @override
  final String wireName = r'ContextUploadToBucket200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextUploadToBucket200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    if (object.key != null) {
      yield r'key';
      yield serializers.serialize(
        object.key,
        specifiedType: const FullType(String),
      );
    }
    if (object.building != null) {
      yield r'building';
      yield serializers.serialize(
        object.building,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextUploadToBucket200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextUploadToBucket200ResponseBuilder result,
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
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.key = valueDes;
          break;
        case r'building':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.building = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextUploadToBucket200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextUploadToBucket200ResponseBuilder();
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


