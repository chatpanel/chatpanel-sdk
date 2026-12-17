//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_record_counts.g.dart';

/// The Library only, and only to a caller who may read `/v1/history`: how many of the person's records it answers from. A kind with none is absent.
///
/// Properties:
/// * [meeting] 
/// * [note] 
/// * [chat] 
@BuiltValue()
abstract class KbRecordCounts implements Built<KbRecordCounts, KbRecordCountsBuilder> {
  @BuiltValueField(wireName: r'meeting')
  int? get meeting;

  @BuiltValueField(wireName: r'note')
  int? get note;

  @BuiltValueField(wireName: r'chat')
  int? get chat;

  KbRecordCounts._();

  factory KbRecordCounts([void updates(KbRecordCountsBuilder b)]) = _$KbRecordCounts;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbRecordCountsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbRecordCounts> get serializer => _$KbRecordCountsSerializer();
}

class _$KbRecordCountsSerializer implements PrimitiveSerializer<KbRecordCounts> {
  @override
  final Iterable<Type> types = const [KbRecordCounts, _$KbRecordCounts];

  @override
  final String wireName = r'KbRecordCounts';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbRecordCounts object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.meeting != null) {
      yield r'meeting';
      yield serializers.serialize(
        object.meeting,
        specifiedType: const FullType(int),
      );
    }
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(int),
      );
    }
    if (object.chat != null) {
      yield r'chat';
      yield serializers.serialize(
        object.chat,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbRecordCounts object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbRecordCountsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'meeting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.meeting = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'chat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.chat = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbRecordCounts deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbRecordCountsBuilder();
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


