//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_catalog_field_values_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_catalog_field.g.dart';

/// KbCatalogField
///
/// Properties:
/// * [id] - Its own within the group; where groups share it, an extraction calls it `group/id`.
/// * [title] 
/// * [meaning] 
/// * [group] 
/// * [type] 
/// * [unit] 
/// * [values] - The choices of an `enum`: words, or `{ value, meaning }`.
/// * [means] - As returned: what each choice stands for.
/// * [many] 
/// * [min] 
/// * [max] 
/// * [core] - One of the few to read first.
/// * [terms] - The words documents use for it: searched.
/// * [avoid] - What it is mistaken for: told to the model, never searched.
/// * [headings] - The headings documents usually set it out under: told to whoever chooses among titles.
/// * [guide] 
/// * [sameAs] - The id of the field it repeats.
@BuiltValue()
abstract class KbCatalogField implements Built<KbCatalogField, KbCatalogFieldBuilder> {
  /// Its own within the group; where groups share it, an extraction calls it `group/id`.
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'meaning')
  String? get meaning;

  @BuiltValueField(wireName: r'group')
  String? get group;

  @BuiltValueField(wireName: r'type')
  KbCatalogFieldTypeEnum? get type;
  // enum typeEnum {  string,  number,  integer,  boolean,  enum,  date,  };

  @BuiltValueField(wireName: r'unit')
  String? get unit;

  /// The choices of an `enum`: words, or `{ value, meaning }`.
  @BuiltValueField(wireName: r'values')
  BuiltList<KbCatalogFieldValuesInner>? get values;

  /// As returned: what each choice stands for.
  @BuiltValueField(wireName: r'means')
  BuiltMap<String, String>? get means;

  @BuiltValueField(wireName: r'many')
  bool? get many;

  @BuiltValueField(wireName: r'min')
  num? get min;

  @BuiltValueField(wireName: r'max')
  num? get max;

  /// One of the few to read first.
  @BuiltValueField(wireName: r'core')
  bool? get core;

  /// The words documents use for it: searched.
  @BuiltValueField(wireName: r'terms')
  BuiltList<String>? get terms;

  /// What it is mistaken for: told to the model, never searched.
  @BuiltValueField(wireName: r'avoid')
  BuiltList<String>? get avoid;

  /// The headings documents usually set it out under: told to whoever chooses among titles.
  @BuiltValueField(wireName: r'headings')
  BuiltList<String>? get headings;

  @BuiltValueField(wireName: r'guide')
  String? get guide;

  /// The id of the field it repeats.
  @BuiltValueField(wireName: r'sameAs')
  String? get sameAs;

  KbCatalogField._();

  factory KbCatalogField([void updates(KbCatalogFieldBuilder b)]) = _$KbCatalogField;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCatalogFieldBuilder b) => b
      ..type = KbCatalogFieldTypeEnum.valueOf('string');

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCatalogField> get serializer => _$KbCatalogFieldSerializer();
}

class _$KbCatalogFieldSerializer implements PrimitiveSerializer<KbCatalogField> {
  @override
  final Iterable<Type> types = const [KbCatalogField, _$KbCatalogField];

  @override
  final String wireName = r'KbCatalogField';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCatalogField object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.meaning != null) {
      yield r'meaning';
      yield serializers.serialize(
        object.meaning,
        specifiedType: const FullType(String),
      );
    }
    if (object.group != null) {
      yield r'group';
      yield serializers.serialize(
        object.group,
        specifiedType: const FullType(String),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(KbCatalogFieldTypeEnum),
      );
    }
    if (object.unit != null) {
      yield r'unit';
      yield serializers.serialize(
        object.unit,
        specifiedType: const FullType(String),
      );
    }
    if (object.values != null) {
      yield r'values';
      yield serializers.serialize(
        object.values,
        specifiedType: const FullType(BuiltList, [FullType(KbCatalogFieldValuesInner)]),
      );
    }
    if (object.means != null) {
      yield r'means';
      yield serializers.serialize(
        object.means,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
      );
    }
    if (object.many != null) {
      yield r'many';
      yield serializers.serialize(
        object.many,
        specifiedType: const FullType(bool),
      );
    }
    if (object.min != null) {
      yield r'min';
      yield serializers.serialize(
        object.min,
        specifiedType: const FullType(num),
      );
    }
    if (object.max != null) {
      yield r'max';
      yield serializers.serialize(
        object.max,
        specifiedType: const FullType(num),
      );
    }
    if (object.core != null) {
      yield r'core';
      yield serializers.serialize(
        object.core,
        specifiedType: const FullType(bool),
      );
    }
    if (object.terms != null) {
      yield r'terms';
      yield serializers.serialize(
        object.terms,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.avoid != null) {
      yield r'avoid';
      yield serializers.serialize(
        object.avoid,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.headings != null) {
      yield r'headings';
      yield serializers.serialize(
        object.headings,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.guide != null) {
      yield r'guide';
      yield serializers.serialize(
        object.guide,
        specifiedType: const FullType(String),
      );
    }
    if (object.sameAs != null) {
      yield r'sameAs';
      yield serializers.serialize(
        object.sameAs,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCatalogField object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCatalogFieldBuilder result,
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
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'meaning':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.meaning = valueDes;
          break;
        case r'group':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.group = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCatalogFieldTypeEnum),
          ) as KbCatalogFieldTypeEnum?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'unit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.unit = valueDes;
          break;
        case r'values':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbCatalogFieldValuesInner)]),
          ) as BuiltList<KbCatalogFieldValuesInner>?;
          if (valueDes == null) continue;
          result.values.replace(valueDes);
          break;
        case r'means':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.means.replace(valueDes);
          break;
        case r'many':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.many = valueDes;
          break;
        case r'min':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.min = valueDes;
          break;
        case r'max':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.max = valueDes;
          break;
        case r'core':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.core = valueDes;
          break;
        case r'terms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.terms.replace(valueDes);
          break;
        case r'avoid':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.avoid.replace(valueDes);
          break;
        case r'headings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.headings.replace(valueDes);
          break;
        case r'guide':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.guide = valueDes;
          break;
        case r'sameAs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sameAs = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCatalogField deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCatalogFieldBuilder();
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


class KbCatalogFieldTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'string')
  static const KbCatalogFieldTypeEnum string = _$kbCatalogFieldTypeEnum_string;
  @BuiltValueEnumConst(wireName: r'number')
  static const KbCatalogFieldTypeEnum number = _$kbCatalogFieldTypeEnum_number;
  @BuiltValueEnumConst(wireName: r'integer')
  static const KbCatalogFieldTypeEnum integer = _$kbCatalogFieldTypeEnum_integer;
  @BuiltValueEnumConst(wireName: r'boolean')
  static const KbCatalogFieldTypeEnum boolean = _$kbCatalogFieldTypeEnum_boolean;
  @BuiltValueEnumConst(wireName: r'enum')
  static const KbCatalogFieldTypeEnum enum_ = _$kbCatalogFieldTypeEnum_enum_;
  @BuiltValueEnumConst(wireName: r'date')
  static const KbCatalogFieldTypeEnum date = _$kbCatalogFieldTypeEnum_date;

  static Serializer<KbCatalogFieldTypeEnum> get serializer => _$kbCatalogFieldTypeEnumSerializer;

  const KbCatalogFieldTypeEnum._(String name): super(name);

  static BuiltSet<KbCatalogFieldTypeEnum> get values => _$kbCatalogFieldTypeEnumValues;
  static KbCatalogFieldTypeEnum valueOf(String name) => _$kbCatalogFieldTypeEnumValueOf(name);
}

