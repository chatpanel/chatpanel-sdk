//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_extract_cite.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_extract_value_via.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_value.g.dart';

/// KbExtractValue
///
/// Properties:
/// * [value] - Typed as the field is; as written, when rejected.
/// * [unit] 
/// * [appliesTo] - The case it is limited to, in the document's words.
/// * [cases] - With `cases` asked: which of them it is for, read by code from its words, its table's caption and heading, or its place. Empty: it names none.
/// * [casesBy] - How `cases` is known where its words name none: `place`, the part of the document it is printed in; `column`, the column or table of the case it was read from (gateway 0.260.0+).
/// * [times] - The line's own label counts in multiples (\"Thousands of Sq. Ft.\"): `value` is the figure as printed, times this.
/// * [printed] - The amount as printed, where the words give it in another unit of the field's kind (\"42 inches\" for 3.5 feet): `value` is in the field's own.
/// * [when_] - The part of the documents it stands in holds for the case only on this condition (an overlay, a program): what must be true, in a few words.
/// * [quote] 
/// * [group] - With an order of authority: the step it came from (gateway 0.207.0+).
/// * [differs] - An earlier step states something else for the same case (gateway 0.207.0+).
/// * [columns] - When the quote is a row of a table: the headings of its columns (gateway 0.203.2+).
/// * [cite] 
/// * [doubt] - Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under.
/// * [via] 
/// * [confirmed] - The second look was read and did not refuse it.
/// * [why] - On a rejected value: the check it failed.
/// * [is_] - On one refused by the second look: what the quote is about.
@BuiltValue()
abstract class KbExtractValue implements Built<KbExtractValue, KbExtractValueBuilder> {
  /// Typed as the field is; as written, when rejected.
  @BuiltValueField(wireName: r'value')
  JsonObject? get value;

  @BuiltValueField(wireName: r'unit')
  String? get unit;

  /// The case it is limited to, in the document's words.
  @BuiltValueField(wireName: r'appliesTo')
  String? get appliesTo;

  /// With `cases` asked: which of them it is for, read by code from its words, its table's caption and heading, or its place. Empty: it names none.
  @BuiltValueField(wireName: r'cases')
  BuiltList<String>? get cases;

  /// How `cases` is known where its words name none: `place`, the part of the document it is printed in; `column`, the column or table of the case it was read from (gateway 0.260.0+).
  @BuiltValueField(wireName: r'casesBy')
  KbExtractValueCasesByEnum? get casesBy;
  // enum casesByEnum {  place,  column,  };

  /// The line's own label counts in multiples (\"Thousands of Sq. Ft.\"): `value` is the figure as printed, times this.
  @BuiltValueField(wireName: r'times')
  num? get times;

  /// The amount as printed, where the words give it in another unit of the field's kind (\"42 inches\" for 3.5 feet): `value` is in the field's own.
  @BuiltValueField(wireName: r'printed')
  String? get printed;

  /// The part of the documents it stands in holds for the case only on this condition (an overlay, a program): what must be true, in a few words.
  @BuiltValueField(wireName: r'when')
  String? get when_;

  @BuiltValueField(wireName: r'quote')
  String get quote;

  /// With an order of authority: the step it came from (gateway 0.207.0+).
  @BuiltValueField(wireName: r'group')
  String? get group;

  /// An earlier step states something else for the same case (gateway 0.207.0+).
  @BuiltValueField(wireName: r'differs')
  bool? get differs;

  /// When the quote is a row of a table: the headings of its columns (gateway 0.203.2+).
  @BuiltValueField(wireName: r'columns')
  String? get columns;

  @BuiltValueField(wireName: r'cite')
  KbExtractCite? get cite;

  /// Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under.
  @BuiltValueField(wireName: r'doubt')
  String? get doubt;

  @BuiltValueField(wireName: r'via')
  KbExtractValueVia? get via;

  /// The second look was read and did not refuse it.
  @BuiltValueField(wireName: r'confirmed')
  bool? get confirmed;

  /// On a rejected value: the check it failed.
  @BuiltValueField(wireName: r'why')
  String? get why;

  /// On one refused by the second look: what the quote is about.
  @BuiltValueField(wireName: r'is')
  String? get is_;

  KbExtractValue._();

  factory KbExtractValue([void updates(KbExtractValueBuilder b)]) = _$KbExtractValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractValue> get serializer => _$KbExtractValueSerializer();
}

class _$KbExtractValueSerializer implements PrimitiveSerializer<KbExtractValue> {
  @override
  final Iterable<Type> types = const [KbExtractValue, _$KbExtractValue];

