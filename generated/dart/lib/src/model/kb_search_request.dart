//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_prefer_group.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_filters.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_search_request.g.dart';

/// KbSearchRequest
///
/// Properties:
/// * [query] 
/// * [limit] 
/// * [hops] - Graph expansion of the best hits; 0 = off.
/// * [docs] - Only these documents.
/// * [queries] - The caller's own phrasings, searched too (a gateway before 0.259.0 reads the first 6).
/// * [about] - Only passages that name one of these - a model, a plan, a part number - by itself, in a range (`C-4 through C-9`) or as its family.
/// * [rerank] - `false`: skip the reranker.
/// * [tables] - Give each table passage its `table`, cell by cell, to draw it. `GET …/passages/{pid}` always has it.
/// * [count] - Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case.
/// * [budgetMs] 
/// * [filters] 
/// * [prefer] - The order of authority, over the base's own: each step down costs a passage a few places.
/// * [exclude] - Record ids never to answer with (`chat:…`) — the conversation that is asking.
@BuiltValue()
abstract class KbSearchRequest implements Built<KbSearchRequest, KbSearchRequestBuilder> {
  @BuiltValueField(wireName: r'query')
  String get query;

  @BuiltValueField(wireName: r'limit')
  int? get limit;

  /// Graph expansion of the best hits; 0 = off.
  @BuiltValueField(wireName: r'hops')
  int? get hops;

  /// Only these documents.
  @BuiltValueField(wireName: r'docs')
  BuiltList<String>? get docs;

  /// The caller's own phrasings, searched too (a gateway before 0.259.0 reads the first 6).
  @BuiltValueField(wireName: r'queries')
  BuiltList<String>? get queries;

  /// Only passages that name one of these - a model, a plan, a part number - by itself, in a range (`C-4 through C-9`) or as its family.
  @BuiltValueField(wireName: r'about')
  BuiltList<String>? get about;

  /// `false`: skip the reranker.
  @BuiltValueField(wireName: r'rerank')
  bool? get rerank;

  /// Give each table passage its `table`, cell by cell, to draw it. `GET …/passages/{pid}` always has it.
  @BuiltValueField(wireName: r'tables')
  bool? get tables;

  /// Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case.
  @BuiltValueField(wireName: r'count')
  BuiltList<String>? get count;

  @BuiltValueField(wireName: r'budgetMs')
  num? get budgetMs;

  @BuiltValueField(wireName: r'filters')
  KbFilters? get filters;

  /// The order of authority, over the base's own: each step down costs a passage a few places.
  @BuiltValueField(wireName: r'prefer')
  BuiltList<KbPreferGroup>? get prefer;

  /// Record ids never to answer with (`chat:…`) — the conversation that is asking.
  @BuiltValueField(wireName: r'exclude')
  BuiltList<String>? get exclude;

  KbSearchRequest._();

  factory KbSearchRequest([void updates(KbSearchRequestBuilder b)]) = _$KbSearchRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbSearchRequestBuilder b) => b
      ..limit = 10
      ..hops = 1
      ..rerank = true
      ..tables = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbSearchRequest> get serializer => _$KbSearchRequestSerializer();
}

class _$KbSearchRequestSerializer implements PrimitiveSerializer<KbSearchRequest> {
  @override
  final Iterable<Type> types = const [KbSearchRequest, _$KbSearchRequest];

  @override
  final String wireName = r'KbSearchRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbSearchRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'query';
    yield serializers.serialize(
      object.query,
      specifiedType: const FullType(String),
    );
    if (object.limit != null) {
      yield r'limit';
      yield serializers.serialize(
        object.limit,
        specifiedType: const FullType(int),
      );
    }
    if (object.hops != null) {
      yield r'hops';
      yield serializers.serialize(
        object.hops,
        specifiedType: const FullType(int),
      );
    }
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.queries != null) {
      yield r'queries';
      yield serializers.serialize(
        object.queries,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.about != null) {
      yield r'about';
      yield serializers.serialize(
        object.about,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.rerank != null) {
      yield r'rerank';
      yield serializers.serialize(
        object.rerank,
        specifiedType: const FullType(bool),
      );
    }
    if (object.tables != null) {
      yield r'tables';
      yield serializers.serialize(
        object.tables,
        specifiedType: const FullType(bool),
      );
    }
    if (object.count != null) {
      yield r'count';
      yield serializers.serialize(
        object.count,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.budgetMs != null) {
      yield r'budgetMs';
      yield serializers.serialize(
        object.budgetMs,
        specifiedType: const FullType(num),
      );
    }
    if (object.filters != null) {
      yield r'filters';
      yield serializers.serialize(
        object.filters,
        specifiedType: const FullType(KbFilters),
      );
    }
    if (object.prefer != null) {
      yield r'prefer';
      yield serializers.serialize(
        object.prefer,
        specifiedType: const FullType(BuiltList, [FullType(KbPreferGroup)]),
      );
    }
    if (object.exclude != null) {
      yield r'exclude';
      yield serializers.serialize(
        object.exclude,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbSearchRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbSearchRequestBuilder result,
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
        case r'limit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.limit = valueDes;
          break;
        case r'hops':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.hops = valueDes;
          break;
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.docs.replace(valueDes);
          break;
        case r'queries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.queries.replace(valueDes);
          break;
        case r'about':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.about.replace(valueDes);
          break;
        case r'rerank':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.rerank = valueDes;
          break;
        case r'tables':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.tables = valueDes;
          break;
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.count.replace(valueDes);
          break;
        case r'budgetMs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.budgetMs = valueDes;
          break;
        case r'filters':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbFilters),
          ) as KbFilters?;
          if (valueDes == null) continue;
          result.filters.replace(valueDes);
          break;
        case r'prefer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbPreferGroup)]),
          ) as BuiltList<KbPreferGroup>?;
          if (valueDes == null) continue;
          result.prefer.replace(valueDes);
          break;
        case r'exclude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.exclude.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbSearchRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbSearchRequestBuilder();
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


