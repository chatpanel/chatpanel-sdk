//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_resume_request.g.dart';

/// TasksResumeRequest
///
/// Properties:
/// * [addSteps] 
/// * [addMinutes] 
@BuiltValue()
abstract class TasksResumeRequest implements Built<TasksResumeRequest, TasksResumeRequestBuilder> {
  @BuiltValueField(wireName: r'addSteps')
  int? get addSteps;

  @BuiltValueField(wireName: r'addMinutes')
  int? get addMinutes;

  TasksResumeRequest._();

  factory TasksResumeRequest([void updates(TasksResumeRequestBuilder b)]) = _$TasksResumeRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksResumeRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksResumeRequest> get serializer => _$TasksResumeRequestSerializer();
}

class _$TasksResumeRequestSerializer implements PrimitiveSerializer<TasksResumeRequest> {
  @override
  final Iterable<Type> types = const [TasksResumeRequest, _$TasksResumeRequest];

  @override
  final String wireName = r'TasksResumeRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksResumeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.addSteps != null) {
      yield r'addSteps';
      yield serializers.serialize(
        object.addSteps,
        specifiedType: const FullType(int),
      );
    }
    if (object.addMinutes != null) {
      yield r'addMinutes';
      yield serializers.serialize(
        object.addMinutes,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksResumeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksResumeRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'addSteps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.addSteps = valueDes;
          break;
        case r'addMinutes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.addMinutes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksResumeRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksResumeRequestBuilder();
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


