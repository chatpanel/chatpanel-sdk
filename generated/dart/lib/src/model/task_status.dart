//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_status.g.dart';

class TaskStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'queued')
  static const TaskStatus queued = _$queued;
  @BuiltValueEnumConst(wireName: r'running')
  static const TaskStatus running = _$running;
  @BuiltValueEnumConst(wireName: r'waiting')
  static const TaskStatus waiting = _$waiting;
  @BuiltValueEnumConst(wireName: r'paused')
  static const TaskStatus paused = _$paused;
  @BuiltValueEnumConst(wireName: r'done')
  static const TaskStatus done = _$done;
  @BuiltValueEnumConst(wireName: r'failed')
  static const TaskStatus failed = _$failed;
  @BuiltValueEnumConst(wireName: r'stopped')
  static const TaskStatus stopped = _$stopped;

  static Serializer<TaskStatus> get serializer => _$taskStatusSerializer;

  const TaskStatus._(String name): super(name);

  static BuiltSet<TaskStatus> get values => _$values;
  static TaskStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TaskStatusMixin = Object with _$TaskStatusMixin;

