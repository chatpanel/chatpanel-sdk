//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_filters.g.dart';

/// Structure filters (gateway 0.147.0): only passages on pages [from, to], with a printed page label, in a section whose path contains a string, of one form, in documents of these types.
///
/// Properties:
/// * [pages] 
/// * [label] 
/// * [section] 
/// * [form] 
/// * [types] 
/// * [docs] 
@BuiltValue()
abstract class KbFilters implements Built<KbFilters, KbFiltersBuilder> {
  @BuiltValueField(wireName: r'pages')
  BuiltList<int>? get pages;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'form')
  KbFiltersFormEnum? get form;
  // enum formEnum {  prose,  list,  table,  };

  @BuiltValueField(wireName: r'types')
  BuiltList<String>? get types;

  @BuiltValueField(wireName: r'docs')
  BuiltList<String>? get docs;

  KbFilters._();

  factory KbFilters([void updates(KbFiltersBuilder b)]) = _$KbFilters;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbFiltersBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbFilters> get serializer => _$KbFiltersSerializer();
}

class _$KbFiltersSerializer implements PrimitiveSerializer<KbFilters> {
  @override
  final Iterable<Type> types = const [KbFilters, _$KbFilters];

  @override
  final String wireName = r'KbFilters';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbFilters object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.pages != null) {
      yield r'pages';
      yield serializers.serialize(
        object.pages,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
    if (object.section != null) {
      yield r'section';
      yield serializers.serialize(
        object.section,
        specifiedType: const FullType(String),
      );
    }
    if (object.form != null) {
      yield r'form';
      yield serializers.serialize(
        object.form,
        specifiedType: const FullType(KbFiltersFormEnum),
      );
    }
    if (object.types != null) {
      yield r'types';
      yield serializers.serialize(
        object.types,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbFilters object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbFiltersBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.pages.replace(valueDes);
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'section':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.section = valueDes;
          break;
        case r'form':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbFiltersFormEnum),
          ) as KbFiltersFormEnum?;
          if (valueDes == null) continue;
          result.form = valueDes;
          break;
        case r'types':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.types.replace(valueDes);
          break;
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.docs.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbFilters deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbFiltersBuilder();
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


class KbFiltersFormEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'prose')
  static const KbFiltersFormEnum prose = _$kbFiltersFormEnum_prose;
  @BuiltValueEnumConst(wireName: r'list')
  static const KbFiltersFormEnum list = _$kbFiltersFormEnum_list;
  @BuiltValueEnumConst(wireName: r'table')
  static const KbFiltersFormEnum table = _$kbFiltersFormEnum_table;

  static Serializer<KbFiltersFormEnum> get serializer => _$kbFiltersFormEnumSerializer;

  const KbFiltersFormEnum._(String name): super(name);

  static BuiltSet<KbFiltersFormEnum> get values => _$kbFiltersFormEnumValues;
  static KbFiltersFormEnum valueOf(String name) => _$kbFiltersFormEnumValueOf(name);
}

