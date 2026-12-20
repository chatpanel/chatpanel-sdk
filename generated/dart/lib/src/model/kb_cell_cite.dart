//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_table_note.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_table_cell.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_cell_cite.g.dart';

/// How a value was read out of a table: its row, its column, its notes and its place - said by code from the table's cells, never by the model.
///
/// Properties:
/// * [id] 
/// * [caption] 
/// * [how] 
/// * [sure] 
/// * [why] 
/// * [page] 
/// * [box] 
/// * [of_] 
/// * [part_] 
/// * [cell] 
/// * [row] - The headings of its row, from the outermost in.
/// * [column] 
/// * [notes] 
/// * [true_] - When a note states the value: the cells that carry the note.
@BuiltValue()
abstract class KbCellCite implements Built<KbCellCite, KbCellCiteBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'caption')
  String get caption;

  @BuiltValueField(wireName: r'how')
  KbCellCiteHowEnum get how;
  // enum howEnum {  ruled,  markup,  spacing,  };

  @BuiltValueField(wireName: r'sure')
  bool get sure;

  @BuiltValueField(wireName: r'why')
  BuiltList<String>? get why;

  @BuiltValueField(wireName: r'page')
  int? get page;

  @BuiltValueField(wireName: r'box')
  BuiltList<num>? get box;

  @BuiltValueField(wireName: r'of')
  BuiltList<num>? get of_;

  @BuiltValueField(wireName: r'part')
  BuiltList<int>? get part_;

  @BuiltValueField(wireName: r'cell')
  KbTableCell? get cell;

  /// The headings of its row, from the outermost in.
  @BuiltValueField(wireName: r'row')
  BuiltList<String> get row;

  @BuiltValueField(wireName: r'column')
  BuiltList<String> get column;

  @BuiltValueField(wireName: r'notes')
  BuiltList<KbTableNote> get notes;

  /// When a note states the value: the cells that carry the note.
  @BuiltValueField(wireName: r'true')
  BuiltList<BuiltMap<String, JsonObject?>>? get true_;

  KbCellCite._();

  factory KbCellCite([void updates(KbCellCiteBuilder b)]) = _$KbCellCite;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCellCiteBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCellCite> get serializer => _$KbCellCiteSerializer();
}

class _$KbCellCiteSerializer implements PrimitiveSerializer<KbCellCite> {
  @override
  final Iterable<Type> types = const [KbCellCite, _$KbCellCite];

  @override
  final String wireName = r'KbCellCite';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCellCite object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    yield r'caption';
    yield serializers.serialize(
      object.caption,
      specifiedType: const FullType(String),
    );
    yield r'how';
    yield serializers.serialize(
      object.how,
      specifiedType: const FullType(KbCellCiteHowEnum),
    );
    yield r'sure';
    yield serializers.serialize(
      object.sure,
      specifiedType: const FullType(bool),
    );
    if (object.why != null) {
      yield r'why';
      yield serializers.serialize(
        object.why,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
    if (object.box != null) {
      yield r'box';
      yield serializers.serialize(
        object.box,
        specifiedType: const FullType(BuiltList, [FullType(num)]),
      );
    }
    if (object.of_ != null) {
      yield r'of';
      yield serializers.serialize(
        object.of_,
        specifiedType: const FullType(BuiltList, [FullType(num)]),
      );
    }
    if (object.part_ != null) {
      yield r'part';
      yield serializers.serialize(
        object.part_,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    if (object.cell != null) {
      yield r'cell';
      yield serializers.serialize(
        object.cell,
        specifiedType: const FullType(KbTableCell),
      );
    }
    yield r'row';
    yield serializers.serialize(
      object.row,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'column';
    yield serializers.serialize(
      object.column,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'notes';
    yield serializers.serialize(
      object.notes,
      specifiedType: const FullType(BuiltList, [FullType(KbTableNote)]),
    );
    if (object.true_ != null) {
      yield r'true';
      yield serializers.serialize(
        object.true_,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCellCite object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCellCiteBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'caption':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.caption = valueDes;
          break;
        case r'how':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbCellCiteHowEnum),
          ) as KbCellCiteHowEnum;
          result.how = valueDes;
          break;
        case r'sure':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.sure = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.why.replace(valueDes);
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.page = valueDes;
          break;
        case r'box':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(num)]),
          ) as BuiltList<num>?;
          if (valueDes == null) continue;
          result.box.replace(valueDes);
          break;
        case r'of':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(num)]),
          ) as BuiltList<num>?;
          if (valueDes == null) continue;
          result.of_.replace(valueDes);
          break;
        case r'part':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.part_.replace(valueDes);
          break;
        case r'cell':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbTableCell),
          ) as KbTableCell?;
          if (valueDes == null) continue;
          result.cell.replace(valueDes);
          break;
        case r'row':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.row.replace(valueDes);
          break;
        case r'column':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.column.replace(valueDes);
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbTableNote)]),
          ) as BuiltList<KbTableNote>;
          result.notes.replace(valueDes);
          break;
        case r'true':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.true_.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCellCite deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCellCiteBuilder();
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


class KbCellCiteHowEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ruled')
  static const KbCellCiteHowEnum ruled = _$kbCellCiteHowEnum_ruled;
  @BuiltValueEnumConst(wireName: r'markup')
  static const KbCellCiteHowEnum markup = _$kbCellCiteHowEnum_markup;
  @BuiltValueEnumConst(wireName: r'spacing')
  static const KbCellCiteHowEnum spacing = _$kbCellCiteHowEnum_spacing;

  static Serializer<KbCellCiteHowEnum> get serializer => _$kbCellCiteHowEnumSerializer;

  const KbCellCiteHowEnum._(String name): super(name);

  static BuiltSet<KbCellCiteHowEnum> get values => _$kbCellCiteHowEnumValues;
  static KbCellCiteHowEnum valueOf(String name) => _$kbCellCiteHowEnumValueOf(name);
}

