//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_chunk_source.g.dart';

/// ContextChunkSource
///
/// Properties:
/// * [type] - kb, web, bedrock, gw.
/// * [provider] - The base id, the engine, the provider id.
/// * [uri] - kb://<base>/<passage>, a web url, an s3:// location.
/// * [name] 
/// * [gateway] - The other gateway that answered, when one did.
@BuiltValue()
abstract class ContextChunkSource implements Built<ContextChunkSource, ContextChunkSourceBuilder> {
  /// kb, web, bedrock, gw.
  @BuiltValueField(wireName: r'type')
  String get type;

  /// The base id, the engine, the provider id.
  @BuiltValueField(wireName: r'provider')
  String get provider;

  /// kb://<base>/<passage>, a web url, an s3:// location.
  @BuiltValueField(wireName: r'uri')
  String? get uri;

  @BuiltValueField(wireName: r'name')
  String? get name;

  /// The other gateway that answered, when one did.
  @BuiltValueField(wireName: r'gateway')
  String? get gateway;

  ContextChunkSource._();

  factory ContextChunkSource([void updates(ContextChunkSourceBuilder b)]) = _$ContextChunkSource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextChunkSourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextChunkSource> get serializer => _$ContextChunkSourceSerializer();
}

class _$ContextChunkSourceSerializer implements PrimitiveSerializer<ContextChunkSource> {
  @override
  final Iterable<Type> types = const [ContextChunkSource, _$ContextChunkSource];

  @override
  final String wireName = r'ContextChunkSource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextChunkSource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'provider';
    yield serializers.serialize(
      object.provider,
      specifiedType: const FullType(String),
    );
    if (object.uri != null) {
      yield r'uri';
      yield serializers.serialize(
        object.uri,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.gateway != null) {
      yield r'gateway';
      yield serializers.serialize(
        object.gateway,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextChunkSource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextChunkSourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'provider':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.provider = valueDes;
          break;
        case r'uri':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.uri = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'gateway':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.gateway = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextChunkSource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextChunkSourceBuilder();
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


