//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_stream_event.g.dart';

/// TasksStreamEvent
///
/// Properties:
/// * [type] 
/// * [at] - On `hello`.
/// * [id] - The task that changed.
/// * [removed] 
@BuiltValue()
abstract class TasksStreamEvent implements Built<TasksStreamEvent, TasksStreamEventBuilder> {
  @BuiltValueField(wireName: r'type')
  TasksStreamEventTypeEnum get type;
  // enum typeEnum {  hello,  task,  };

  /// On `hello`.
  @BuiltValueField(wireName: r'at')
  int? get at;

  /// The task that changed.
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'removed')
  bool? get removed;

  TasksStreamEvent._();

  factory TasksStreamEvent([void updates(TasksStreamEventBuilder b)]) = _$TasksStreamEvent;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksStreamEventBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksStreamEvent> get serializer => _$TasksStreamEventSerializer();
}

class _$TasksStreamEventSerializer implements PrimitiveSerializer<TasksStreamEvent> {
  @override
  final Iterable<Type> types = const [TasksStreamEvent, _$TasksStreamEvent];

  @override
  final String wireName = r'TasksStreamEvent';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksStreamEvent object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TasksStreamEventTypeEnum),
    );
    if (object.at != null) {
      yield r'at';
      yield serializers.serialize(
        object.at,
        specifiedType: const FullType(int),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.removed != null) {
      yield r'removed';
      yield serializers.serialize(
        object.removed,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksStreamEvent object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksStreamEventBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TasksStreamEventTypeEnum),
          ) as TasksStreamEventTypeEnum;
          result.type = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.at = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.removed = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksStreamEvent deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksStreamEventBuilder();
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


class TasksStreamEventTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'hello')
  static const TasksStreamEventTypeEnum hello = _$tasksStreamEventTypeEnum_hello;
  @BuiltValueEnumConst(wireName: r'task')
  static const TasksStreamEventTypeEnum task = _$tasksStreamEventTypeEnum_task;

  static Serializer<TasksStreamEventTypeEnum> get serializer => _$tasksStreamEventTypeEnumSerializer;

  const TasksStreamEventTypeEnum._(String name): super(name);

  static BuiltSet<TasksStreamEventTypeEnum> get values => _$tasksStreamEventTypeEnumValues;
  static TasksStreamEventTypeEnum valueOf(String name) => _$tasksStreamEventTypeEnumValueOf(name);
}

