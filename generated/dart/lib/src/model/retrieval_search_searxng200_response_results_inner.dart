//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'retrieval_search_searxng200_response_results_inner.g.dart';

/// RetrievalSearchSearxng200ResponseResultsInner
///
/// Properties:
/// * [url] 
/// * [title] 
/// * [content] 
/// * [engine] 
/// * [engines] 
/// * [score] 
/// * [category] 
@BuiltValue()
abstract class RetrievalSearchSearxng200ResponseResultsInner implements Built<RetrievalSearchSearxng200ResponseResultsInner, RetrievalSearchSearxng200ResponseResultsInnerBuilder> {
  @BuiltValueField(wireName: r'url')
  String get url;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'content')
  String get content;

  @BuiltValueField(wireName: r'engine')
  String? get engine;

  @BuiltValueField(wireName: r'engines')
  BuiltList<String>? get engines;

  @BuiltValueField(wireName: r'score')
  num? get score;

  @BuiltValueField(wireName: r'category')
  String? get category;

  RetrievalSearchSearxng200ResponseResultsInner._();

  factory RetrievalSearchSearxng200ResponseResultsInner([void updates(RetrievalSearchSearxng200ResponseResultsInnerBuilder b)]) = _$RetrievalSearchSearxng200ResponseResultsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RetrievalSearchSearxng200ResponseResultsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RetrievalSearchSearxng200ResponseResultsInner> get serializer => _$RetrievalSearchSearxng200ResponseResultsInnerSerializer();
}

class _$RetrievalSearchSearxng200ResponseResultsInnerSerializer implements PrimitiveSerializer<RetrievalSearchSearxng200ResponseResultsInner> {
  @override
  final Iterable<Type> types = const [RetrievalSearchSearxng200ResponseResultsInner, _$RetrievalSearchSearxng200ResponseResultsInner];

  @override
  final String wireName = r'RetrievalSearchSearxng200ResponseResultsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RetrievalSearchSearxng200ResponseResultsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'content';
    yield serializers.serialize(
      object.content,
      specifiedType: const FullType(String),
    );
    if (object.engine != null) {
      yield r'engine';
      yield serializers.serialize(
        object.engine,
        specifiedType: const FullType(String),
      );
    }
    if (object.engines != null) {
      yield r'engines';
      yield serializers.serialize(
        object.engines,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.score != null) {
      yield r'score';
      yield serializers.serialize(
        object.score,
        specifiedType: const FullType(num),
      );
    }
    if (object.category != null) {
      yield r'category';
      yield serializers.serialize(
        object.category,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RetrievalSearchSearxng200ResponseResultsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RetrievalSearchSearxng200ResponseResultsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'content':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.content = valueDes;
          break;
        case r'engine':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.engine = valueDes;
          break;
        case r'engines':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.engines.replace(valueDes);
          break;
        case r'score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.score = valueDes;
          break;
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.category = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RetrievalSearchSearxng200ResponseResultsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RetrievalSearchSearxng200ResponseResultsInnerBuilder();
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