  @override
  final String wireName = r'KbExtractValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'value';
    yield object.value == null ? null : serializers.serialize(
      object.value,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.unit != null) {
      yield r'unit';
      yield serializers.serialize(
        object.unit,
        specifiedType: const FullType(String),
      );
    }
    if (object.appliesTo != null) {
      yield r'appliesTo';
      yield serializers.serialize(
        object.appliesTo,
        specifiedType: const FullType(String),
      );
    }
    if (object.cases != null) {
      yield r'cases';
      yield serializers.serialize(
        object.cases,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.casesBy != null) {
      yield r'casesBy';
      yield serializers.serialize(
        object.casesBy,
        specifiedType: const FullType(KbExtractValueCasesByEnum),
      );
    }
    if (object.times != null) {
      yield r'times';
      yield serializers.serialize(
        object.times,
        specifiedType: const FullType(num),
      );
    }
    if (object.printed != null) {
      yield r'printed';
      yield serializers.serialize(
        object.printed,
        specifiedType: const FullType(String),
      );
    }
    if (object.when_ != null) {
      yield r'when';
      yield serializers.serialize(
        object.when_,
        specifiedType: const FullType(String),
      );
    }
    yield r'quote';
    yield serializers.serialize(
      object.quote,
      specifiedType: const FullType(String),
    );
    if (object.group != null) {
      yield r'group';
      yield serializers.serialize(
        object.group,
        specifiedType: const FullType(String),
      );
    }
    if (object.differs != null) {
      yield r'differs';
      yield serializers.serialize(
        object.differs,
        specifiedType: const FullType(bool),
      );
    }
    if (object.columns != null) {
      yield r'columns';
      yield serializers.serialize(
        object.columns,
        specifiedType: const FullType(String),
      );
    }
    if (object.cite != null) {
      yield r'cite';
      yield serializers.serialize(
        object.cite,
        specifiedType: const FullType(KbExtractCite),
      );
    }
    if (object.doubt != null) {
      yield r'doubt';
      yield serializers.serialize(
        object.doubt,
        specifiedType: const FullType(String),
      );
    }
    if (object.via != null) {
      yield r'via';
      yield serializers.serialize(
        object.via,
        specifiedType: const FullType(KbExtractValueVia),
      );
    }
    if (object.confirmed != null) {
      yield r'confirmed';
      yield serializers.serialize(
        object.confirmed,
        specifiedType: const FullType(bool),
      );
    }
    if (object.why != null) {
      yield r'why';
      yield serializers.serialize(
        object.why,
        specifiedType: const FullType(String),
      );
    }
    if (object.is_ != null) {
      yield r'is';
      yield serializers.serialize(
        object.is_,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractValueBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.value = valueDes;
          break;
        case r'unit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.unit = valueDes;
          break;
        case r'appliesTo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.appliesTo = valueDes;
          break;
        case r'cases':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.cases.replace(valueDes);
          break;
        case r'casesBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbExtractValueCasesByEnum),
          ) as KbExtractValueCasesByEnum?;
          if (valueDes == null) continue;
          result.casesBy = valueDes;
          break;
        case r'times':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.times = valueDes;
          break;
        case r'printed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.printed = valueDes;
          break;
        case r'when':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.when_ = valueDes;
          break;
        case r'quote':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.quote = valueDes;
          break;
        case r'group':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.group = valueDes;
          break;
        case r'differs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.differs = valueDes;
          break;
        case r'columns':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.columns = valueDes;
          break;
        case r'cite':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbExtractCite),
          ) as KbExtractCite?;
          if (valueDes == null) continue;
          result.cite.replace(valueDes);
          break;
        case r'doubt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.doubt = valueDes;
          break;
        case r'via':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbExtractValueVia),
          ) as KbExtractValueVia?;
          if (valueDes == null) continue;
          result.via.replace(valueDes);
          break;
        case r'confirmed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.confirmed = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.why = valueDes;
          break;
        case r'is':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.is_ = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractValueBuilder();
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


/// How `cases` is known where its words name none: `place`, the part of the document it is printed in; `column`, the column or table of the case it was read from (gateway 0.260.0+).
class KbExtractValueCasesByEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'place')
  static const KbExtractValueCasesByEnum place = _$kbExtractValueCasesByEnum_place;
  @BuiltValueEnumConst(wireName: r'column')
  static const KbExtractValueCasesByEnum column = _$kbExtractValueCasesByEnum_column;

  static Serializer<KbExtractValueCasesByEnum> get serializer => _$kbExtractValueCasesByEnumSerializer;

  const KbExtractValueCasesByEnum._(String name): super(name);

  static BuiltSet<KbExtractValueCasesByEnum> get values => _$kbExtractValueCasesByEnumValues;
  static KbExtractValueCasesByEnum valueOf(String name) => _$kbExtractValueCasesByEnumValueOf(name);
}

