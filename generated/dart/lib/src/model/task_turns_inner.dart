//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_turns_inner.g.dart';

/// TaskTurnsInner
///
/// Properties:
/// * [ask] 
/// * [answer] 
/// * [status] 
/// * [reason] 
/// * [at] 
@BuiltValue()
abstract class TaskTurnsInner implements Built<TaskTurnsInner, TaskTurnsInnerBuilder> {
  @BuiltValueField(wireName: r'ask')
  String get ask;

  @BuiltValueField(wireName: r'answer')
  String? get answer;

  @BuiltValueField(wireName: r'status')
  TaskTurnsInnerStatusEnum get status;
  // enum statusEnum {  done,  failed,  stopped,  };

  @BuiltValueField(wireName: r'reason')
  String? get reason;

  @BuiltValueField(wireName: r'at')
  int? get at;

  TaskTurnsInner._();

  factory TaskTurnsInner([void updates(TaskTurnsInnerBuilder b)]) = _$TaskTurnsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskTurnsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskTurnsInner> get serializer => _$TaskTurnsInnerSerializer();
}

class _$TaskTurnsInnerSerializer implements PrimitiveSerializer<TaskTurnsInner> {
  @override
  final Iterable<Type> types = const [TaskTurnsInner, _$TaskTurnsInner];

  @override
  final String wireName = r'TaskTurnsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskTurnsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ask';
    yield serializers.serialize(
      object.ask,
      specifiedType: const FullType(String),
    );
    if (object.answer != null) {
      yield r'answer';
      yield serializers.serialize(
        object.answer,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(TaskTurnsInnerStatusEnum),
    );
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType(String),
      );
    }
    if (object.at != null) {
      yield r'at';
      yield serializers.serialize(
        object.at,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TaskTurnsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskTurnsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ask':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.ask = valueDes;
          break;
        case r'answer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.answer = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskTurnsInnerStatusEnum),
          ) as TaskTurnsInnerStatusEnum;
          result.status = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.at = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TaskTurnsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskTurnsInnerBuilder();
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


class TaskTurnsInnerStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'done')
  static const TaskTurnsInnerStatusEnum done = _$taskTurnsInnerStatusEnum_done;
  @BuiltValueEnumConst(wireName: r'failed')
  static const TaskTurnsInnerStatusEnum failed = _$taskTurnsInnerStatusEnum_failed;
  @BuiltValueEnumConst(wireName: r'stopped')
  static const TaskTurnsInnerStatusEnum stopped = _$taskTurnsInnerStatusEnum_stopped;

  static Serializer<TaskTurnsInnerStatusEnum> get serializer => _$taskTurnsInnerStatusEnumSerializer;

  const TaskTurnsInnerStatusEnum._(String name): super(name);

  static BuiltSet<TaskTurnsInnerStatusEnum> get values => _$taskTurnsInnerStatusEnumValues;
  static TaskTurnsInnerStatusEnum valueOf(String name) => _$taskTurnsInnerStatusEnumValueOf(name);
}

