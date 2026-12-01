//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'knowledge_sync_request.g.dart';

/// KnowledgeSyncRequest
///
/// Properties:
/// * [path] - The folder (absolute
/// * [include] - Only these file types, e.g. [\"md\", \"pdf\"].
/// * [name] - The base's name when the sync makes it.
@BuiltValue()
abstract class KnowledgeSyncRequest implements Built<KnowledgeSyncRequest, KnowledgeSyncRequestBuilder> {
  /// The folder (absolute
  @BuiltValueField(wireName: r'path')
  String get path;

  /// Only these file types, e.g. [\"md\", \"pdf\"].
  @BuiltValueField(wireName: r'include')
  BuiltList<String>? get include;

  /// The base's name when the sync makes it.
  @BuiltValueField(wireName: r'name')
  String? get name;

  KnowledgeSyncRequest._();

  factory KnowledgeSyncRequest([void updates(KnowledgeSyncRequestBuilder b)]) = _$KnowledgeSyncRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KnowledgeSyncRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KnowledgeSyncRequest> get serializer => _$KnowledgeSyncRequestSerializer();
}

class _$KnowledgeSyncRequestSerializer implements PrimitiveSerializer<KnowledgeSyncRequest> {
  @override
  final Iterable<Type> types = const [KnowledgeSyncRequest, _$KnowledgeSyncRequest];

  @override
  final String wireName = r'KnowledgeSyncRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KnowledgeSyncRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'path';
    yield serializers.serialize(
      object.path,
      specifiedType: const FullType(String),
    );
    if (object.include != null) {
      yield r'include';
      yield serializers.serialize(
        object.include,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KnowledgeSyncRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KnowledgeSyncRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.path = valueDes;
          break;
        case r'include':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.include.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KnowledgeSyncRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KnowledgeSyncRequestBuilder();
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


