//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/task.dart';
import 'package:chatpanel/src/model/task_summary.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_event.g.dart';

/// TaskEvent
///
/// Properties:
/// * [type] 
/// * [task] 
/// * [summary] 
@BuiltValue()
abstract class TaskEvent implements Built<TaskEvent, TaskEventBuilder> {
  @BuiltValueField(wireName: r'type')
  TaskEventTypeEnum get type;
  // enum typeEnum {  task,  };

  @BuiltValueField(wireName: r'task')
  Task get task;

  @BuiltValueField(wireName: r'summary')
  TaskSummary get summary;

  TaskEvent._();

  factory TaskEvent([void updates(TaskEventBuilder b)]) = _$TaskEvent;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskEventBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskEvent> get serializer => _$TaskEventSerializer();
}

class _$TaskEventSerializer implements PrimitiveSerializer<TaskEvent> {
  @override
  final Iterable<Type> types = const [TaskEvent, _$TaskEvent];

  @override
  final String wireName = r'TaskEvent';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskEvent object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TaskEventTypeEnum),
    );
    yield r'task';
    yield serializers.serialize(
      object.task,
      specifiedType: const FullType(Task),
    );
    yield r'summary';
    yield serializers.serialize(
      object.summary,
      specifiedType: const FullType(TaskSummary),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TaskEvent object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskEventBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskEventTypeEnum),
          ) as TaskEventTypeEnum;
          result.type = valueDes;
          break;
        case r'task':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Task),
          ) as Task;
          result.task = valueDes;
          break;
        case r'summary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskSummary),
          ) as TaskSummary;
          result.summary.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TaskEvent deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskEventBuilder();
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


class TaskEventTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'task')
  static const TaskEventTypeEnum task = _$taskEventTypeEnum_task;

  static Serializer<TaskEventTypeEnum> get serializer => _$taskEventTypeEnumSerializer;

  const TaskEventTypeEnum._(String name): super(name);

  static BuiltSet<TaskEventTypeEnum> get values => _$taskEventTypeEnumValues;
  static TaskEventTypeEnum valueOf(String name) => _$taskEventTypeEnumValueOf(name);
}

