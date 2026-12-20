//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_table_cell.g.dart';

/// KbTableCell
///
/// Properties:
/// * [r] 
/// * [c] 
/// * [rs] - Rows it covers, when more than one.
/// * [cs] - Columns it covers, when more than one.
/// * [text] 
/// * [in_] - How far a label is set in: what is under what.
/// * [box] 
@BuiltValue()
abstract class KbTableCell implements Built<KbTableCell, KbTableCellBuilder> {
  @BuiltValueField(wireName: r'r')
  int get r;

  @BuiltValueField(wireName: r'c')
  int get c;

  /// Rows it covers, when more than one.
  @BuiltValueField(wireName: r'rs')
  int? get rs;

  /// Columns it covers, when more than one.
  @BuiltValueField(wireName: r'cs')
  int? get cs;

  @BuiltValueField(wireName: r'text')
  String get text;

  /// How far a label is set in: what is under what.
  @BuiltValueField(wireName: r'in')
  num? get in_;

  @BuiltValueField(wireName: r'box')
  BuiltList<num>? get box;

  KbTableCell._();

  factory KbTableCell([void updates(KbTableCellBuilder b)]) = _$KbTableCell;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbTableCellBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbTableCell> get serializer => _$KbTableCellSerializer();
}

class _$KbTableCellSerializer implements PrimitiveSerializer<KbTableCell> {
  @override
  final Iterable<Type> types = const [KbTableCell, _$KbTableCell];

  @override
  final String wireName = r'KbTableCell';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbTableCell object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'r';
    yield serializers.serialize(
      object.r,
      specifiedType: const FullType(int),
    );
    yield r'c';
    yield serializers.serialize(
      object.c,
      specifiedType: const FullType(int),
    );
    if (object.rs != null) {
      yield r'rs';
      yield serializers.serialize(
        object.rs,
        specifiedType: const FullType(int),
      );
    }
    if (object.cs != null) {
      yield r'cs';
      yield serializers.serialize(
        object.cs,
        specifiedType: const FullType(int),
      );
    }
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    if (object.in_ != null) {
      yield r'in';
      yield serializers.serialize(
        object.in_,
        specifiedType: const FullType(num),
      );
    }
    if (object.box != null) {
      yield r'box';
      yield serializers.serialize(
        object.box,
        specifiedType: const FullType(BuiltList, [FullType(num)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbTableCell object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbTableCellBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'r':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.r = valueDes;
          break;
        case r'c':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.c = valueDes;
          break;
        case r'rs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rs = valueDes;
          break;
        case r'cs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.cs = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'in':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.in_ = valueDes;
          break;
        case r'box':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(num)]),
          ) as BuiltList<num>?;
          if (valueDes == null) continue;
          result.box.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbTableCell deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbTableCellBuilder();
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


