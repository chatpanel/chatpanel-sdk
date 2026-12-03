//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/destination.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'destination_list.g.dart';

/// DestinationList
///
/// Properties:
/// * [destinations] 
@BuiltValue()
abstract class DestinationList implements Built<DestinationList, DestinationListBuilder> {
  @BuiltValueField(wireName: r'destinations')
  BuiltList<Destination> get destinations;

  DestinationList._();

  factory DestinationList([void updates(DestinationListBuilder b)]) = _$DestinationList;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DestinationListBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DestinationList> get serializer => _$DestinationListSerializer();
}

class _$DestinationListSerializer implements PrimitiveSerializer<DestinationList> {
  @override
  final Iterable<Type> types = const [DestinationList, _$DestinationList];

  @override
  final String wireName = r'DestinationList';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DestinationList object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'destinations';
    yield serializers.serialize(
      object.destinations,
      specifiedType: const FullType(BuiltList, [FullType(Destination)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DestinationList object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DestinationListBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'destinations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Destination)]),
          ) as BuiltList<Destination>;
          result.destinations.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DestinationList deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DestinationListBuilder();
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


