//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/context_turn.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_turn200_response.g.dart';

/// ContextsTurn200Response
///
/// Properties:
/// * [ok] 
/// * [turn] 
@BuiltValue()
abstract class ContextsTurn200Response implements Built<ContextsTurn200Response, ContextsTurn200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'turn')
  ContextTurn? get turn;

  ContextsTurn200Response._();

  factory ContextsTurn200Response([void updates(ContextsTurn200ResponseBuilder b)]) = _$ContextsTurn200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsTurn200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsTurn200Response> get serializer => _$ContextsTurn200ResponseSerializer();
}

class _$ContextsTurn200ResponseSerializer implements PrimitiveSerializer<ContextsTurn200Response> {
  @override
  final Iterable<Type> types = const [ContextsTurn200Response, _$ContextsTurn200Response];

  @override
  final String wireName = r'ContextsTurn200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsTurn200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'turn';
    yield object.turn == null ? null : serializers.serialize(
      object.turn,
      specifiedType: const FullType.nullable(ContextTurn),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsTurn200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsTurn200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        case r'turn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContextTurn),
          ) as ContextTurn?;
          if (valueDes == null) continue;
          result.turn.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextsTurn200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsTurn200ResponseBuilder();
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


