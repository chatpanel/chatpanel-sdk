//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'runtime_service_request.g.dart';

/// RuntimeServiceRequest
///
/// Properties:
/// * [action] 
/// * [model] - With `action: model` or `delete-model` — a catalogue id or a Hugging Face owner/name (a GGUF as owner/repo:QUANT).
/// * [force] - With `action: start` (gateway 0.74+) — start a native model past the live-memory check (`GET /v1/runtime/plan`).
@BuiltValue()
abstract class RuntimeServiceRequest implements Built<RuntimeServiceRequest, RuntimeServiceRequestBuilder> {
  @BuiltValueField(wireName: r'action')
  RuntimeServiceRequestActionEnum? get action;
  // enum actionEnum {  start,  stop,  model,  tune,  profile,  pull,  cancel,  install,  update,  build,  remove,  delete-model,  };

  /// With `action: model` or `delete-model` — a catalogue id or a Hugging Face owner/name (a GGUF as owner/repo:QUANT).
  @BuiltValueField(wireName: r'model')
  String? get model;

  /// With `action: start` (gateway 0.74+) — start a native model past the live-memory check (`GET /v1/runtime/plan`).
  @BuiltValueField(wireName: r'force')
  bool? get force;

  RuntimeServiceRequest._();

  factory RuntimeServiceRequest([void updates(RuntimeServiceRequestBuilder b)]) = _$RuntimeServiceRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuntimeServiceRequestBuilder b) => b
      ..action = RuntimeServiceRequestActionEnum.valueOf('start');

  @BuiltValueSerializer(custom: true)
  static Serializer<RuntimeServiceRequest> get serializer => _$RuntimeServiceRequestSerializer();
}

class _$RuntimeServiceRequestSerializer implements PrimitiveSerializer<RuntimeServiceRequest> {
  @override
  final Iterable<Type> types = const [RuntimeServiceRequest, _$RuntimeServiceRequest];

  @override
  final String wireName = r'RuntimeServiceRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuntimeServiceRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.action != null) {
      yield r'action';
      yield serializers.serialize(
        object.action,
        specifiedType: const FullType(RuntimeServiceRequestActionEnum),
      );
    }
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
    if (object.force != null) {
      yield r'force';
      yield serializers.serialize(
        object.force,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RuntimeServiceRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuntimeServiceRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'action':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RuntimeServiceRequestActionEnum),
          ) as RuntimeServiceRequestActionEnum?;
          if (valueDes == null) continue;
          result.action = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'force':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.force = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RuntimeServiceRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuntimeServiceRequestBuilder();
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


class RuntimeServiceRequestActionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'start')
  static const RuntimeServiceRequestActionEnum start = _$runtimeServiceRequestActionEnum_start;
  @BuiltValueEnumConst(wireName: r'stop')
  static const RuntimeServiceRequestActionEnum stop = _$runtimeServiceRequestActionEnum_stop;
  @BuiltValueEnumConst(wireName: r'model')
  static const RuntimeServiceRequestActionEnum model = _$runtimeServiceRequestActionEnum_model;
  @BuiltValueEnumConst(wireName: r'tune')
  static const RuntimeServiceRequestActionEnum tune = _$runtimeServiceRequestActionEnum_tune;
  @BuiltValueEnumConst(wireName: r'profile')
  static const RuntimeServiceRequestActionEnum profile = _$runtimeServiceRequestActionEnum_profile;
  @BuiltValueEnumConst(wireName: r'pull')
  static const RuntimeServiceRequestActionEnum pull = _$runtimeServiceRequestActionEnum_pull;
  @BuiltValueEnumConst(wireName: r'cancel')
  static const RuntimeServiceRequestActionEnum cancel = _$runtimeServiceRequestActionEnum_cancel;
  @BuiltValueEnumConst(wireName: r'install')
  static const RuntimeServiceRequestActionEnum install = _$runtimeServiceRequestActionEnum_install;
  @BuiltValueEnumConst(wireName: r'update')
  static const RuntimeServiceRequestActionEnum update = _$runtimeServiceRequestActionEnum_update;
  @BuiltValueEnumConst(wireName: r'build')
  static const RuntimeServiceRequestActionEnum build = _$runtimeServiceRequestActionEnum_build;
  @BuiltValueEnumConst(wireName: r'remove')
  static const RuntimeServiceRequestActionEnum remove = _$runtimeServiceRequestActionEnum_remove;
  @BuiltValueEnumConst(wireName: r'delete-model')
  static const RuntimeServiceRequestActionEnum deleteModel = _$runtimeServiceRequestActionEnum_deleteModel;

  static Serializer<RuntimeServiceRequestActionEnum> get serializer => _$runtimeServiceRequestActionEnumSerializer;

  const RuntimeServiceRequestActionEnum._(String name): super(name);

  static BuiltSet<RuntimeServiceRequestActionEnum> get values => _$runtimeServiceRequestActionEnumValues;
  static RuntimeServiceRequestActionEnum valueOf(String name) => _$runtimeServiceRequestActionEnumValueOf(name);
}

