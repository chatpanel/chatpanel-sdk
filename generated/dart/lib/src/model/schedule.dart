//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule.g.dart';

/// When — wall clock, in the gateway's local time. `once` takes `at`; `interval` `everyMs`; `daily` `hour`, `minute` and `weekdaysOnly`; `weekly` also `weekday` (Sunday = 0); `cron` a five-field `expr`.
///
/// Properties:
/// * [kind] 
/// * [at] 
/// * [everyMs] 
/// * [hour] 
/// * [minute] 
/// * [weekday] 
/// * [weekdaysOnly] 
/// * [expr] 
@BuiltValue()
abstract class Schedule implements Built<Schedule, ScheduleBuilder> {
  @BuiltValueField(wireName: r'kind')
  ScheduleKindEnum get kind;
  // enum kindEnum {  once,  interval,  daily,  weekly,  cron,  };

  @BuiltValueField(wireName: r'at')
  int? get at;

  @BuiltValueField(wireName: r'everyMs')
  int? get everyMs;

  @BuiltValueField(wireName: r'hour')
  int? get hour;

  @BuiltValueField(wireName: r'minute')
  int? get minute;

  @BuiltValueField(wireName: r'weekday')
  int? get weekday;

  @BuiltValueField(wireName: r'weekdaysOnly')
  bool? get weekdaysOnly;

  @BuiltValueField(wireName: r'expr')
  String? get expr;

  Schedule._();

  factory Schedule([void updates(ScheduleBuilder b)]) = _$Schedule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ScheduleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Schedule> get serializer => _$ScheduleSerializer();
}

class _$ScheduleSerializer implements PrimitiveSerializer<Schedule> {
  @override
  final Iterable<Type> types = const [Schedule, _$Schedule];

  @override
  final String wireName = r'Schedule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Schedule object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(ScheduleKindEnum),
    );
    if (object.at != null) {
      yield r'at';
      yield serializers.serialize(
        object.at,
        specifiedType: const FullType(int),
      );
    }
    if (object.everyMs != null) {
      yield r'everyMs';
      yield serializers.serialize(
        object.everyMs,
        specifiedType: const FullType(int),
      );
    }
    if (object.hour != null) {
      yield r'hour';
      yield serializers.serialize(
        object.hour,
        specifiedType: const FullType(int),
      );
    }
    if (object.minute != null) {
      yield r'minute';
      yield serializers.serialize(
        object.minute,
        specifiedType: const FullType(int),
      );
    }
    if (object.weekday != null) {
      yield r'weekday';
      yield serializers.serialize(
        object.weekday,
        specifiedType: const FullType(int),
      );
    }
    if (object.weekdaysOnly != null) {
      yield r'weekdaysOnly';
      yield serializers.serialize(
        object.weekdaysOnly,
        specifiedType: const FullType(bool),
      );
    }
    if (object.expr != null) {
      yield r'expr';
      yield serializers.serialize(
        object.expr,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Schedule object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ScheduleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleKindEnum),
          ) as ScheduleKindEnum;
          result.kind = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.at = valueDes;
          break;
        case r'everyMs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.everyMs = valueDes;
          break;
        case r'hour':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.hour = valueDes;
          break;
        case r'minute':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.minute = valueDes;
          break;
        case r'weekday':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.weekday = valueDes;
          break;
        case r'weekdaysOnly':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.weekdaysOnly = valueDes;
          break;
        case r'expr':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.expr = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Schedule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ScheduleBuilder();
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


class ScheduleKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'once')
  static const ScheduleKindEnum once = _$scheduleKindEnum_once;
  @BuiltValueEnumConst(wireName: r'interval')
  static const ScheduleKindEnum interval = _$scheduleKindEnum_interval;
  @BuiltValueEnumConst(wireName: r'daily')
  static const ScheduleKindEnum daily = _$scheduleKindEnum_daily;
  @BuiltValueEnumConst(wireName: r'weekly')
  static const ScheduleKindEnum weekly = _$scheduleKindEnum_weekly;
  @BuiltValueEnumConst(wireName: r'cron')
  static const ScheduleKindEnum cron = _$scheduleKindEnum_cron;

  static Serializer<ScheduleKindEnum> get serializer => _$scheduleKindEnumSerializer;

  const ScheduleKindEnum._(String name): super(name);

  static BuiltSet<ScheduleKindEnum> get values => _$scheduleKindEnumValues;
  static ScheduleKindEnum valueOf(String name) => _$scheduleKindEnumValueOf(name);
}

