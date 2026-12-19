//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_browser.g.dart';

/// Where the task browses when it must act on a site (it searches and reads without a browser first): `own` is the person's Chrome, signed in, through the ChatPanel side panel, in a minimised window — only for a task that panel started, and the task carries on in `separate` when the panel is closed; `separate` is the gateway's own Chrome profile (gateway 0.192.0+). 
class TaskBrowser extends EnumClass {

  @BuiltValueEnumConst(wireName: r'own')
  static const TaskBrowser own = _$own;
  @BuiltValueEnumConst(wireName: r'separate')
  static const TaskBrowser separate = _$separate;

  static Serializer<TaskBrowser> get serializer => _$taskBrowserSerializer;

  const TaskBrowser._(String name): super(name);

  static BuiltSet<TaskBrowser> get values => _$values;
  static TaskBrowser valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TaskBrowserMixin = Object with _$TaskBrowserMixin;

