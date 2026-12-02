//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_upload_to_bucket_request.g.dart';

/// ContextUploadToBucketRequest
///
/// Properties:
/// * [name] - The object name under the prefix (no .., not hidden).
/// * [data] 
@BuiltValue()
abstract class ContextUploadToBucketRequest implements Built<ContextUploadToBucketRequest, ContextUploadToBucketRequestBuilder> {
  /// The object name under the prefix (no .., not hidden).
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'data')
  String get data;

  ContextUploadToBucketRequest._();

  factory ContextUploadToBucketRequest([void updates(ContextUploadToBucketRequestBuilder b)]) = _$ContextUploadToBucketRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextUploadToBucketRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextUploadToBucketRequest> get serializer => _$ContextUploadToBucketRequestSerializer();
}

class _$ContextUploadToBucketRequestSerializer implements PrimitiveSerializer<ContextUploadToBucketRequest> {
  @override
  final Iterable<Type> types = const [ContextUploadToBucketRequest, _$ContextUploadToBucketRequest];

  @override
  final String wireName = r'ContextUploadToBucketRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextUploadToBucketRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextUploadToBucketRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextUploadToBucketRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.data = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextUploadToBucketRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextUploadToBucketRequestBuilder();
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


