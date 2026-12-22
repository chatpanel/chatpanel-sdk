//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_status_engines_inner_allowance.g.dart';

/// SearchStatusEnginesInnerAllowance
///
/// Properties:
/// * [left] 
/// * [limit] 
/// * [resetAt] 
/// * [source_] 
/// * [period] 
/// * [reserve] 
@BuiltValue()
abstract class SearchStatusEnginesInnerAllowance implements Built<SearchStatusEnginesInnerAllowance, SearchStatusEnginesInnerAllowanceBuilder> {
  @BuiltValueField(wireName: r'left')
  int? get left;

  @BuiltValueField(wireName: r'limit')
  int? get limit;

  @BuiltValueField(wireName: r'resetAt')
  int? get resetAt;

  @BuiltValueField(wireName: r'source')
  SearchStatusEnginesInnerAllowanceSource_Enum? get source_;
  // enum source_Enum {  provider,  counted,  };

  @BuiltValueField(wireName: r'period')
  String? get period;

  @BuiltValueField(wireName: r'reserve')
  bool? get reserve;

  SearchStatusEnginesInnerAllowance._();

  factory SearchStatusEnginesInnerAllowance([void updates(SearchStatusEnginesInnerAllowanceBuilder b)]) = _$SearchStatusEnginesInnerAllowance;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchStatusEnginesInnerAllowanceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchStatusEnginesInnerAllowance> get serializer => _$SearchStatusEnginesInnerAllowanceSerializer();
}

class _$SearchStatusEnginesInnerAllowanceSerializer implements PrimitiveSerializer<SearchStatusEnginesInnerAllowance> {
  @override
  final Iterable<Type> types = const [SearchStatusEnginesInnerAllowance, _$SearchStatusEnginesInnerAllowance];

  @override
  final String wireName = r'SearchStatusEnginesInnerAllowance';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchStatusEnginesInnerAllowance object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.left != null) {
      yield r'left';
      yield serializers.serialize(
        object.left,
        specifiedType: const FullType(int),
      );
    }
    if (object.limit != null) {
      yield r'limit';
      yield serializers.serialize(
        object.limit,
        specifiedType: const FullType(int),
      );
    }
    if (object.resetAt != null) {
      yield r'resetAt';
      yield serializers.serialize(
        object.resetAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType(SearchStatusEnginesInnerAllowanceSource_Enum),
      );
    }
    if (object.period != null) {
      yield r'period';
      yield serializers.serialize(
        object.period,
        specifiedType: const FullType(String),
      );
    }
    if (object.reserve != null) {
      yield r'reserve';
      yield serializers.serialize(
        object.reserve,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchStatusEnginesInnerAllowance object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SearchStatusEnginesInnerAllowanceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'left':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.left = valueDes;
          break;
        case r'limit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.limit = valueDes;
          break;
        case r'resetAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.resetAt = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SearchStatusEnginesInnerAllowanceSource_Enum),
          ) as SearchStatusEnginesInnerAllowanceSource_Enum?;
          if (valueDes == null) continue;
          result.source_ = valueDes;
          break;
        case r'period':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.period = valueDes;
          break;
        case r'reserve':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reserve = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SearchStatusEnginesInnerAllowance deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchStatusEnginesInnerAllowanceBuilder();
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


class SearchStatusEnginesInnerAllowanceSource_Enum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'provider')
  static const SearchStatusEnginesInnerAllowanceSource_Enum provider = _$searchStatusEnginesInnerAllowanceSourceEnum_provider;
  @BuiltValueEnumConst(wireName: r'counted')
  static const SearchStatusEnginesInnerAllowanceSource_Enum counted = _$searchStatusEnginesInnerAllowanceSourceEnum_counted;

  static Serializer<SearchStatusEnginesInnerAllowanceSource_Enum> get serializer => _$searchStatusEnginesInnerAllowanceSourceEnumSerializer;

  const SearchStatusEnginesInnerAllowanceSource_Enum._(String name): super(name);

  static BuiltSet<SearchStatusEnginesInnerAllowanceSource_Enum> get values => _$searchStatusEnginesInnerAllowanceSourceEnumValues;
  static SearchStatusEnginesInnerAllowanceSource_Enum valueOf(String name) => _$searchStatusEnginesInnerAllowanceSourceEnumValueOf(name);
}

