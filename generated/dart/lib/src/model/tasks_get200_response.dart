//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/task.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_get200_response.g.dart';

/// TasksGet200Response
///
/// Properties:
/// * [ok] 
/// * [task] 
@BuiltValue()
abstract class TasksGet200Response implements Built<TasksGet200Response, TasksGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'task')
  Task get task;

  TasksGet200Response._();

  factory TasksGet200Response([void updates(TasksGet200ResponseBuilder b)]) = _$TasksGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksGet200Response> get serializer => _$TasksGet200ResponseSerializer();
}

class _$TasksGet200ResponseSerializer implements PrimitiveSerializer<TasksGet200Response> {
  @override
  final Iterable<Type> types = const [TasksGet200Response, _$TasksGet200Response];

  @override
  final String wireName = r'TasksGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'task';
    yield serializers.serialize(
      object.task,
      specifiedType: const FullType(Task),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        case r'task':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Task),
          ) as Task;
          result.task = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksGet200ResponseBuilder();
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


