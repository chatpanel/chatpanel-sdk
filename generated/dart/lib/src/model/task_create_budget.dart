//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_create_budget.g.dart';

/// TaskCreateBudget
///
/// Properties:
/// * [steps] 
/// * [minutes] - Active minutes; time spent waiting on the person does not count.
@BuiltValue()
abstract class TaskCreateBudget implements Built<TaskCreateBudget, TaskCreateBudgetBuilder> {
  @BuiltValueField(wireName: r'steps')
  int? get steps;

  /// Active minutes; time spent waiting on the person does not count.
  @BuiltValueField(wireName: r'minutes')
  int? get minutes;

  TaskCreateBudget._();

  factory TaskCreateBudget([void updates(TaskCreateBudgetBuilder b)]) = _$TaskCreateBudget;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskCreateBudgetBuilder b) => b
      ..steps = 40
      ..minutes = 20;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskCreateBudget> get serializer => _$TaskCreateBudgetSerializer();
}

class _$TaskCreateBudgetSerializer implements PrimitiveSerializer<TaskCreateBudget> {
  @override
  final Iterable<Type> types = const [TaskCreateBudget, _$TaskCreateBudget];

  @override
  final String wireName = r'TaskCreateBudget';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskCreateBudget object, {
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
    TaskCreateBudget object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskCreateBudgetBuilder result,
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
  TaskCreateBudget deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskCreateBudgetBuilder();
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


