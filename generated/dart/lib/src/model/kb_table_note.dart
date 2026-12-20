//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_table_note.g.dart';

/// KbTableNote
///
/// Properties:
/// * [mark] 
/// * [text] 
/// * [true_] - In a citation: what the mark stands on - the `value`, its `row`, its `column` or the `caption`.
/// * [states] - In a citation: the value is stated by this note, not by a cell.
/// * [page] 
/// * [box] 
@BuiltValue()
abstract class KbTableNote implements Built<KbTableNote, KbTableNoteBuilder> {
  @BuiltValueField(wireName: r'mark')
  String? get mark;

  @BuiltValueField(wireName: r'text')
  String get text;

  /// In a citation: what the mark stands on - the `value`, its `row`, its `column` or the `caption`.
  @BuiltValueField(wireName: r'true')
  String? get true_;

  /// In a citation: the value is stated by this note, not by a cell.
  @BuiltValueField(wireName: r'states')
  bool? get states;

  @BuiltValueField(wireName: r'page')
  int? get page;

  @BuiltValueField(wireName: r'box')
  BuiltList<num>? get box;

  KbTableNote._();

  factory KbTableNote([void updates(KbTableNoteBuilder b)]) = _$KbTableNote;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbTableNoteBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbTableNote> get serializer => _$KbTableNoteSerializer();
}

class _$KbTableNoteSerializer implements PrimitiveSerializer<KbTableNote> {
  @override
  final Iterable<Type> types = const [KbTableNote, _$KbTableNote];

  @override
  final String wireName = r'KbTableNote';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbTableNote object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.mark != null) {
      yield r'mark';
      yield serializers.serialize(
        object.mark,
        specifiedType: const FullType(String),
      );
    }
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    if (object.true_ != null) {
      yield r'true';
      yield serializers.serialize(
        object.true_,
        specifiedType: const FullType(String),
      );
    }
    if (object.states != null) {
      yield r'states';
      yield serializers.serialize(
        object.states,
        specifiedType: const FullType(bool),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    KbTableNote object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbTableNoteBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'mark':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mark = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'true':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.true_ = valueDes;
          break;
        case r'states':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.states = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbTableNote deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbTableNoteBuilder();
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


