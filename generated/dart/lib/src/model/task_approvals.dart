//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_approvals.g.dart';

/// Who says yes when the task would commit its person (gateway 0.188.0; events task-approval.js). ask — every commit waits for the person (the default, and what older tasks read as). never — the task commits nothing; a commit is refused and it finishes with what is left to do. auto — the gateway's on-device decide model may say yes, seeing only the person's own words, and only for a form step on a site they named; paying, booking, deleting, signing in, creating an account and posting always ask. trust — approval given once (gateway 0.197.0): every commit, and the task's hand-off to the person's coding agent, goes ahead with no judge; paying, booking, deleting, signing in, creating an account and posting still ask. A task created with no mode takes the person's shared Approvals setting. A client that predates it reads `trust` as `ask`. 
class TaskApprovals extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ask')
  static const TaskApprovals ask = _$ask;
  @BuiltValueEnumConst(wireName: r'auto')
  static const TaskApprovals auto = _$auto;
  @BuiltValueEnumConst(wireName: r'trust')
  static const TaskApprovals trust = _$trust;
  @BuiltValueEnumConst(wireName: r'never')
  static const TaskApprovals never = _$never;

  static Serializer<TaskApprovals> get serializer => _$taskApprovalsSerializer;

  const TaskApprovals._(String name): super(name);

  static BuiltSet<TaskApprovals> get values => _$values;
  static TaskApprovals valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TaskApprovalsMixin = Object with _$TaskApprovalsMixin;

