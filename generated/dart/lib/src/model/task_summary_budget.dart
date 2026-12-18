//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_summary_budget.g.dart';

/// TaskSummaryBudget
///
/// Properties:
/// * [steps] 
/// * [minutes] 
@BuiltValue()
abstract class TaskSummaryBudget implements Built<TaskSummaryBudget, TaskSummaryBudgetBuilder> {
  @BuiltValueField(wireName: r'steps')
  int? get steps;

  @BuiltValueField(wireName: r'minutes')
  int? get minutes;

  TaskSummaryBudget._();

  factory TaskSummaryBudget([void updates(TaskSummaryBudgetBuilder b)]) = _$TaskSummaryBudget;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskSummaryBudgetBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskSummaryBudget> get serializer => _$TaskSummaryBudgetSerializer();
}

class _$TaskSummaryBudgetSerializer implements PrimitiveSerializer<TaskSummaryBudget> {
  @override
  final Iterable<Type> types = const [TaskSummaryBudget, _$TaskSummaryBudget];

  @override
  final String wireName = r'TaskSummaryBudget';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskSummaryBudget object, {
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
    TaskSummaryBudget object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskSummaryBudgetBuilder result,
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
  TaskSummaryBudget deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskSummaryBudgetBuilder();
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


