//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/read_response.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_result.g.dart';

/// WebSearchResult
///
/// Properties:
/// * [rank] 
/// * [url] 
/// * [title] 
/// * [snippet] 
/// * [engine] - The engine that produced it (SearXNG: the first of `engines`; serp: the engine asked — `duckduckgo`, `startpage`, `bing`, or `api:<id>` for a search API such as `api:exa`). Since gateway 0.79.0 every result carries it; the provider id when nothing finer is known.
/// * [via] - The kind of door it came through: `gateway` · `searxng` · `api` (a search API) · `page` (a results page read) · `browser` (the person's own browser). A client meeting a value it does not know shows it as it is. Since gateway 0.79.0.
/// * [engines] - Every engine that returned it — SearXNG's own, or (since gateway 0.233.0) the engines a fan-out asked.
/// * [score] - SearXNG's fused score.
/// * [publishedDate] 
/// * [read] - Present for the top `read` results. Never on a researched search (`deep`), whose results carry `text`.
/// * [note] - A researched search (`deep`, gateway 0.245.0+): the source's date and how much of it was read, in the gateway's own words — and, for a page reached by following a link, the rank of the source that linked it.
/// * [state] - A researched search: how much of the source was read — `full` · `parts` (a long page: the passages that match the question) · `cut` (only its beginning could be read) · `engine` (not opened: the text the search engine sent) · `snippet` (it could not be read: the search snippet) · `unread` (not opened: the search snippet). A client meeting a value it does not know shows it as it is. Since gateway 0.245.0.
/// * [date] - A researched search: the source's date as `YYYY-MM-DD`, when the page or its result states one. Since gateway 0.245.0.
/// * [text] - A researched search: what was read of the page, for a `state` of `full`, `parts`, `cut` or `engine` — untrusted page text, as plain data. Absent for `snippet` and `unread`, whose words are in `snippet`. Since gateway 0.245.0.
@BuiltValue()
abstract class WebSearchResult implements Built<WebSearchResult, WebSearchResultBuilder> {
  @BuiltValueField(wireName: r'rank')
  int get rank;

  @BuiltValueField(wireName: r'url')
  String get url;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'snippet')
  String get snippet;

  /// The engine that produced it (SearXNG: the first of `engines`; serp: the engine asked — `duckduckgo`, `startpage`, `bing`, or `api:<id>` for a search API such as `api:exa`). Since gateway 0.79.0 every result carries it; the provider id when nothing finer is known.
  @BuiltValueField(wireName: r'engine')
  String? get engine;

  /// The kind of door it came through: `gateway` · `searxng` · `api` (a search API) · `page` (a results page read) · `browser` (the person's own browser). A client meeting a value it does not know shows it as it is. Since gateway 0.79.0.
  @BuiltValueField(wireName: r'via')
  String? get via;

  /// Every engine that returned it — SearXNG's own, or (since gateway 0.233.0) the engines a fan-out asked.
  @BuiltValueField(wireName: r'engines')
  BuiltList<String>? get engines;

  /// SearXNG's fused score.
  @BuiltValueField(wireName: r'score')
  num? get score;

  @BuiltValueField(wireName: r'publishedDate')
  String? get publishedDate;

  /// Present for the top `read` results. Never on a researched search (`deep`), whose results carry `text`.
  @BuiltValueField(wireName: r'read')
  ReadResponse? get read;

  /// A researched search (`deep`, gateway 0.245.0+): the source's date and how much of it was read, in the gateway's own words — and, for a page reached by following a link, the rank of the source that linked it.
  @BuiltValueField(wireName: r'note')
  String? get note;

  /// A researched search: how much of the source was read — `full` · `parts` (a long page: the passages that match the question) · `cut` (only its beginning could be read) · `engine` (not opened: the text the search engine sent) · `snippet` (it could not be read: the search snippet) · `unread` (not opened: the search snippet). A client meeting a value it does not know shows it as it is. Since gateway 0.245.0.
  @BuiltValueField(wireName: r'state')
  String? get state;

  /// A researched search: the source's date as `YYYY-MM-DD`, when the page or its result states one. Since gateway 0.245.0.
  @BuiltValueField(wireName: r'date')
  String? get date;

  /// A researched search: what was read of the page, for a `state` of `full`, `parts`, `cut` or `engine` — untrusted page text, as plain data. Absent for `snippet` and `unread`, whose words are in `snippet`. Since gateway 0.245.0.
  @BuiltValueField(wireName: r'text')
  String? get text;

  WebSearchResult._();

  factory WebSearchResult([void updates(WebSearchResultBuilder b)]) = _$WebSearchResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchResult> get serializer => _$WebSearchResultSerializer();
}

class _$WebSearchResultSerializer implements PrimitiveSerializer<WebSearchResult> {
  @override
  final Iterable<Type> types = const [WebSearchResult, _$WebSearchResult];

  @override
  final String wireName = r'WebSearchResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'rank';
    yield serializers.serialize(
      object.rank,
      specifiedType: const FullType(int),
    );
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
    yield r'snippet';
    yield serializers.serialize(
      object.snippet,
      specifiedType: const FullType(String),
    );
    if (object.engine != null) {
      yield r'engine';
      yield serializers.serialize(
        object.engine,
        specifiedType: const FullType(String),
      );
    }
    if (object.via != null) {
      yield r'via';
      yield serializers.serialize(
        object.via,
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
    if (object.publishedDate != null) {
      yield r'publishedDate';
      yield serializers.serialize(
        object.publishedDate,
        specifiedType: const FullType(String),
      );
    }
    if (object.read != null) {
      yield r'read';
      yield serializers.serialize(
        object.read,
        specifiedType: const FullType(ReadResponse),
      );
    }
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(String),
      );
    }
    if (object.state != null) {
      yield r'state';
      yield serializers.serialize(
        object.state,
        specifiedType: const FullType(String),
      );
    }
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(String),
      );
    }
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebSearchResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'rank':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rank = valueDes;
          break;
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
        case r'snippet':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.snippet = valueDes;
          break;
        case r'engine':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.engine = valueDes;
          break;
        case r'via':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.via = valueDes;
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
        case r'publishedDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.publishedDate = valueDes;
          break;
        case r'read':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ReadResponse),
          ) as ReadResponse?;
          if (valueDes == null) continue;
          result.read.replace(valueDes);
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.state = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.date = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebSearchResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchResultBuilder();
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


