//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/destination.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'destinations_get200_response.g.dart';

/// DestinationsGet200Response
///
/// Properties:
/// * [destination] 
@BuiltValue()
abstract class DestinationsGet200Response implements Built<DestinationsGet200Response, DestinationsGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'destination')
  Destination get destination;

  DestinationsGet200Response._();

  factory DestinationsGet200Response([void updates(DestinationsGet200ResponseBuilder b)]) = _$DestinationsGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DestinationsGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DestinationsGet200Response> get serializer => _$DestinationsGet200ResponseSerializer();
}

class _$DestinationsGet200ResponseSerializer implements PrimitiveSerializer<DestinationsGet200Response> {
  @override
  final Iterable<Type> types = const [DestinationsGet200Response, _$DestinationsGet200Response];

  @override
  final String wireName = r'DestinationsGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DestinationsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'destination';
    yield serializers.serialize(
      object.destination,
      specifiedType: const FullType(Destination),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DestinationsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DestinationsGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'destination':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Destination),
          ) as Destination;
          result.destination = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DestinationsGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DestinationsGet200ResponseBuilder();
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


