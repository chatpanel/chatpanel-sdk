//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_table_note.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_table_cell.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_table.g.dart';

/// A table as its cells, whatever it was read from: enough to draw it again. A merged cell is one cell with `rs` or `cs`. A raised mark is written in place, `80[^1]`, and its note is in `notes`.
///
/// Properties:
/// * [id] - `p2862.1`: its page, and its place there.
/// * [page] 
/// * [caption] 
/// * [rows] 
/// * [cols] 
/// * [head] - How many of its first rows are headings.
/// * [cells] 
/// * [notes] 
/// * [how] - What its cells were known by: drawn lines, the file's own markup, or only words lined up by spaces.
/// * [sure] - The reading was checked and held.
/// * [why] - What did not hold, when it is not sure.
/// * [box] - Where it stands on the page: left, bottom, right, top, in the page's points (a PDF).
/// * [of_] - The size of that page.
/// * [part_] - `[2, 3]`: the second of three pages it goes over.
/// * [first] - The id of its first part.
@BuiltValue()
abstract class KbTable implements Built<KbTable, KbTableBuilder> {
  /// `p2862.1`: its page, and its place there.
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'page')
  int? get page;

  @BuiltValueField(wireName: r'caption')
  String? get caption;

  @BuiltValueField(wireName: r'rows')
  int get rows;

  @BuiltValueField(wireName: r'cols')
  int get cols;

  /// How many of its first rows are headings.
  @BuiltValueField(wireName: r'head')
  int get head;

  @BuiltValueField(wireName: r'cells')
  BuiltList<KbTableCell> get cells;

  @BuiltValueField(wireName: r'notes')
  BuiltList<KbTableNote>? get notes;

  /// What its cells were known by: drawn lines, the file's own markup, or only words lined up by spaces.
  @BuiltValueField(wireName: r'how')
  KbTableHowEnum get how;
  // enum howEnum {  ruled,  markup,  spacing,  };

  /// The reading was checked and held.
  @BuiltValueField(wireName: r'sure')
  bool get sure;

  /// What did not hold, when it is not sure.
  @BuiltValueField(wireName: r'why')
  BuiltList<String>? get why;

  /// Where it stands on the page: left, bottom, right, top, in the page's points (a PDF).
  @BuiltValueField(wireName: r'box')
  BuiltList<num>? get box;

  /// The size of that page.
  @BuiltValueField(wireName: r'of')
  BuiltList<num>? get of_;

  /// `[2, 3]`: the second of three pages it goes over.
  @BuiltValueField(wireName: r'part')
  BuiltList<int>? get part_;

  /// The id of its first part.
  @BuiltValueField(wireName: r'first')
  String? get first;

  KbTable._();

  factory KbTable([void updates(KbTableBuilder b)]) = _$KbTable;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbTableBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbTable> get serializer => _$KbTableSerializer();
}

class _$KbTableSerializer implements PrimitiveSerializer<KbTable> {
  @override
  final Iterable<Type> types = const [KbTable, _$KbTable];

  @override
  final String wireName = r'KbTable';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbTable object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
    if (object.caption != null) {
      yield r'caption';
      yield serializers.serialize(
        object.caption,
        specifiedType: const FullType(String),
      );
    }
    yield r'rows';
    yield serializers.serialize(
      object.rows,
      specifiedType: const FullType(int),
    );
    yield r'cols';
    yield serializers.serialize(
      object.cols,
      specifiedType: const FullType(int),
    );
    yield r'head';
    yield serializers.serialize(
      object.head,
      specifiedType: const FullType(int),
    );
    yield r'cells';
    yield serializers.serialize(
      object.cells,
      specifiedType: const FullType(BuiltList, [FullType(KbTableCell)]),
    );
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType(BuiltList, [FullType(KbTableNote)]),
      );
    }
    yield r'how';
    yield serializers.serialize(
      object.how,
      specifiedType: const FullType(KbTableHowEnum),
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
    if (object.first != null) {
      yield r'first';
      yield serializers.serialize(
        object.first,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbTable object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbTableBuilder result,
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
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.page = valueDes;
          break;
        case r'caption':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.caption = valueDes;
          break;
        case r'rows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rows = valueDes;
          break;
        case r'cols':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.cols = valueDes;
          break;
        case r'head':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.head = valueDes;
          break;
        case r'cells':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbTableCell)]),
          ) as BuiltList<KbTableCell>;
          result.cells.replace(valueDes);
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbTableNote)]),
          ) as BuiltList<KbTableNote>?;
          if (valueDes == null) continue;
          result.notes.replace(valueDes);
          break;
        case r'how':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbTableHowEnum),
          ) as KbTableHowEnum;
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
        case r'first':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.first = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbTable deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbTableBuilder();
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


/// What its cells were known by: drawn lines, the file's own markup, or only words lined up by spaces.
class KbTableHowEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ruled')
  static const KbTableHowEnum ruled = _$kbTableHowEnum_ruled;
  @BuiltValueEnumConst(wireName: r'markup')
  static const KbTableHowEnum markup = _$kbTableHowEnum_markup;
  @BuiltValueEnumConst(wireName: r'spacing')
  static const KbTableHowEnum spacing = _$kbTableHowEnum_spacing;

  static Serializer<KbTableHowEnum> get serializer => _$kbTableHowEnumSerializer;

  const KbTableHowEnum._(String name): super(name);

  static BuiltSet<KbTableHowEnum> get values => _$kbTableHowEnumValues;
  static KbTableHowEnum valueOf(String name) => _$kbTableHowEnumValueOf(name);
}

