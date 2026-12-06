//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/tailscale_state_row.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tailscale_state.g.dart';

/// TailscaleState
///
/// Properties:
/// * [state] 
/// * [address] - This computer's https://…ts.net origin.
/// * [tailnet] - The tailnet's DNS name (never its owner's email).
/// * [serving] 
/// * [servingOther] - Another target already on the Link path — setting up replaces it.
/// * [why] - What the person does about a state that is not ready.
/// * [row] 
@BuiltValue()
abstract class TailscaleState implements Built<TailscaleState, TailscaleStateBuilder> {
  @BuiltValueField(wireName: r'state')
  TailscaleStateStateEnum get state;
  // enum stateEnum {  missing,  stopped,  no-https,  ready,  serving,  };

  /// This computer's https://…ts.net origin.
  @BuiltValueField(wireName: r'address')
  String? get address;

  /// The tailnet's DNS name (never its owner's email).
  @BuiltValueField(wireName: r'tailnet')
  String? get tailnet;

  @BuiltValueField(wireName: r'serving')
  bool? get serving;

  /// Another target already on the Link path — setting up replaces it.
  @BuiltValueField(wireName: r'servingOther')
  String? get servingOther;

  /// What the person does about a state that is not ready.
  @BuiltValueField(wireName: r'why')
  String? get why;

  @BuiltValueField(wireName: r'row')
  TailscaleStateRow? get row;

  TailscaleState._();

  factory TailscaleState([void updates(TailscaleStateBuilder b)]) = _$TailscaleState;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TailscaleStateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TailscaleState> get serializer => _$TailscaleStateSerializer();
}

class _$TailscaleStateSerializer implements PrimitiveSerializer<TailscaleState> {
  @override
  final Iterable<Type> types = const [TailscaleState, _$TailscaleState];

  @override
  final String wireName = r'TailscaleState';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TailscaleState object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(TailscaleStateStateEnum),
    );
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.tailnet != null) {
      yield r'tailnet';
      yield serializers.serialize(
        object.tailnet,
        specifiedType: const FullType(String),
      );
    }
    if (object.serving != null) {
      yield r'serving';
      yield serializers.serialize(
        object.serving,
        specifiedType: const FullType(bool),
      );
    }
    if (object.servingOther != null) {
      yield r'servingOther';
      yield serializers.serialize(
        object.servingOther,
        specifiedType: const FullType(String),
      );
    }
    if (object.why != null) {
      yield r'why';
      yield serializers.serialize(
        object.why,
        specifiedType: const FullType(String),
      );
    }
    if (object.row != null) {
      yield r'row';
      yield serializers.serialize(
        object.row,
        specifiedType: const FullType(TailscaleStateRow),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TailscaleState object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TailscaleStateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TailscaleStateStateEnum),
          ) as TailscaleStateStateEnum;
          result.state = valueDes;
          break;
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address = valueDes;
          break;
        case r'tailnet':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.tailnet = valueDes;
          break;
        case r'serving':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.serving = valueDes;
          break;
        case r'servingOther':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.servingOther = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.why = valueDes;
          break;
        case r'row':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TailscaleStateRow),
          ) as TailscaleStateRow?;
          if (valueDes == null) continue;
          result.row.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TailscaleState deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TailscaleStateBuilder();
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


class TailscaleStateStateEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'missing')
  static const TailscaleStateStateEnum missing = _$tailscaleStateStateEnum_missing;
  @BuiltValueEnumConst(wireName: r'stopped')
  static const TailscaleStateStateEnum stopped = _$tailscaleStateStateEnum_stopped;
  @BuiltValueEnumConst(wireName: r'no-https')
  static const TailscaleStateStateEnum noHttps = _$tailscaleStateStateEnum_noHttps;
  @BuiltValueEnumConst(wireName: r'ready')
  static const TailscaleStateStateEnum ready = _$tailscaleStateStateEnum_ready;
  @BuiltValueEnumConst(wireName: r'serving')
  static const TailscaleStateStateEnum serving = _$tailscaleStateStateEnum_serving;

  static Serializer<TailscaleStateStateEnum> get serializer => _$tailscaleStateStateEnumSerializer;

  const TailscaleStateStateEnum._(String name): super(name);

  static BuiltSet<TailscaleStateStateEnum> get values => _$tailscaleStateStateEnumValues;
  static TailscaleStateStateEnum valueOf(String name) => _$tailscaleStateStateEnumValueOf(name);
}

