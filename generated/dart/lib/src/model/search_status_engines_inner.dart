//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/search_status_engines_inner_allowance.dart';
import 'package:chatpanel/src/model/search_status_engines_inner_windows_value.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_status_engines_inner.g.dart';

/// SearchStatusEnginesInner
///
/// Properties:
/// * [id] - `searxng`, a results page (`bing`, `duckduckgo`…) or `api:<id>`.
/// * [name] 
/// * [kind] 
/// * [enabled] 
/// * [pinned] - The person put it here; otherwise its place is Auto (its score).
/// * [score] 
/// * [success] 
/// * [searches] 
/// * [ms] 
/// * [lastFailure] 
/// * [lastFailureAt] 
/// * [windows] 
/// * [allowance] 
/// * [restingUntil] 
/// * [reason] 
@BuiltValue()
abstract class SearchStatusEnginesInner implements Built<SearchStatusEnginesInner, SearchStatusEnginesInnerBuilder> {
  /// `searxng`, a results page (`bing`, `duckduckgo`…) or `api:<id>`.
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'kind')
  String get kind;

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  /// The person put it here; otherwise its place is Auto (its score).
  @BuiltValueField(wireName: r'pinned')
  bool get pinned;

  @BuiltValueField(wireName: r'score')
  num? get score;

  @BuiltValueField(wireName: r'success')
  num? get success;

  @BuiltValueField(wireName: r'searches')
  int? get searches;

  @BuiltValueField(wireName: r'ms')
  num? get ms;

  @BuiltValueField(wireName: r'lastFailure')
  String? get lastFailure;

  @BuiltValueField(wireName: r'lastFailureAt')
  int? get lastFailureAt;

  @BuiltValueField(wireName: r'windows')
  BuiltMap<String, SearchStatusEnginesInnerWindowsValue>? get windows;

  @BuiltValueField(wireName: r'allowance')
  SearchStatusEnginesInnerAllowance? get allowance;

  @BuiltValueField(wireName: r'restingUntil')
  int? get restingUntil;

  @BuiltValueField(wireName: r'reason')
  String? get reason;

  SearchStatusEnginesInner._();

  factory SearchStatusEnginesInner([void updates(SearchStatusEnginesInnerBuilder b)]) = _$SearchStatusEnginesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchStatusEnginesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchStatusEnginesInner> get serializer => _$SearchStatusEnginesInnerSerializer();
}

class _$SearchStatusEnginesInnerSerializer implements PrimitiveSerializer<SearchStatusEnginesInner> {
  @override
  final Iterable<Type> types = const [SearchStatusEnginesInner, _$SearchStatusEnginesInner];

  @override
  final String wireName = r'SearchStatusEnginesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchStatusEnginesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(String),
    );
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    yield r'pinned';
    yield serializers.serialize(
      object.pinned,
      specifiedType: const FullType(bool),
    );
    if (object.score != null) {
      yield r'score';
      yield serializers.serialize(
        object.score,
        specifiedType: const FullType(num),
      );
    }
    if (object.success != null) {
      yield r'success';
      yield serializers.serialize(
        object.success,
        specifiedType: const FullType(num),
      );
    }
    if (object.searches != null) {
      yield r'searches';
      yield serializers.serialize(
        object.searches,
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
    if (object.lastFailure != null) {
      yield r'lastFailure';
      yield serializers.serialize(
        object.lastFailure,
        specifiedType: const FullType(String),
      );
    }
    if (object.lastFailureAt != null) {
      yield r'lastFailureAt';
      yield serializers.serialize(
        object.lastFailureAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.windows != null) {
      yield r'windows';
      yield serializers.serialize(
        object.windows,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(SearchStatusEnginesInnerWindowsValue)]),
      );
    }
    if (object.allowance != null) {
      yield r'allowance';
      yield serializers.serialize(
        object.allowance,
        specifiedType: const FullType(SearchStatusEnginesInnerAllowance),
      );
    }
    if (object.restingUntil != null) {
      yield r'restingUntil';
      yield serializers.serialize(
        object.restingUntil,
        specifiedType: const FullType(int),
      );
    }
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchStatusEnginesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SearchStatusEnginesInnerBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.kind = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'pinned':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.pinned = valueDes;
          break;
        case r'score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.score = valueDes;
          break;
        case r'success':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.success = valueDes;
          break;
        case r'searches':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.searches = valueDes;
          break;
        case r'ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.ms = valueDes;
          break;
        case r'lastFailure':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lastFailure = valueDes;
          break;
        case r'lastFailureAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.lastFailureAt = valueDes;
          break;
        case r'windows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(SearchStatusEnginesInnerWindowsValue)]),
          ) as BuiltMap<String, SearchStatusEnginesInnerWindowsValue>?;
          if (valueDes == null) continue;
          result.windows.replace(valueDes);
          break;
        case r'allowance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SearchStatusEnginesInnerAllowance),
          ) as SearchStatusEnginesInnerAllowance?;
          if (valueDes == null) continue;
          result.allowance.replace(valueDes);
          break;
        case r'restingUntil':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.restingUntil = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SearchStatusEnginesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchStatusEnginesInnerBuilder();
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


