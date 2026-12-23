//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_response_page.g.dart';

/// What a results page read in a browser said beside its results (since gateway 0.243.0): bounded plain text and its related searches — never markup, never an address. Untrusted, as the results are.
///
/// Properties:
/// * [engine] - The engine whose results page it was.
/// * [text] 
/// * [related] 
@BuiltValue()
abstract class WebSearchResponsePage implements Built<WebSearchResponsePage, WebSearchResponsePageBuilder> {
  /// The engine whose results page it was.
  @BuiltValueField(wireName: r'engine')
  String get engine;

  @BuiltValueField(wireName: r'text')
  String? get text;

  @BuiltValueField(wireName: r'related')
  BuiltList<String>? get related;

  WebSearchResponsePage._();

  factory WebSearchResponsePage([void updates(WebSearchResponsePageBuilder b)]) = _$WebSearchResponsePage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchResponsePageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchResponsePage> get serializer => _$WebSearchResponsePageSerializer();
}

class _$WebSearchResponsePageSerializer implements PrimitiveSerializer<WebSearchResponsePage> {
  @override
  final Iterable<Type> types = const [WebSearchResponsePage, _$WebSearchResponsePage];

  @override
  final String wireName = r'WebSearchResponsePage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchResponsePage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'engine';
    yield serializers.serialize(
      object.engine,
      specifiedType: const FullType(String),
    );
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.related != null) {
      yield r'related';
      yield serializers.serialize(
        object.related,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebSearchResponsePage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchResponsePageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'engine':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.engine = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        case r'related':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.related.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebSearchResponsePage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchResponsePageBuilder();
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


