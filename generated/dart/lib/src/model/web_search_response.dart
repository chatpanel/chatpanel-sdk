//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/web_search_response_page.dart';
import 'package:chatpanel/src/model/web_search_result.dart';
import 'package:chatpanel/src/model/web_search_response_fanout.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/web_search_inquiry.dart';
import 'package:chatpanel/src/model/search_trail.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_response.g.dart';

/// WebSearchResponse
///
/// Properties:
/// * [results] 
/// * [answers] - SearXNG's direct answers, when it had any.
/// * [suggestions] 
/// * [engines] - What was actually asked.
/// * [unresponsive] - SearXNG engines that did not answer.
/// * [redacted] - Layer-1 redaction removed something from the query.
/// * [query] - The query as sent, when `redacted`.
/// * [provider] 
/// * [ms] 
/// * [trail] 
/// * [fanout] 
/// * [page] 
/// * [lead] - A researched search (`deep`, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway's own words, for a caller to put OUTSIDE whatever it marks as page text.
/// * [compare] - A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source's rank. Absent when there is nothing to compare. Since gateway 0.245.0.
/// * [inquiry] - Present on a researched search (`deep`) only. Since gateway 0.245.0.
@BuiltValue()
abstract class WebSearchResponse implements Built<WebSearchResponse, WebSearchResponseBuilder> {
  @BuiltValueField(wireName: r'results')
  BuiltList<WebSearchResult> get results;

  /// SearXNG's direct answers, when it had any.
  @BuiltValueField(wireName: r'answers')
  BuiltList<String>? get answers;

  @BuiltValueField(wireName: r'suggestions')
  BuiltList<String>? get suggestions;

  /// What was actually asked.
  @BuiltValueField(wireName: r'engines')
  BuiltList<String>? get engines;

  /// SearXNG engines that did not answer.
  @BuiltValueField(wireName: r'unresponsive')
  BuiltList<String>? get unresponsive;

  /// Layer-1 redaction removed something from the query.
  @BuiltValueField(wireName: r'redacted')
  bool? get redacted;

  /// The query as sent, when `redacted`.
  @BuiltValueField(wireName: r'query')
  String? get query;

  @BuiltValueField(wireName: r'provider')
  String get provider;

  @BuiltValueField(wireName: r'ms')
  num get ms;

  @BuiltValueField(wireName: r'trail')
  SearchTrail? get trail;

  @BuiltValueField(wireName: r'fanout')
  WebSearchResponseFanout? get fanout;

  @BuiltValueField(wireName: r'page')
  WebSearchResponsePage? get page;

  /// A researched search (`deep`, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway's own words, for a caller to put OUTSIDE whatever it marks as page text.
  @BuiltValueField(wireName: r'lead')
  String? get lead;

  /// A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source's rank. Absent when there is nothing to compare. Since gateway 0.245.0.
  @BuiltValueField(wireName: r'compare')
  String? get compare;

  /// Present on a researched search (`deep`) only. Since gateway 0.245.0.
  @BuiltValueField(wireName: r'inquiry')
  WebSearchInquiry? get inquiry;

  WebSearchResponse._();

  factory WebSearchResponse([void updates(WebSearchResponseBuilder b)]) = _$WebSearchResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchResponse> get serializer => _$WebSearchResponseSerializer();
}

class _$WebSearchResponseSerializer implements PrimitiveSerializer<WebSearchResponse> {
  @override
  final Iterable<Type> types = const [WebSearchResponse, _$WebSearchResponse];

  @override
  final String wireName = r'WebSearchResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'results';
    yield serializers.serialize(
      object.results,
      specifiedType: const FullType(BuiltList, [FullType(WebSearchResult)]),
    );
    if (object.answers != null) {
      yield r'answers';
      yield serializers.serialize(
        object.answers,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.suggestions != null) {
      yield r'suggestions';
      yield serializers.serialize(
        object.suggestions,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.engines != null) {
      yield r'engines';
      yield serializers.serialize(
        object.engines,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.unresponsive != null) {
      yield r'unresponsive';
      yield serializers.serialize(
        object.unresponsive,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.redacted != null) {
      yield r'redacted';
      yield serializers.serialize(
        object.redacted,
        specifiedType: const FullType(bool),
      );
    }
    if (object.query != null) {
      yield r'query';
      yield serializers.serialize(
        object.query,
        specifiedType: const FullType(String),
      );
    }
    yield r'provider';
    yield serializers.serialize(
      object.provider,
      specifiedType: const FullType(String),
    );
    yield r'ms';
    yield serializers.serialize(
      object.ms,
      specifiedType: const FullType(num),
    );
    if (object.trail != null) {
      yield r'trail';
      yield serializers.serialize(
        object.trail,
        specifiedType: const FullType(SearchTrail),
      );
    }
    if (object.fanout != null) {
      yield r'fanout';
      yield serializers.serialize(
        object.fanout,
        specifiedType: const FullType(WebSearchResponseFanout),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(WebSearchResponsePage),
      );
    }
    if (object.lead != null) {
      yield r'lead';
      yield serializers.serialize(
        object.lead,
        specifiedType: const FullType(String),
      );
    }
    if (object.compare != null) {
      yield r'compare';
      yield serializers.serialize(
        object.compare,
        specifiedType: const FullType(String),
      );
    }
    if (object.inquiry != null) {
      yield r'inquiry';
      yield serializers.serialize(
        object.inquiry,
        specifiedType: const FullType(WebSearchInquiry),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebSearchResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(WebSearchResult)]),
          ) as BuiltList<WebSearchResult>;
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
        case r'suggestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.suggestions.replace(valueDes);
          break;
        case r'engines':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.engines.replace(valueDes);
          break;
        case r'unresponsive':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.unresponsive.replace(valueDes);
          break;
        case r'redacted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.redacted = valueDes;
          break;
        case r'query':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.query = valueDes;
          break;
        case r'provider':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.provider = valueDes;
          break;
        case r'ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.ms = valueDes;
          break;
        case r'trail':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SearchTrail),
          ) as SearchTrail?;
          if (valueDes == null) continue;
          result.trail.replace(valueDes);
          break;
        case r'fanout':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(WebSearchResponseFanout),
          ) as WebSearchResponseFanout?;
          if (valueDes == null) continue;
          result.fanout.replace(valueDes);
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(WebSearchResponsePage),
          ) as WebSearchResponsePage?;
          if (valueDes == null) continue;
          result.page.replace(valueDes);
          break;
        case r'lead':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lead = valueDes;
          break;
        case r'compare':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.compare = valueDes;
          break;
        case r'inquiry':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(WebSearchInquiry),
          ) as WebSearchInquiry?;
          if (valueDes == null) continue;
          result.inquiry.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebSearchResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchResponseBuilder();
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


