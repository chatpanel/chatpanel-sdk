//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/web_search_inquiry_findings_inner.dart';
import 'package:chatpanel/src/model/web_search_inquiry_differ_inner.dart';
import 'package:chatpanel/src/model/web_search_inquiry_agree_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'web_search_inquiry.g.dart';

/// What a researched search (`deep`) did — counts, the queries asked and the verdict. Nothing a page wrote is in it but the figures under `agree` and `differ`.
///
/// Properties:
/// * [queries] - Every query that was asked, in order — the question as written first.
/// * [rounds] - Rounds of searching and reading.
/// * [read] - Pages opened and read (`full`, `parts` or `cut`).
/// * [hops] - Pages reached by following one link from an index page.
/// * [covered] - Whether what was read carries the question — the model's verdict when there is one, else the rule's (the share of the question's words the pages read carry).
/// * [verdict] - `yes`, `partly` or `no` when a model on the host judged the pages; empty when none did. The gateway's own route asks no model (0.245.x): empty.
/// * [share] - The share of the question's words the pages read carry. Absent when nothing came back.
/// * [agree] - Figures the question is about that two or more sources state.
/// * [differ] - One unit with different values across sources — offered to be checked, never settled here.
/// * [findings] - What the inbound cleaner met in the pages, by code and count only — never the text.
/// * [flagged] - How many times the cleaner found text addressed to an assistant rather than a reader (the `addressed-to-assistant` finding). The text is still returned, as data.
/// * [ms] 
@BuiltValue()
abstract class WebSearchInquiry implements Built<WebSearchInquiry, WebSearchInquiryBuilder> {
  /// Every query that was asked, in order — the question as written first.
  @BuiltValueField(wireName: r'queries')
  BuiltList<String> get queries;

  /// Rounds of searching and reading.
  @BuiltValueField(wireName: r'rounds')
  int? get rounds;

  /// Pages opened and read (`full`, `parts` or `cut`).
  @BuiltValueField(wireName: r'read')
  int get read;

  /// Pages reached by following one link from an index page.
  @BuiltValueField(wireName: r'hops')
  int? get hops;

  /// Whether what was read carries the question — the model's verdict when there is one, else the rule's (the share of the question's words the pages read carry).
  @BuiltValueField(wireName: r'covered')
  bool? get covered;

  /// `yes`, `partly` or `no` when a model on the host judged the pages; empty when none did. The gateway's own route asks no model (0.245.x): empty.
  @BuiltValueField(wireName: r'verdict')
  String? get verdict;

  /// The share of the question's words the pages read carry. Absent when nothing came back.
  @BuiltValueField(wireName: r'share')
  num? get share;

  /// Figures the question is about that two or more sources state.
  @BuiltValueField(wireName: r'agree')
  BuiltList<WebSearchInquiryAgreeInner>? get agree;

  /// One unit with different values across sources — offered to be checked, never settled here.
  @BuiltValueField(wireName: r'differ')
  BuiltList<WebSearchInquiryDifferInner>? get differ;

  /// What the inbound cleaner met in the pages, by code and count only — never the text.
  @BuiltValueField(wireName: r'findings')
  BuiltList<WebSearchInquiryFindingsInner>? get findings;

  /// How many times the cleaner found text addressed to an assistant rather than a reader (the `addressed-to-assistant` finding). The text is still returned, as data.
  @BuiltValueField(wireName: r'flagged')
  int? get flagged;

  @BuiltValueField(wireName: r'ms')
  num? get ms;

  WebSearchInquiry._();

  factory WebSearchInquiry([void updates(WebSearchInquiryBuilder b)]) = _$WebSearchInquiry;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebSearchInquiryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebSearchInquiry> get serializer => _$WebSearchInquirySerializer();
}

class _$WebSearchInquirySerializer implements PrimitiveSerializer<WebSearchInquiry> {
  @override
  final Iterable<Type> types = const [WebSearchInquiry, _$WebSearchInquiry];

  @override
  final String wireName = r'WebSearchInquiry';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebSearchInquiry object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'queries';
    yield serializers.serialize(
      object.queries,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.rounds != null) {
      yield r'rounds';
      yield serializers.serialize(
        object.rounds,
        specifiedType: const FullType(int),
      );
    }
    yield r'read';
    yield serializers.serialize(
      object.read,
      specifiedType: const FullType(int),
    );
    if (object.hops != null) {
      yield r'hops';
      yield serializers.serialize(
        object.hops,
        specifiedType: const FullType(int),
      );
    }
    if (object.covered != null) {
      yield r'covered';
      yield serializers.serialize(
        object.covered,
        specifiedType: const FullType(bool),
      );
    }
    if (object.verdict != null) {
      yield r'verdict';
      yield serializers.serialize(
        object.verdict,
        specifiedType: const FullType(String),
      );
    }
    if (object.share != null) {
      yield r'share';
      yield serializers.serialize(
        object.share,
        specifiedType: const FullType(num),
      );
    }
    if (object.agree != null) {
      yield r'agree';
      yield serializers.serialize(
        object.agree,
        specifiedType: const FullType(BuiltList, [FullType(WebSearchInquiryAgreeInner)]),
      );
    }
    if (object.differ != null) {
      yield r'differ';
      yield serializers.serialize(
        object.differ,
        specifiedType: const FullType(BuiltList, [FullType(WebSearchInquiryDifferInner)]),
      );
    }
    if (object.findings != null) {
      yield r'findings';
      yield serializers.serialize(
        object.findings,
        specifiedType: const FullType(BuiltList, [FullType(WebSearchInquiryFindingsInner)]),
      );
    }
    if (object.flagged != null) {
      yield r'flagged';
      yield serializers.serialize(
        object.flagged,
        specifiedType: const FullType(int),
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
    WebSearchInquiry object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebSearchInquiryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'queries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.queries.replace(valueDes);
          break;
        case r'rounds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rounds = valueDes;
          break;
        case r'read':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.read = valueDes;
          break;
        case r'hops':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.hops = valueDes;
          break;
        case r'covered':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.covered = valueDes;
          break;
        case r'verdict':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.verdict = valueDes;
          break;
        case r'share':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.share = valueDes;
          break;
        case r'agree':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(WebSearchInquiryAgreeInner)]),
          ) as BuiltList<WebSearchInquiryAgreeInner>?;
          if (valueDes == null) continue;
          result.agree.replace(valueDes);
          break;
        case r'differ':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(WebSearchInquiryDifferInner)]),
          ) as BuiltList<WebSearchInquiryDifferInner>?;
          if (valueDes == null) continue;
          result.differ.replace(valueDes);
          break;
        case r'findings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(WebSearchInquiryFindingsInner)]),
          ) as BuiltList<WebSearchInquiryFindingsInner>?;
          if (valueDes == null) continue;
          result.findings.replace(valueDes);
          break;
        case r'flagged':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.flagged = valueDes;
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
  WebSearchInquiry deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebSearchInquiryBuilder();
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


