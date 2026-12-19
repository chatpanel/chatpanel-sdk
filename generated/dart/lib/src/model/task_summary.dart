//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/task_approvals.dart';
import 'package:chatpanel/src/model/task_browser.dart';
import 'package:chatpanel/src/model/routine_budget.dart';
import 'package:chatpanel/src/model/task_need.dart';
import 'package:chatpanel/src/model/task_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_summary.g.dart';

/// TaskSummary
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [from] 
/// * [status] 
/// * [reason] 
/// * [approvals] 
/// * [browser] 
/// * [need] 
/// * [steps] 
/// * [budget] 
/// * [activeMs] 
/// * [createdAt] 
/// * [updatedAt] 
@BuiltValue()
abstract class TaskSummary implements Built<TaskSummary, TaskSummaryBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'from')
  String? get from;

  @BuiltValueField(wireName: r'status')
  TaskStatus get status;
  // enum statusEnum {  queued,  running,  waiting,  paused,  done,  failed,  stopped,  };

  @BuiltValueField(wireName: r'reason')
  String? get reason;

  @BuiltValueField(wireName: r'approvals')
  TaskApprovals? get approvals;
  // enum approvalsEnum {  ask,  auto,  trust,  never,  };

  @BuiltValueField(wireName: r'browser')
  TaskBrowser? get browser;
  // enum browserEnum {  own,  separate,  };

  @BuiltValueField(wireName: r'need')
  TaskNeed? get need;

  @BuiltValueField(wireName: r'steps')
  int get steps;

  @BuiltValueField(wireName: r'budget')
  RoutineBudget? get budget;

  @BuiltValueField(wireName: r'activeMs')
  int? get activeMs;

  @BuiltValueField(wireName: r'createdAt')
  int? get createdAt;

  @BuiltValueField(wireName: r'updatedAt')
  int? get updatedAt;

  TaskSummary._();

  factory TaskSummary([void updates(TaskSummaryBuilder b)]) = _$TaskSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskSummary> get serializer => _$TaskSummarySerializer();
}

class _$TaskSummarySerializer implements PrimitiveSerializer<TaskSummary> {
  @override
  final Iterable<Type> types = const [TaskSummary, _$TaskSummary];

  @override
  final String wireName = r'TaskSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskSummary object, {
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
    if (object.from != null) {
      yield r'from';
      yield serializers.serialize(
        object.from,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(TaskStatus),
    );
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType(String),
      );
    }
    if (object.approvals != null) {
      yield r'approvals';
      yield serializers.serialize(
        object.approvals,
        specifiedType: const FullType(TaskApprovals),
      );
    }
    if (object.browser != null) {
      yield r'browser';
      yield serializers.serialize(
        object.browser,
        specifiedType: const FullType(TaskBrowser),
      );
    }
    if (object.need != null) {
      yield r'need';
      yield serializers.serialize(
        object.need,
        specifiedType: const FullType(TaskNeed),
      );
    }
    yield r'steps';
    yield serializers.serialize(
      object.steps,
      specifiedType: const FullType(int),
    );
    if (object.budget != null) {
      yield r'budget';
      yield serializers.serialize(
        object.budget,
        specifiedType: const FullType(RoutineBudget),
      );
    }
    if (object.activeMs != null) {
      yield r'activeMs';
      yield serializers.serialize(
        object.activeMs,
        specifiedType: const FullType(int),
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
    TaskSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskSummaryBuilder result,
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
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.from = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TaskStatus),
          ) as TaskStatus;
          result.status = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'approvals':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskApprovals),
          ) as TaskApprovals?;
          if (valueDes == null) continue;
          result.approvals = valueDes;
          break;
        case r'browser':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskBrowser),
          ) as TaskBrowser?;
          if (valueDes == null) continue;
          result.browser = valueDes;
          break;
        case r'need':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TaskNeed),
          ) as TaskNeed?;
          if (valueDes == null) continue;
          result.need.replace(valueDes);
          break;
        case r'steps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.steps = valueDes;
          break;
        case r'budget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RoutineBudget),
          ) as RoutineBudget?;
          if (valueDes == null) continue;
          result.budget.replace(valueDes);
          break;
        case r'activeMs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.activeMs = valueDes;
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
  TaskSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskSummaryBuilder();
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


