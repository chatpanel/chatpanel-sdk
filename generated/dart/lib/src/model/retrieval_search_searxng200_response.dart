//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/retrieval_search_searxng200_response_results_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'retrieval_search_searxng200_response.g.dart';

/// RetrievalSearchSearxng200Response
///
/// Properties:
/// * [query] 
/// * [numberOfResults] 
/// * [results] 
/// * [answers] 
/// * [corrections] 
/// * [infoboxes] 
/// * [suggestions] 
/// * [unresponsiveEngines] 
@BuiltValue()
abstract class RetrievalSearchSearxng200Response implements Built<RetrievalSearchSearxng200Response, RetrievalSearchSearxng200ResponseBuilder> {
  @BuiltValueField(wireName: r'query')
  String get query;

  @BuiltValueField(wireName: r'number_of_results')
  int get numberOfResults;

  @BuiltValueField(wireName: r'results')
  BuiltList<RetrievalSearchSearxng200ResponseResultsInner> get results;

  @BuiltValueField(wireName: r'answers')
  BuiltList<String>? get answers;

  @BuiltValueField(wireName: r'corrections')
  BuiltList<String>? get corrections;

  @BuiltValueField(wireName: r'infoboxes')
  BuiltList<JsonObject>? get infoboxes;

  @BuiltValueField(wireName: r'suggestions')
  BuiltList<String>? get suggestions;

  @BuiltValueField(wireName: r'unresponsive_engines')
  BuiltList<BuiltList<String>>? get unresponsiveEngines;

  RetrievalSearchSearxng200Response._();

  factory RetrievalSearchSearxng200Response([void updates(RetrievalSearchSearxng200ResponseBuilder b)]) = _$RetrievalSearchSearxng200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RetrievalSearchSearxng200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RetrievalSearchSearxng200Response> get serializer => _$RetrievalSearchSearxng200ResponseSerializer();
}

class _$RetrievalSearchSearxng200ResponseSerializer implements PrimitiveSerializer<RetrievalSearchSearxng200Response> {
  @override
  final Iterable<Type> types = const [RetrievalSearchSearxng200Response, _$RetrievalSearchSearxng200Response];

  @override
  final String wireName = r'RetrievalSearchSearxng200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RetrievalSearchSearxng200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'query';
    yield serializers.serialize(
      object.query,
      specifiedType: const FullType(String),
    );
    yield r'number_of_results';
    yield serializers.serialize(
      object.numberOfResults,
      specifiedType: const FullType(int),
    );
    yield r'results';
    yield serializers.serialize(
      object.results,
      specifiedType: const FullType(BuiltList, [FullType(RetrievalSearchSearxng200ResponseResultsInner)]),
    );
    if (object.answers != null) {
      yield r'answers';
      yield serializers.serialize(
        object.answers,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.corrections != null) {
      yield r'corrections';
      yield serializers.serialize(
        object.corrections,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.infoboxes != null) {
      yield r'infoboxes';
      yield serializers.serialize(
        object.infoboxes,
        specifiedType: const FullType(BuiltList, [FullType(JsonObject)]),
      );
    }
    if (object.suggestions != null) {
      yield r'suggestions';
      yield serializers.serialize(
        object.suggestions,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.unresponsiveEngines != null) {
      yield r'unresponsive_engines';
      yield serializers.serialize(
        object.unresponsiveEngines,
        specifiedType: const FullType(BuiltList, [FullType(BuiltList, [FullType(String)])]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RetrievalSearchSearxng200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RetrievalSearchSearxng200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'query':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.query = valueDes;
          break;
        case r'number_of_results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.numberOfResults = valueDes;
          break;
        case r'results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(RetrievalSearchSearxng200ResponseResultsInner)]),
          ) as BuiltList<RetrievalSearchSearxng200ResponseResultsInner>;
          result.results.replace(valueDes);
          break;
        case r'answers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.answers.replace(valueDes);
          break;
        case r'corrections':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.corrections.replace(valueDes);
          break;
        case r'infoboxes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(JsonObject)]),
          ) as BuiltList<JsonObject>?;
          if (valueDes == null) continue;
          result.infoboxes.replace(valueDes);
          break;
        case r'suggestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.suggestions.replace(valueDes);
          break;
        case r'unresponsive_engines':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltList, [FullType(String)])]),
          ) as BuiltList<BuiltList<String>>?;
          if (valueDes == null) continue;
          result.unresponsiveEngines.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RetrievalSearchSearxng200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RetrievalSearchSearxng200ResponseBuilder();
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


