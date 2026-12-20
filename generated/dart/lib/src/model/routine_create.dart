//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/task_approvals.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/tasks_follow_up_request_budget.dart';
import 'package:chatpanel/src/model/schedule.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'routine_create.g.dart';

/// RoutineCreate
///
/// Properties:
/// * [goal] - The person's own words — each run's goal.
/// * [schedule] 
/// * [approvals] 
/// * [model] - The model each run uses; absent means the gateway's tasks.model.
/// * [onMissed] 
/// * [budget] 
@BuiltValue()
abstract class RoutineCreate implements Built<RoutineCreate, RoutineCreateBuilder> {
  /// The person's own words — each run's goal.
  @BuiltValueField(wireName: r'goal')
  String get goal;

  @BuiltValueField(wireName: r'schedule')
  Schedule get schedule;

  @BuiltValueField(wireName: r'approvals')
  TaskApprovals? get approvals;
  // enum approvalsEnum {  ask,  auto,  trust,  never,  };

  /// The model each run uses; absent means the gateway's tasks.model.
  @BuiltValueField(wireName: r'model')
  String? get model;

  @BuiltValueField(wireName: r'onMissed')
  RoutineCreateOnMissedEnum? get onMissed;
  // enum onMissedEnum {  skip,  runOnce,  runAll,  };

  @BuiltValueField(wireName: r'budget')
  TasksFollowUpRequestBudget? get budget;

  RoutineCreate._();

  factory RoutineCreate([void updates(RoutineCreateBuilder b)]) = _$RoutineCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RoutineCreateBuilder b) => b
      ..onMissed = RoutineCreateOnMissedEnum.valueOf('runOnce');

  @BuiltValueSerializer(custom: true)
  static Serializer<RoutineCreate> get serializer => _$RoutineCreateSerializer();
}

class _$RoutineCreateSerializer implements PrimitiveSerializer<RoutineCreate> {
  @override
  final Iterable<Type> types = const [RoutineCreate, _$RoutineCreate];

  @override
  final String wireName = r'RoutineCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RoutineCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'goal';
    yield serializers.serialize(
      object.goal,
      specifiedType: const FullType(String),
    );
    yield r'schedule';
    yield serializers.serialize(
      object.schedule,
      specifiedType: const FullType(Schedule),
    );
    if (object.approvals != null) {
      yield r'approvals';
      yield serializers.serialize(
        object.approvals,
        specifiedType: const FullType(TaskApprovals),
      );
    }
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
    if (object.onMissed != null) {
      yield r'onMissed';
      yield serializers.serialize(
        object.onMissed,
        specifiedType: const FullType(RoutineCreateOnMissedEnum),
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
    RoutineCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RoutineCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'goal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.goal = valueDes;
          break;
        case r'schedule':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Schedule),
          ) as Schedule;
          result.schedule.replace(valueDes);
          break;
        case r'approvals':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskApprovals),
          ) as TaskApprovals?;
          if (valueDes == null) continue;
          result.approvals = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'onMissed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RoutineCreateOnMissedEnum),
          ) as RoutineCreateOnMissedEnum?;
          if (valueDes == null) continue;
          result.onMissed = valueDes;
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
  RoutineCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RoutineCreateBuilder();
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


class RoutineCreateOnMissedEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'skip')
  static const RoutineCreateOnMissedEnum skip = _$routineCreateOnMissedEnum_skip;
  @BuiltValueEnumConst(wireName: r'runOnce')
  static const RoutineCreateOnMissedEnum runOnce = _$routineCreateOnMissedEnum_runOnce;
  @BuiltValueEnumConst(wireName: r'runAll')
  static const RoutineCreateOnMissedEnum runAll = _$routineCreateOnMissedEnum_runAll;

  static Serializer<RoutineCreateOnMissedEnum> get serializer => _$routineCreateOnMissedEnumSerializer;

  const RoutineCreateOnMissedEnum._(String name): super(name);

  static BuiltSet<RoutineCreateOnMissedEnum> get values => _$routineCreateOnMissedEnumValues;
  static RoutineCreateOnMissedEnum valueOf(String name) => _$routineCreateOnMissedEnumValueOf(name);
}

