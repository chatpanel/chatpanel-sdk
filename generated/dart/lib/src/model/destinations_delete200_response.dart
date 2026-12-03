//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'destinations_delete200_response.g.dart';

/// DestinationsDelete200Response
///
/// Properties:
/// * [deleted] 
@BuiltValue()
abstract class DestinationsDelete200Response implements Built<DestinationsDelete200Response, DestinationsDelete200ResponseBuilder> {
  @BuiltValueField(wireName: r'deleted')
  String get deleted;

  DestinationsDelete200Response._();

  factory DestinationsDelete200Response([void updates(DestinationsDelete200ResponseBuilder b)]) = _$DestinationsDelete200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DestinationsDelete200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DestinationsDelete200Response> get serializer => _$DestinationsDelete200ResponseSerializer();
}

class _$DestinationsDelete200ResponseSerializer implements PrimitiveSerializer<DestinationsDelete200Response> {
  @override
  final Iterable<Type> types = const [DestinationsDelete200Response, _$DestinationsDelete200Response];

  @override
  final String wireName = r'DestinationsDelete200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DestinationsDelete200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'deleted';
    yield serializers.serialize(
      object.deleted,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DestinationsDelete200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DestinationsDelete200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'deleted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.deleted = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DestinationsDelete200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DestinationsDelete200ResponseBuilder();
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


