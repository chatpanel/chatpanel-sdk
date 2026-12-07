//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dictation_edit_status.g.dart';

/// DictationEditStatus
///
/// Properties:
/// * [state] - ready, loading, downloading, error or off (not started yet).
/// * [ok] 
/// * [model] 
/// * [error] 
/// * [available] - false on the standalone binary, which cannot run the model.
/// * [approxMB] 
/// * [enabled] 
/// * [onDisk] 
/// * [configured] 
@BuiltValue()
abstract class DictationEditStatus implements Built<DictationEditStatus, DictationEditStatusBuilder> {
  /// ready, loading, downloading, error or off (not started yet).
  @BuiltValueField(wireName: r'state')
  String get state;

  @BuiltValueField(wireName: r'ok')
  bool? get ok;

  @BuiltValueField(wireName: r'model')
  String get model;

  @BuiltValueField(wireName: r'error')
  String? get error;

  /// false on the standalone binary, which cannot run the model.
  @BuiltValueField(wireName: r'available')
  bool? get available;

  @BuiltValueField(wireName: r'approxMB')
  num? get approxMB;

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  @BuiltValueField(wireName: r'onDisk')
  bool get onDisk;

  @BuiltValueField(wireName: r'configured')
  bool? get configured;

  DictationEditStatus._();

  factory DictationEditStatus([void updates(DictationEditStatusBuilder b)]) = _$DictationEditStatus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DictationEditStatusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DictationEditStatus> get serializer => _$DictationEditStatusSerializer();
}

class _$DictationEditStatusSerializer implements PrimitiveSerializer<DictationEditStatus> {
  @override
  final Iterable<Type> types = const [DictationEditStatus, _$DictationEditStatus];

  @override
  final String wireName = r'DictationEditStatus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DictationEditStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(String),
    );
    if (object.ok != null) {
      yield r'ok';
      yield serializers.serialize(
        object.ok,
        specifiedType: const FullType(bool),
      );
    }
    yield r'model';
    yield serializers.serialize(
      object.model,
      specifiedType: const FullType(String),
    );
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.available != null) {
      yield r'available';
      yield serializers.serialize(
        object.available,
        specifiedType: const FullType(bool),
      );
    }
    if (object.approxMB != null) {
      yield r'approxMB';
      yield serializers.serialize(
        object.approxMB,
        specifiedType: const FullType(num),
      );
    }
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    yield r'onDisk';
    yield serializers.serialize(
      object.onDisk,
      specifiedType: const FullType(bool),
    );
    if (object.configured != null) {
      yield r'configured';
      yield serializers.serialize(
        object.configured,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DictationEditStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DictationEditStatusBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.state = valueDes;
          break;
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.ok = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.model = valueDes;
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
          break;
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.available = valueDes;
          break;
        case r'approxMB':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.approxMB = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'onDisk':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.onDisk = valueDes;
          break;
        case r'configured':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.configured = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DictationEditStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DictationEditStatusBuilder();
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


