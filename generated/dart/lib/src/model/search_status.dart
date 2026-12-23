//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/search_trail_resting.dart';
import 'package:chatpanel/src/model/search_status_browser.dart';
import 'package:chatpanel/src/model/search_status_engines_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_status.g.dart';

/// SearchStatus
///
/// Properties:
/// * [engines] 
/// * [order] - The person's pins, first to last.
/// * [spread] 
/// * [fanout] 
/// * [resting] 
/// * [searxng] - `off` · `unknown` · `ready` · `down`.
/// * [browser] 
@BuiltValue()
abstract class SearchStatus implements Built<SearchStatus, SearchStatusBuilder> {
  @BuiltValueField(wireName: r'engines')
  BuiltList<SearchStatusEnginesInner> get engines;

  /// The person's pins, first to last.
  @BuiltValueField(wireName: r'order')
  BuiltList<String> get order;

  @BuiltValueField(wireName: r'spread')
  bool? get spread;

  @BuiltValueField(wireName: r'fanout')
  SearchStatusFanoutEnum get fanout;
  // enum fanoutEnum {  auto,  always,  never,  };

  @BuiltValueField(wireName: r'resting')
  BuiltList<SearchTrailResting>? get resting;

  /// `off` · `unknown` · `ready` · `down`.
  @BuiltValueField(wireName: r'searxng')
  String? get searxng;

  @BuiltValueField(wireName: r'browser')
  SearchStatusBrowser? get browser;

  SearchStatus._();

  factory SearchStatus([void updates(SearchStatusBuilder b)]) = _$SearchStatus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchStatusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchStatus> get serializer => _$SearchStatusSerializer();
}

class _$SearchStatusSerializer implements PrimitiveSerializer<SearchStatus> {
  @override
  final Iterable<Type> types = const [SearchStatus, _$SearchStatus];

  @override
  final String wireName = r'SearchStatus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'engines';
    yield serializers.serialize(
      object.engines,
      specifiedType: const FullType(BuiltList, [FullType(SearchStatusEnginesInner)]),
    );
    yield r'order';
    yield serializers.serialize(
      object.order,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.spread != null) {
      yield r'spread';
      yield serializers.serialize(
        object.spread,
        specifiedType: const FullType(bool),
      );
    }
    yield r'fanout';
    yield serializers.serialize(
      object.fanout,
      specifiedType: const FullType(SearchStatusFanoutEnum),
    );
    if (object.resting != null) {
      yield r'resting';
      yield serializers.serialize(
        object.resting,
        specifiedType: const FullType(BuiltList, [FullType(SearchTrailResting)]),
      );
    }
    if (object.searxng != null) {
      yield r'searxng';
      yield serializers.serialize(
        object.searxng,
        specifiedType: const FullType(String),
      );
    }
    if (object.browser != null) {
      yield r'browser';
      yield serializers.serialize(
        object.browser,
        specifiedType: const FullType(SearchStatusBrowser),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SearchStatusBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'engines':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(SearchStatusEnginesInner)]),
          ) as BuiltList<SearchStatusEnginesInner>;
          result.engines.replace(valueDes);
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.order.replace(valueDes);
          break;
        case r'spread':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.spread = valueDes;
          break;
        case r'fanout':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SearchStatusFanoutEnum),
          ) as SearchStatusFanoutEnum;
          result.fanout = valueDes;
          break;
        case r'resting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(SearchTrailResting)]),
          ) as BuiltList<SearchTrailResting>?;
          if (valueDes == null) continue;
          result.resting.replace(valueDes);
          break;
        case r'searxng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.searxng = valueDes;
          break;
        case r'browser':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SearchStatusBrowser),
          ) as SearchStatusBrowser?;
          if (valueDes == null) continue;
          result.browser.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SearchStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchStatusBuilder();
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


class SearchStatusFanoutEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'auto')
  static const SearchStatusFanoutEnum auto = _$searchStatusFanoutEnum_auto;
  @BuiltValueEnumConst(wireName: r'always')
  static const SearchStatusFanoutEnum always = _$searchStatusFanoutEnum_always;
  @BuiltValueEnumConst(wireName: r'never')
  static const SearchStatusFanoutEnum never = _$searchStatusFanoutEnum_never;

  static Serializer<SearchStatusFanoutEnum> get serializer => _$searchStatusFanoutEnumSerializer;

  const SearchStatusFanoutEnum._(String name): super(name);

  static BuiltSet<SearchStatusFanoutEnum> get values => _$searchStatusFanoutEnumValues;
  static SearchStatusFanoutEnum valueOf(String name) => _$searchStatusFanoutEnumValueOf(name);
}

