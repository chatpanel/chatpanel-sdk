//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_reach.dart';
import 'package:chatpanel/src/model/kb_extract_frame_field.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_frame.g.dart';

/// One frame of a streamed extraction.
///
/// Properties:
/// * [type] 
/// * [at] - On a `step`: it begins, or it is over.
/// * [title] - On a `step`: the field's name.
/// * [field] 
/// * [step] - `stage` (search, read, propose, confirm, seek) and what it was given and passed on; with `steps: text`, the `prompt` too.
/// * [report] - On `done`.
/// * [reach] 
/// * [next] - On `done`: the fields not reached.
/// * [model] 
/// * [error] - On `error`: `message`.
@BuiltValue()
abstract class KbExtractFrame implements Built<KbExtractFrame, KbExtractFrameBuilder> {
  @BuiltValueField(wireName: r'type')
  KbExtractFrameTypeEnum get type;
  // enum typeEnum {  step,  field,  done,  error,  };

  /// On a `step`: it begins, or it is over.
  @BuiltValueField(wireName: r'at')
  KbExtractFrameAtEnum? get at;
  // enum atEnum {  start,  end,  };

  /// On a `step`: the field's name.
  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'field')
  KbExtractFrameField? get field;

  /// `stage` (search, read, propose, confirm, seek) and what it was given and passed on; with `steps: text`, the `prompt` too.
  @BuiltValueField(wireName: r'step')
  BuiltMap<String, JsonObject?>? get step;

  /// On `done`.
  @BuiltValueField(wireName: r'report')
  BuiltMap<String, JsonObject?>? get report;

  @BuiltValueField(wireName: r'reach')
  KbReach? get reach;

  /// On `done`: the fields not reached.
  @BuiltValueField(wireName: r'next')
  BuiltList<String>? get next;

  @BuiltValueField(wireName: r'model')
  String? get model;

  /// On `error`: `message`.
  @BuiltValueField(wireName: r'error')
  BuiltMap<String, JsonObject?>? get error;

  KbExtractFrame._();

  factory KbExtractFrame([void updates(KbExtractFrameBuilder b)]) = _$KbExtractFrame;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractFrameBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractFrame> get serializer => _$KbExtractFrameSerializer();
}

class _$KbExtractFrameSerializer implements PrimitiveSerializer<KbExtractFrame> {
  @override
  final Iterable<Type> types = const [KbExtractFrame, _$KbExtractFrame];

  @override
  final String wireName = r'KbExtractFrame';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractFrame object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(KbExtractFrameTypeEnum),
    );
    if (object.at != null) {
      yield r'at';
      yield serializers.serialize(
        object.at,
        specifiedType: const FullType(KbExtractFrameAtEnum),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.field != null) {
      yield r'field';
      yield serializers.serialize(
        object.field,
        specifiedType: const FullType(KbExtractFrameField),
      );
    }
    if (object.step != null) {
      yield r'step';
      yield serializers.serialize(
        object.step,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.report != null) {
      yield r'report';
      yield serializers.serialize(
        object.report,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.reach != null) {
      yield r'reach';
      yield serializers.serialize(
        object.reach,
        specifiedType: const FullType(KbReach),
      );
    }
    if (object.next != null) {
      yield r'next';
      yield serializers.serialize(
        object.next,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractFrame object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractFrameBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbExtractFrameTypeEnum),
          ) as KbExtractFrameTypeEnum;
          result.type = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbExtractFrameAtEnum),
          ) as KbExtractFrameAtEnum?;
          if (valueDes == null) continue;
          result.at = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'field':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbExtractFrameField),
          ) as KbExtractFrameField?;
          if (valueDes == null) continue;
          result.field.replace(valueDes);
          break;
        case r'step':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.step.replace(valueDes);
          break;
        case r'report':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.report.replace(valueDes);
          break;
        case r'reach':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbReach),
          ) as KbReach?;
          if (valueDes == null) continue;
          result.reach.replace(valueDes);
          break;
        case r'next':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.next.replace(valueDes);
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.error.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractFrame deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractFrameBuilder();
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


class KbExtractFrameTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'step')
  static const KbExtractFrameTypeEnum step = _$kbExtractFrameTypeEnum_step;
  @BuiltValueEnumConst(wireName: r'field')
  static const KbExtractFrameTypeEnum field = _$kbExtractFrameTypeEnum_field;
  @BuiltValueEnumConst(wireName: r'done')
  static const KbExtractFrameTypeEnum done = _$kbExtractFrameTypeEnum_done;
  @BuiltValueEnumConst(wireName: r'error')
  static const KbExtractFrameTypeEnum error = _$kbExtractFrameTypeEnum_error;

  static Serializer<KbExtractFrameTypeEnum> get serializer => _$kbExtractFrameTypeEnumSerializer;

  const KbExtractFrameTypeEnum._(String name): super(name);

  static BuiltSet<KbExtractFrameTypeEnum> get values => _$kbExtractFrameTypeEnumValues;
  static KbExtractFrameTypeEnum valueOf(String name) => _$kbExtractFrameTypeEnumValueOf(name);
}

/// On a `step`: it begins, or it is over.
class KbExtractFrameAtEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'start')
  static const KbExtractFrameAtEnum start = _$kbExtractFrameAtEnum_start;
  @BuiltValueEnumConst(wireName: r'end')
  static const KbExtractFrameAtEnum end = _$kbExtractFrameAtEnum_end;

  static Serializer<KbExtractFrameAtEnum> get serializer => _$kbExtractFrameAtEnumSerializer;

  const KbExtractFrameAtEnum._(String name): super(name);

  static BuiltSet<KbExtractFrameAtEnum> get values => _$kbExtractFrameAtEnumValues;
  static KbExtractFrameAtEnum valueOf(String name) => _$kbExtractFrameAtEnumValueOf(name);
}

