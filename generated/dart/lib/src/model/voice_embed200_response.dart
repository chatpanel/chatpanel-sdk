//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'voice_embed200_response.g.dart';

/// VoiceEmbed200Response
///
/// Properties:
/// * [vec] - Unit length, five decimals. Its length is the model's (256 for the default).
/// * [seconds] - How much audio was embedded.
/// * [model] - The speaker model that made it — a print from one model does not match another's.
@BuiltValue()
abstract class VoiceEmbed200Response implements Built<VoiceEmbed200Response, VoiceEmbed200ResponseBuilder> {
  /// Unit length, five decimals. Its length is the model's (256 for the default).
  @BuiltValueField(wireName: r'vec')
  BuiltList<num> get vec;

  /// How much audio was embedded.
  @BuiltValueField(wireName: r'seconds')
  num get seconds;

  /// The speaker model that made it — a print from one model does not match another's.
  @BuiltValueField(wireName: r'model')
  String get model;

  VoiceEmbed200Response._();

  factory VoiceEmbed200Response([void updates(VoiceEmbed200ResponseBuilder b)]) = _$VoiceEmbed200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VoiceEmbed200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VoiceEmbed200Response> get serializer => _$VoiceEmbed200ResponseSerializer();
}

class _$VoiceEmbed200ResponseSerializer implements PrimitiveSerializer<VoiceEmbed200Response> {
  @override
  final Iterable<Type> types = const [VoiceEmbed200Response, _$VoiceEmbed200Response];

  @override
  final String wireName = r'VoiceEmbed200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VoiceEmbed200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'vec';
    yield serializers.serialize(
      object.vec,
      specifiedType: const FullType(BuiltList, [FullType(num)]),
    );
    yield r'seconds';
    yield serializers.serialize(
      object.seconds,
      specifiedType: const FullType(num),
    );
    yield r'model';
    yield serializers.serialize(
      object.model,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    VoiceEmbed200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VoiceEmbed200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'vec':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(num)]),
          ) as BuiltList<num>;
          result.vec.replace(valueDes);
          break;
        case r'seconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.seconds = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.model = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VoiceEmbed200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VoiceEmbed200ResponseBuilder();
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


