//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/retrieval_search_tavily200_response_results_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'retrieval_search_tavily200_response.g.dart';

/// RetrievalSearchTavily200Response
///
/// Properties:
/// * [query] 
/// * [answer] 
/// * [images] 
/// * [followUpQuestions] 
/// * [responseTime] 
/// * [results] 
@BuiltValue()
abstract class RetrievalSearchTavily200Response implements Built<RetrievalSearchTavily200Response, RetrievalSearchTavily200ResponseBuilder> {
  @BuiltValueField(wireName: r'query')
  String get query;

  @BuiltValueField(wireName: r'answer')
  String? get answer;

  @BuiltValueField(wireName: r'images')
  BuiltList<String>? get images;

  @BuiltValueField(wireName: r'follow_up_questions')
  BuiltList<String>? get followUpQuestions;

  @BuiltValueField(wireName: r'response_time')
  num get responseTime;

  @BuiltValueField(wireName: r'results')
  BuiltList<RetrievalSearchTavily200ResponseResultsInner> get results;

  RetrievalSearchTavily200Response._();

  factory RetrievalSearchTavily200Response([void updates(RetrievalSearchTavily200ResponseBuilder b)]) = _$RetrievalSearchTavily200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RetrievalSearchTavily200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RetrievalSearchTavily200Response> get serializer => _$RetrievalSearchTavily200ResponseSerializer();
}

class _$RetrievalSearchTavily200ResponseSerializer implements PrimitiveSerializer<RetrievalSearchTavily200Response> {
  @override
  final Iterable<Type> types = const [RetrievalSearchTavily200Response, _$RetrievalSearchTavily200Response];

  @override
  final String wireName = r'RetrievalSearchTavily200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RetrievalSearchTavily200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'query';
    yield serializers.serialize(
      object.query,
      specifiedType: const FullType(String),
    );
    if (object.answer != null) {
      yield r'answer';
      yield serializers.serialize(
        object.answer,
        specifiedType: const FullType(String),
      );
    }
    if (object.images != null) {
      yield r'images';
      yield serializers.serialize(
        object.images,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.followUpQuestions != null) {
      yield r'follow_up_questions';
      yield serializers.serialize(
        object.followUpQuestions,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    yield r'response_time';
    yield serializers.serialize(
      object.responseTime,
      specifiedType: const FullType(num),
    );
    yield r'results';
    yield serializers.serialize(
      object.results,
      specifiedType: const FullType(BuiltList, [FullType(RetrievalSearchTavily200ResponseResultsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RetrievalSearchTavily200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RetrievalSearchTavily200ResponseBuilder result,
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
        case r'answer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.answer = valueDes;
          break;
        case r'images':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.images.replace(valueDes);
          break;
        case r'follow_up_questions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.followUpQuestions.replace(valueDes);
          break;
        case r'response_time':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.responseTime = valueDes;
          break;
        case r'results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(RetrievalSearchTavily200ResponseResultsInner)]),
          ) as BuiltList<RetrievalSearchTavily200ResponseResultsInner>;
          result.results.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RetrievalSearchTavily200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RetrievalSearchTavily200ResponseBuilder();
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


