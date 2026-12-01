//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_counts.g.dart';

/// ContextCounts
///
/// Properties:
/// * [chat] 
/// * [note] 
/// * [meeting] 
/// * [brief] 
@BuiltValue()
abstract class ContextCounts implements Built<ContextCounts, ContextCountsBuilder> {
  @BuiltValueField(wireName: r'chat')
  int? get chat;

  @BuiltValueField(wireName: r'note')
  int? get note;

  @BuiltValueField(wireName: r'meeting')
  int? get meeting;

  @BuiltValueField(wireName: r'brief')
  int? get brief;

  ContextCounts._();

  factory ContextCounts([void updates(ContextCountsBuilder b)]) = _$ContextCounts;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextCountsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextCounts> get serializer => _$ContextCountsSerializer();
}

class _$ContextCountsSerializer implements PrimitiveSerializer<ContextCounts> {
  @override
  final Iterable<Type> types = const [ContextCounts, _$ContextCounts];

  @override
  final String wireName = r'ContextCounts';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextCounts object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.chat != null) {
      yield r'chat';
      yield serializers.serialize(
        object.chat,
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
    if (object.meeting != null) {
      yield r'meeting';
      yield serializers.serialize(
        object.meeting,
        specifiedType: const FullType(int),
      );
    }
    if (object.brief != null) {
      yield r'brief';
      yield serializers.serialize(
        object.brief,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextCounts object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextCountsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'chat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.chat = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'meeting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.meeting = valueDes;
          break;
        case r'brief':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.brief = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextCounts deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextCountsBuilder();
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


