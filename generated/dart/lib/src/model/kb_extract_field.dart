//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_field.g.dart';

/// KbExtractField
///
/// Properties:
/// * [id] 
/// * [title] - What the field is called; the id's words when absent.
/// * [description] - What it means — searched, and told to the model.
/// * [section] 
/// * [type] 
/// * [values] - The choices of an `enum`.
/// * [many] - The field may hold several values; otherwise two for one case are a conflict.
/// * [min] 
/// * [max] 
/// * [unit] 
/// * [terms] - Other words documents use for it: the first 15 are searched.
/// * [avoid] - What it is mistaken for: told to the model, never searched.
/// * [headings] - The headings documents usually set it out under: told to whoever chooses among titles.
/// * [guide] - How to read it, in plain words: told to the model.
/// * [sameAs] - The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+).
@BuiltValue()
abstract class KbExtractField implements Built<KbExtractField, KbExtractFieldBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// What the field is called; the id's words when absent.
  @BuiltValueField(wireName: r'title')
  String? get title;

  /// What it means — searched, and told to the model.
  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'type')
  KbExtractFieldTypeEnum? get type;
  // enum typeEnum {  string,  number,  integer,  boolean,  enum,  date,  };

  /// The choices of an `enum`.
  @BuiltValueField(wireName: r'values')
  BuiltList<String>? get values;

  /// The field may hold several values; otherwise two for one case are a conflict.
  @BuiltValueField(wireName: r'many')
  bool? get many;

  @BuiltValueField(wireName: r'min')
  num? get min;

  @BuiltValueField(wireName: r'max')
  num? get max;

  @BuiltValueField(wireName: r'unit')
  String? get unit;

  /// Other words documents use for it: the first 15 are searched.
  @BuiltValueField(wireName: r'terms')
  BuiltList<String>? get terms;

  /// What it is mistaken for: told to the model, never searched.
  @BuiltValueField(wireName: r'avoid')
  BuiltList<String>? get avoid;

  /// The headings documents usually set it out under: told to whoever chooses among titles.
  @BuiltValueField(wireName: r'headings')
  BuiltList<String>? get headings;

  /// How to read it, in plain words: told to the model.
  @BuiltValueField(wireName: r'guide')
  String? get guide;

  /// The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+).
  @BuiltValueField(wireName: r'sameAs')
  String? get sameAs;

  KbExtractField._();

  factory KbExtractField([void updates(KbExtractFieldBuilder b)]) = _$KbExtractField;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractFieldBuilder b) => b
      ..type = KbExtractFieldTypeEnum.valueOf('string')
      ..many = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractField> get serializer => _$KbExtractFieldSerializer();
}

class _$KbExtractFieldSerializer implements PrimitiveSerializer<KbExtractField> {
  @override
  final Iterable<Type> types = const [KbExtractField, _$KbExtractField];

  @override
  final String wireName = r'KbExtractField';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractField object, {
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
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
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
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(KbExtractFieldTypeEnum),
      );
    }
    if (object.values != null) {
      yield r'values';
      yield serializers.serialize(
        object.values,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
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
    if (object.unit != null) {
      yield r'unit';
      yield serializers.serialize(
        object.unit,
        specifiedType: const FullType(String),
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
    KbExtractField object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractFieldBuilder result,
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
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'section':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.section = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbExtractFieldTypeEnum),
          ) as KbExtractFieldTypeEnum?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'values':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.values.replace(valueDes);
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
        case r'unit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.unit = valueDes;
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
  KbExtractField deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractFieldBuilder();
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


class KbExtractFieldTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'string')
  static const KbExtractFieldTypeEnum string = _$kbExtractFieldTypeEnum_string;
  @BuiltValueEnumConst(wireName: r'number')
  static const KbExtractFieldTypeEnum number = _$kbExtractFieldTypeEnum_number;
  @BuiltValueEnumConst(wireName: r'integer')
  static const KbExtractFieldTypeEnum integer = _$kbExtractFieldTypeEnum_integer;
  @BuiltValueEnumConst(wireName: r'boolean')
  static const KbExtractFieldTypeEnum boolean = _$kbExtractFieldTypeEnum_boolean;
  @BuiltValueEnumConst(wireName: r'enum')
  static const KbExtractFieldTypeEnum enum_ = _$kbExtractFieldTypeEnum_enum_;
  @BuiltValueEnumConst(wireName: r'date')
  static const KbExtractFieldTypeEnum date = _$kbExtractFieldTypeEnum_date;

  static Serializer<KbExtractFieldTypeEnum> get serializer => _$kbExtractFieldTypeEnumSerializer;

  const KbExtractFieldTypeEnum._(String name): super(name);

  static BuiltSet<KbExtractFieldTypeEnum> get values => _$kbExtractFieldTypeEnumValues;
  static KbExtractFieldTypeEnum valueOf(String name) => _$kbExtractFieldTypeEnumValueOf(name);
}

