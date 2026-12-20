//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_follow_up_request_budget.g.dart';

/// TasksFollowUpRequestBudget
///
/// Properties:
/// * [steps] 
/// * [minutes] 
@BuiltValue()
abstract class TasksFollowUpRequestBudget implements Built<TasksFollowUpRequestBudget, TasksFollowUpRequestBudgetBuilder> {
  @BuiltValueField(wireName: r'steps')
  int? get steps;

  @BuiltValueField(wireName: r'minutes')
  int? get minutes;

  TasksFollowUpRequestBudget._();

  factory TasksFollowUpRequestBudget([void updates(TasksFollowUpRequestBudgetBuilder b)]) = _$TasksFollowUpRequestBudget;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksFollowUpRequestBudgetBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksFollowUpRequestBudget> get serializer => _$TasksFollowUpRequestBudgetSerializer();
}

class _$TasksFollowUpRequestBudgetSerializer implements PrimitiveSerializer<TasksFollowUpRequestBudget> {
  @override
  final Iterable<Type> types = const [TasksFollowUpRequestBudget, _$TasksFollowUpRequestBudget];

  @override
  final String wireName = r'TasksFollowUpRequestBudget';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksFollowUpRequestBudget object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.steps != null) {
      yield r'steps';
      yield serializers.serialize(
        object.steps,
        specifiedType: const FullType(int),
      );
    }
    if (object.minutes != null) {
      yield r'minutes';
      yield serializers.serialize(
        object.minutes,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksFollowUpRequestBudget object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksFollowUpRequestBudgetBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'steps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.steps = valueDes;
          break;
        case r'minutes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.minutes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksFollowUpRequestBudget deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksFollowUpRequestBudgetBuilder();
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


