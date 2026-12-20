//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/tasks_follow_up_request_budget.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_follow_up_request.g.dart';

/// TasksFollowUpRequest
///
/// Properties:
/// * [text] - The follow-up — \"and next week?\", \"carry on\".
/// * [model] - Move the task to another model for this turn and after.
/// * [budget] 
@BuiltValue()
abstract class TasksFollowUpRequest implements Built<TasksFollowUpRequest, TasksFollowUpRequestBuilder> {
  /// The follow-up — \"and next week?\", \"carry on\".
  @BuiltValueField(wireName: r'text')
  String get text;

  /// Move the task to another model for this turn and after.
  @BuiltValueField(wireName: r'model')
  String? get model;

  @BuiltValueField(wireName: r'budget')
  TasksFollowUpRequestBudget? get budget;

  TasksFollowUpRequest._();

  factory TasksFollowUpRequest([void updates(TasksFollowUpRequestBuilder b)]) = _$TasksFollowUpRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksFollowUpRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksFollowUpRequest> get serializer => _$TasksFollowUpRequestSerializer();
}

class _$TasksFollowUpRequestSerializer implements PrimitiveSerializer<TasksFollowUpRequest> {
  @override
  final Iterable<Type> types = const [TasksFollowUpRequest, _$TasksFollowUpRequest];

  @override
  final String wireName = r'TasksFollowUpRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksFollowUpRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
    if (object.budget != null) {
      yield r'budget';
      yield serializers.serialize(
        object.budget,
        specifiedType: const FullType(TasksFollowUpRequestBudget),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksFollowUpRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksFollowUpRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'budget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TasksFollowUpRequestBudget),
          ) as TasksFollowUpRequestBudget?;
          if (valueDes == null) continue;
          result.budget.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksFollowUpRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksFollowUpRequestBuilder();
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


