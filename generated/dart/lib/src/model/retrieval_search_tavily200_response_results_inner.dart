//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'retrieval_search_tavily200_response_results_inner.g.dart';

/// RetrievalSearchTavily200ResponseResultsInner
///
/// Properties:
/// * [title] 
/// * [url] 
/// * [content] 
/// * [score] 
/// * [rawContent] 
@BuiltValue()
abstract class RetrievalSearchTavily200ResponseResultsInner implements Built<RetrievalSearchTavily200ResponseResultsInner, RetrievalSearchTavily200ResponseResultsInnerBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'url')
  String get url;

  @BuiltValueField(wireName: r'content')
  String get content;

  @BuiltValueField(wireName: r'score')
  num get score;

  @BuiltValueField(wireName: r'raw_content')
  String? get rawContent;

  RetrievalSearchTavily200ResponseResultsInner._();

  factory RetrievalSearchTavily200ResponseResultsInner([void updates(RetrievalSearchTavily200ResponseResultsInnerBuilder b)]) = _$RetrievalSearchTavily200ResponseResultsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RetrievalSearchTavily200ResponseResultsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RetrievalSearchTavily200ResponseResultsInner> get serializer => _$RetrievalSearchTavily200ResponseResultsInnerSerializer();
}

class _$RetrievalSearchTavily200ResponseResultsInnerSerializer implements PrimitiveSerializer<RetrievalSearchTavily200ResponseResultsInner> {
  @override
  final Iterable<Type> types = const [RetrievalSearchTavily200ResponseResultsInner, _$RetrievalSearchTavily200ResponseResultsInner];

  @override
  final String wireName = r'RetrievalSearchTavily200ResponseResultsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RetrievalSearchTavily200ResponseResultsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
    yield r'content';
    yield serializers.serialize(
      object.content,
      specifiedType: const FullType(String),
    );
    yield r'score';
    yield serializers.serialize(
      object.score,
      specifiedType: const FullType(num),
    );
    if (object.rawContent != null) {
      yield r'raw_content';
      yield serializers.serialize(
        object.rawContent,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RetrievalSearchTavily200ResponseResultsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RetrievalSearchTavily200ResponseResultsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        case r'content':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.content = valueDes;
          break;
        case r'score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.score = valueDes;
          break;
        case r'raw_content':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rawContent = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RetrievalSearchTavily200ResponseResultsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RetrievalSearchTavily200ResponseResultsInnerBuilder();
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


