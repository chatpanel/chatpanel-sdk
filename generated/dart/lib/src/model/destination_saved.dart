//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/destination.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'destination_saved.g.dart';

/// DestinationSaved
///
/// Properties:
/// * [destination] 
/// * [keyDropped] - The saved key was not kept because the address changed — ask for it again.
@BuiltValue()
abstract class DestinationSaved implements Built<DestinationSaved, DestinationSavedBuilder> {
  @BuiltValueField(wireName: r'destination')
  Destination get destination;

  /// The saved key was not kept because the address changed — ask for it again.
  @BuiltValueField(wireName: r'keyDropped')
  bool get keyDropped;

  DestinationSaved._();

  factory DestinationSaved([void updates(DestinationSavedBuilder b)]) = _$DestinationSaved;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DestinationSavedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DestinationSaved> get serializer => _$DestinationSavedSerializer();
}

class _$DestinationSavedSerializer implements PrimitiveSerializer<DestinationSaved> {
  @override
  final Iterable<Type> types = const [DestinationSaved, _$DestinationSaved];

  @override
  final String wireName = r'DestinationSaved';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DestinationSaved object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'destination';
    yield serializers.serialize(
      object.destination,
      specifiedType: const FullType(Destination),
    );
    yield r'keyDropped';
    yield serializers.serialize(
      object.keyDropped,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DestinationSaved object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DestinationSavedBuilder result,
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
        case r'keyDropped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.keyDropped = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DestinationSaved deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DestinationSavedBuilder();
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


