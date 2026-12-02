//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/context_chunk.dart';
import 'package:chatpanel/src/model/context_response_providers_value.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_response.g.dart';

/// ContextResponse
///
/// Properties:
/// * [query] 
/// * [chunks] 
/// * [tokens] 
/// * [dropped] - Ranked passages that did not fit max_tokens.
/// * [providers] 
/// * [reranked] 
/// * [ms] 
@BuiltValue()
abstract class ContextResponse implements Built<ContextResponse, ContextResponseBuilder> {
  @BuiltValueField(wireName: r'query')
  String? get query;

  @BuiltValueField(wireName: r'chunks')
  BuiltList<ContextChunk> get chunks;

  @BuiltValueField(wireName: r'tokens')
  int get tokens;

  /// Ranked passages that did not fit max_tokens.
  @BuiltValueField(wireName: r'dropped')
  BuiltList<String>? get dropped;

  @BuiltValueField(wireName: r'providers')
  BuiltMap<String, ContextResponseProvidersValue> get providers;

  @BuiltValueField(wireName: r'reranked')
  bool? get reranked;

  @BuiltValueField(wireName: r'ms')
  num? get ms;

  ContextResponse._();

  factory ContextResponse([void updates(ContextResponseBuilder b)]) = _$ContextResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextResponse> get serializer => _$ContextResponseSerializer();
}

class _$ContextResponseSerializer implements PrimitiveSerializer<ContextResponse> {
  @override
  final Iterable<Type> types = const [ContextResponse, _$ContextResponse];

  @override
  final String wireName = r'ContextResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.query != null) {
      yield r'query';
      yield serializers.serialize(
        object.query,
        specifiedType: const FullType(String),
      );
    }
    yield r'chunks';
    yield serializers.serialize(
      object.chunks,
      specifiedType: const FullType(BuiltList, [FullType(ContextChunk)]),
    );
    yield r'tokens';
    yield serializers.serialize(
      object.tokens,
      specifiedType: const FullType(int),
    );
    if (object.dropped != null) {
      yield r'dropped';
      yield serializers.serialize(
        object.dropped,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    yield r'providers';
    yield serializers.serialize(
      object.providers,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(ContextResponseProvidersValue)]),
    );
    if (object.reranked != null) {
      yield r'reranked';
      yield serializers.serialize(
        object.reranked,
        specifiedType: const FullType(bool),
      );
    }
    if (object.ms != null) {
      yield r'ms';
      yield serializers.serialize(
        object.ms,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'query':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.query = valueDes;
          break;
        case r'chunks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ContextChunk)]),
          ) as BuiltList<ContextChunk>;
          result.chunks.replace(valueDes);
          break;
        case r'tokens':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.tokens = valueDes;
          break;
        case r'dropped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.dropped.replace(valueDes);
          break;
        case r'providers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(ContextResponseProvidersValue)]),
          ) as BuiltMap<String, ContextResponseProvidersValue>;
          result.providers.replace(valueDes);
          break;
        case r'reranked':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reranked = valueDes;
          break;
        case r'ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.ms = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextResponseBuilder();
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


