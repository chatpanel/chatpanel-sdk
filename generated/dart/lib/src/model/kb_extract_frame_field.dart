//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_extract_cite.dart';
import 'package:chatpanel/src/model/kb_need.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_extract_result.dart';
import 'package:chatpanel/src/model/kb_extract_result_trace.dart';
import 'package:chatpanel/src/model/kb_extract_result_cases_inner.dart';
import 'package:chatpanel/src/model/kb_extract_value.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'kb_extract_frame_field.g.dart';

/// On a `step`, the field's id; on a `field`, the field as `fields` would hold it.
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [state] - `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+).
/// * [values] 
/// * [rules] - For a number: what the documents state in words in its place, each quoted and cited; `value` is those words.
/// * [rejected] 
/// * [passages] 
/// * [error] 
/// * [sameAs] - Answered by this field's lookup.
/// * [needs] 
/// * [cases] - With `cases` asked: each by its state. `general`: no value of its own, and one that is limited to no case.
/// * [more] - Its passages or its time ran out while they were still giving values: there may be more than these.
/// * [trace] 
@BuiltValue()
abstract class KbExtractFrameField implements Built<KbExtractFrameField, KbExtractFrameFieldBuilder> {
  /// One Of [KbExtractResult], [String]
  OneOf get oneOf;

  KbExtractFrameField._();

  factory KbExtractFrameField([void updates(KbExtractFrameFieldBuilder b)]) = _$KbExtractFrameField;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractFrameFieldBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractFrameField> get serializer => _$KbExtractFrameFieldSerializer();
}

class _$KbExtractFrameFieldSerializer implements PrimitiveSerializer<KbExtractFrameField> {
  @override
  final Iterable<Type> types = const [KbExtractFrameField, _$KbExtractFrameField];

  @override
  final String wireName = r'KbExtractFrameField';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractFrameField object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractFrameField object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  KbExtractFrameField deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractFrameFieldBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(String), FullType(KbExtractResult), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


/// `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+).
class KbExtractFrameFieldStateEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'found')
  static const KbExtractFrameFieldStateEnum found = _$kbExtractFrameFieldStateEnum_found;
  @BuiltValueEnumConst(wireName: r'conflict')
  static const KbExtractFrameFieldStateEnum conflict = _$kbExtractFrameFieldStateEnum_conflict;
  @BuiltValueEnumConst(wireName: r'rule')
  static const KbExtractFrameFieldStateEnum rule = _$kbExtractFrameFieldStateEnum_rule;
  @BuiltValueEnumConst(wireName: r'not_stated')
  static const KbExtractFrameFieldStateEnum notStated = _$kbExtractFrameFieldStateEnum_notStated;
  @BuiltValueEnumConst(wireName: r'no_evidence')
  static const KbExtractFrameFieldStateEnum noEvidence = _$kbExtractFrameFieldStateEnum_noEvidence;
  @BuiltValueEnumConst(wireName: r'not_reached')
  static const KbExtractFrameFieldStateEnum notReached = _$kbExtractFrameFieldStateEnum_notReached;
  @BuiltValueEnumConst(wireName: r'error')
  static const KbExtractFrameFieldStateEnum error = _$kbExtractFrameFieldStateEnum_error;
  @BuiltValueEnumConst(wireName: r'evidence')
  static const KbExtractFrameFieldStateEnum evidence = _$kbExtractFrameFieldStateEnum_evidence;
  @BuiltValueEnumConst(wireName: r'weak')
  static const KbExtractFrameFieldStateEnum weak = _$kbExtractFrameFieldStateEnum_weak;

  static Serializer<KbExtractFrameFieldStateEnum> get serializer => _$kbExtractFrameFieldStateEnumSerializer;

  const KbExtractFrameFieldStateEnum._(String name): super(name);

  static BuiltSet<KbExtractFrameFieldStateEnum> get values => _$kbExtractFrameFieldStateEnumValues;
  static KbExtractFrameFieldStateEnum valueOf(String name) => _$kbExtractFrameFieldStateEnumValueOf(name);
}

