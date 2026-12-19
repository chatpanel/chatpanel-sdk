//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/task_approvals.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/routine_budget.dart';
import 'package:chatpanel/src/model/schedule.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'routine.g.dart';

/// Routine
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [goal] - Only when one routine is read (routines.get).
/// * [schedule] 
/// * [when_] - The schedule in words
/// * [enabled] 
/// * [nextAt] 
/// * [approvals] 
/// * [model] 
/// * [budget] 
/// * [onMissed] 
/// * [runs] 
/// * [lastAt] 
/// * [lastTaskId] 
/// * [note] - Why the last occurrence did not run; empty when it did.
/// * [createdAt] 
/// * [updatedAt] 
@BuiltValue()
abstract class Routine implements Built<Routine, RoutineBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  /// Only when one routine is read (routines.get).
  @BuiltValueField(wireName: r'goal')
  String? get goal;

  @BuiltValueField(wireName: r'schedule')
  Schedule get schedule;

  /// The schedule in words
  @BuiltValueField(wireName: r'when')
  String get when_;

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  @BuiltValueField(wireName: r'nextAt')
  int? get nextAt;

  @BuiltValueField(wireName: r'approvals')
  TaskApprovals get approvals;
  // enum approvalsEnum {  ask,  auto,  trust,  never,  };

  @BuiltValueField(wireName: r'model')
  String? get model;

  @BuiltValueField(wireName: r'budget')
  RoutineBudget? get budget;

  @BuiltValueField(wireName: r'onMissed')
  RoutineOnMissedEnum? get onMissed;
  // enum onMissedEnum {  skip,  runOnce,  runAll,  };

  @BuiltValueField(wireName: r'runs')
  int get runs;

  @BuiltValueField(wireName: r'lastAt')
  int? get lastAt;

  @BuiltValueField(wireName: r'lastTaskId')
  String? get lastTaskId;

  /// Why the last occurrence did not run; empty when it did.
  @BuiltValueField(wireName: r'note')
  String? get note;

  @BuiltValueField(wireName: r'createdAt')
  int? get createdAt;

  @BuiltValueField(wireName: r'updatedAt')
  int? get updatedAt;

  Routine._();

  factory Routine([void updates(RoutineBuilder b)]) = _$Routine;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RoutineBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Routine> get serializer => _$RoutineSerializer();
}

class _$RoutineSerializer implements PrimitiveSerializer<Routine> {
  @override
  final Iterable<Type> types = const [Routine, _$Routine];

  @override
  final String wireName = r'Routine';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Routine object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.goal != null) {
      yield r'goal';
      yield serializers.serialize(
        object.goal,
        specifiedType: const FullType(String),
      );
    }
    yield r'schedule';
    yield serializers.serialize(
      object.schedule,
      specifiedType: const FullType(Schedule),
    );
    yield r'when';
    yield serializers.serialize(
      object.when_,
      specifiedType: const FullType(String),
    );
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    if (object.nextAt != null) {
      yield r'nextAt';
      yield serializers.serialize(
        object.nextAt,
        specifiedType: const FullType(int),
      );
    }
    yield r'approvals';
    yield serializers.serialize(
      object.approvals,
      specifiedType: const FullType(TaskApprovals),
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
        specifiedType: const FullType(RoutineBudget),
      );
    }
    if (object.onMissed != null) {
      yield r'onMissed';
      yield serializers.serialize(
        object.onMissed,
        specifiedType: const FullType(RoutineOnMissedEnum),
      );
    }
    yield r'runs';
    yield serializers.serialize(
      object.runs,
      specifiedType: const FullType(int),
    );
    if (object.lastAt != null) {
      yield r'lastAt';
      yield serializers.serialize(
        object.lastAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.lastTaskId != null) {
      yield r'lastTaskId';
      yield serializers.serialize(
        object.lastTaskId,
        specifiedType: const FullType(String),
      );
    }
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(String),
      );
    }
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.updatedAt != null) {
      yield r'updatedAt';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Routine object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RoutineBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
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
            specifiedType: const FullType(Schedule),
          ) as Schedule;
          result.schedule.replace(valueDes);
          break;
        case r'when':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.when_ = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'nextAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.nextAt = valueDes;
          break;
        case r'approvals':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskApprovals),
          ) as TaskApprovals;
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
        case r'budget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RoutineBudget),
          ) as RoutineBudget?;
          if (valueDes == null) continue;
          result.budget.replace(valueDes);
          break;
        case r'onMissed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RoutineOnMissedEnum),
          ) as RoutineOnMissedEnum?;
          if (valueDes == null) continue;
          result.onMissed = valueDes;
          break;
        case r'runs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.runs = valueDes;
          break;
        case r'lastAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.lastAt = valueDes;
          break;
        case r'lastTaskId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lastTaskId = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Routine deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RoutineBuilder();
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


class RoutineOnMissedEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'skip')
  static const RoutineOnMissedEnum skip = _$routineOnMissedEnum_skip;
  @BuiltValueEnumConst(wireName: r'runOnce')
  static const RoutineOnMissedEnum runOnce = _$routineOnMissedEnum_runOnce;
  @BuiltValueEnumConst(wireName: r'runAll')
  static const RoutineOnMissedEnum runAll = _$routineOnMissedEnum_runAll;

  static Serializer<RoutineOnMissedEnum> get serializer => _$routineOnMissedEnumSerializer;

  const RoutineOnMissedEnum._(String name): super(name);

  static BuiltSet<RoutineOnMissedEnum> get values => _$routineOnMissedEnumValues;
  static RoutineOnMissedEnum valueOf(String name) => _$routineOnMissedEnumValueOf(name);
}

