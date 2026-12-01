//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_suggest200_response_suggestions_inner.g.dart';

/// ContextsSuggest200ResponseSuggestionsInner
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [score] 
/// * [why] 
@BuiltValue()
abstract class ContextsSuggest200ResponseSuggestionsInner implements Built<ContextsSuggest200ResponseSuggestionsInner, ContextsSuggest200ResponseSuggestionsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'score')
  num get score;

  @BuiltValueField(wireName: r'why')
  String get why;

  ContextsSuggest200ResponseSuggestionsInner._();

  factory ContextsSuggest200ResponseSuggestionsInner([void updates(ContextsSuggest200ResponseSuggestionsInnerBuilder b)]) = _$ContextsSuggest200ResponseSuggestionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsSuggest200ResponseSuggestionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsSuggest200ResponseSuggestionsInner> get serializer => _$ContextsSuggest200ResponseSuggestionsInnerSerializer();
}

class _$ContextsSuggest200ResponseSuggestionsInnerSerializer implements PrimitiveSerializer<ContextsSuggest200ResponseSuggestionsInner> {
  @override
  final Iterable<Type> types = const [ContextsSuggest200ResponseSuggestionsInner, _$ContextsSuggest200ResponseSuggestionsInner];

  @override
  final String wireName = r'ContextsSuggest200ResponseSuggestionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsSuggest200ResponseSuggestionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'score';
    yield serializers.serialize(
      object.score,
      specifiedType: const FullType(num),
    );
    yield r'why';
    yield serializers.serialize(
      object.why,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsSuggest200ResponseSuggestionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsSuggest200ResponseSuggestionsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.score = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.why = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextsSuggest200ResponseSuggestionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsSuggest200ResponseSuggestionsInnerBuilder();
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


