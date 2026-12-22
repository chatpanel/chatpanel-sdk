//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_status_engines_inner_windows_value.g.dart';

/// SearchStatusEnginesInnerWindowsValue
///
/// Properties:
/// * [cap] 
/// * [used] 
/// * [headroom] 
/// * [source_] 
@BuiltValue()
abstract class SearchStatusEnginesInnerWindowsValue implements Built<SearchStatusEnginesInnerWindowsValue, SearchStatusEnginesInnerWindowsValueBuilder> {
  @BuiltValueField(wireName: r'cap')
  int? get cap;

  @BuiltValueField(wireName: r'used')
  int? get used;

  @BuiltValueField(wireName: r'headroom')
  int? get headroom;

  @BuiltValueField(wireName: r'source')
  SearchStatusEnginesInnerWindowsValueSource_Enum? get source_;
  // enum source_Enum {  provider,  declared,  };

  SearchStatusEnginesInnerWindowsValue._();

  factory SearchStatusEnginesInnerWindowsValue([void updates(SearchStatusEnginesInnerWindowsValueBuilder b)]) = _$SearchStatusEnginesInnerWindowsValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchStatusEnginesInnerWindowsValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchStatusEnginesInnerWindowsValue> get serializer => _$SearchStatusEnginesInnerWindowsValueSerializer();
}

class _$SearchStatusEnginesInnerWindowsValueSerializer implements PrimitiveSerializer<SearchStatusEnginesInnerWindowsValue> {
  @override
  final Iterable<Type> types = const [SearchStatusEnginesInnerWindowsValue, _$SearchStatusEnginesInnerWindowsValue];

  @override
  final String wireName = r'SearchStatusEnginesInnerWindowsValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchStatusEnginesInnerWindowsValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cap != null) {
      yield r'cap';
      yield serializers.serialize(
        object.cap,
        specifiedType: const FullType(int),
      );
    }
    if (object.used != null) {
      yield r'used';
      yield serializers.serialize(
        object.used,
        specifiedType: const FullType(int),
      );
    }
    if (object.headroom != null) {
      yield r'headroom';
      yield serializers.serialize(
        object.headroom,
        specifiedType: const FullType(int),
      );
    }
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType(SearchStatusEnginesInnerWindowsValueSource_Enum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchStatusEnginesInnerWindowsValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SearchStatusEnginesInnerWindowsValueBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cap':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.cap = valueDes;
          break;
        case r'used':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.used = valueDes;
          break;
        case r'headroom':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.headroom = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(SearchStatusEnginesInnerWindowsValueSource_Enum),
          ) as SearchStatusEnginesInnerWindowsValueSource_Enum?;
          if (valueDes == null) continue;
          result.source_ = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SearchStatusEnginesInnerWindowsValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchStatusEnginesInnerWindowsValueBuilder();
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


class SearchStatusEnginesInnerWindowsValueSource_Enum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'provider')
  static const SearchStatusEnginesInnerWindowsValueSource_Enum provider = _$searchStatusEnginesInnerWindowsValueSourceEnum_provider;
  @BuiltValueEnumConst(wireName: r'declared')
  static const SearchStatusEnginesInnerWindowsValueSource_Enum declared = _$searchStatusEnginesInnerWindowsValueSourceEnum_declared;

  static Serializer<SearchStatusEnginesInnerWindowsValueSource_Enum> get serializer => _$searchStatusEnginesInnerWindowsValueSourceEnumSerializer;

  const SearchStatusEnginesInnerWindowsValueSource_Enum._(String name): super(name);

  static BuiltSet<SearchStatusEnginesInnerWindowsValueSource_Enum> get values => _$searchStatusEnginesInnerWindowsValueSourceEnumValues;
  static SearchStatusEnginesInnerWindowsValueSource_Enum valueOf(String name) => _$searchStatusEnginesInnerWindowsValueSourceEnumValueOf(name);
}

