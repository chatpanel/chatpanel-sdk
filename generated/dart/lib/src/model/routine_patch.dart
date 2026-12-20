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

part 'routine_patch.g.dart';

/// RoutinePatch
///
/// Properties:
/// * [goal] 
/// * [schedule] 
/// * [approvals] 
/// * [model] 
/// * [onMissed] 
/// * [enabled] 
/// * [budget] 
@BuiltValue()
abstract class RoutinePatch implements Built<RoutinePatch, RoutinePatchBuilder> {
  @BuiltValueField(wireName: r'goal')
  String? get goal;

  @BuiltValueField(wireName: r'schedule')
  Schedule? get schedule;

  @BuiltValueField(wireName: r'approvals')
  TaskApprovals? get approvals;
  // enum approvalsEnum {  ask,  auto,  trust,  never,  };

  @BuiltValueField(wireName: r'model')
  String? get model;

  @BuiltValueField(wireName: r'onMissed')
  RoutinePatchOnMissedEnum? get onMissed;
  // enum onMissedEnum {  skip,  runOnce,  runAll,  };

  @BuiltValueField(wireName: r'enabled')
  bool? get enabled;

  @BuiltValueField(wireName: r'budget')
  TasksFollowUpRequestBudget? get budget;

  RoutinePatch._();

  factory RoutinePatch([void updates(RoutinePatchBuilder b)]) = _$RoutinePatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RoutinePatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RoutinePatch> get serializer => _$RoutinePatchSerializer();
}

class _$RoutinePatchSerializer implements PrimitiveSerializer<RoutinePatch> {
  @override
  final Iterable<Type> types = const [RoutinePatch, _$RoutinePatch];

  @override
  final String wireName = r'RoutinePatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RoutinePatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.goal != null) {
      yield r'goal';
      yield serializers.serialize(
        object.goal,
        specifiedType: const FullType(String),
      );
    }
    if (object.schedule != null) {
      yield r'schedule';
      yield serializers.serialize(
        object.schedule,
        specifiedType: const FullType(Schedule),
      );
    }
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
        specifiedType: const FullType(RoutinePatchOnMissedEnum),
      );
    }
    if (object.enabled != null) {
      yield r'enabled';
      yield serializers.serialize(
        object.enabled,
        specifiedType: const FullType(bool),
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
    RoutinePatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RoutinePatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'goal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.goal = valueDes;
          break;
        case r'schedule':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Schedule),
          ) as Schedule?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(RoutinePatchOnMissedEnum),
          ) as RoutinePatchOnMissedEnum?;
          if (valueDes == null) continue;
          result.onMissed = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.enabled = valueDes;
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
  RoutinePatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RoutinePatchBuilder();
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


class RoutinePatchOnMissedEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'skip')
  static const RoutinePatchOnMissedEnum skip = _$routinePatchOnMissedEnum_skip;
  @BuiltValueEnumConst(wireName: r'runOnce')
  static const RoutinePatchOnMissedEnum runOnce = _$routinePatchOnMissedEnum_runOnce;
  @BuiltValueEnumConst(wireName: r'runAll')
  static const RoutinePatchOnMissedEnum runAll = _$routinePatchOnMissedEnum_runAll;

  static Serializer<RoutinePatchOnMissedEnum> get serializer => _$routinePatchOnMissedEnumSerializer;

  const RoutinePatchOnMissedEnum._(String name): super(name);

  static BuiltSet<RoutinePatchOnMissedEnum> get values => _$routinePatchOnMissedEnumValues;
  static RoutinePatchOnMissedEnum valueOf(String name) => _$routinePatchOnMissedEnumValueOf(name);
}

