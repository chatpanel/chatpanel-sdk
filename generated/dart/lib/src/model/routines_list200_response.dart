//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/routine.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'routines_list200_response.g.dart';

/// RoutinesList200Response
///
/// Properties:
/// * [ok] 
/// * [routines] 
@BuiltValue()
abstract class RoutinesList200Response implements Built<RoutinesList200Response, RoutinesList200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'routines')
  BuiltList<Routine> get routines;

  RoutinesList200Response._();

  factory RoutinesList200Response([void updates(RoutinesList200ResponseBuilder b)]) = _$RoutinesList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RoutinesList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RoutinesList200Response> get serializer => _$RoutinesList200ResponseSerializer();
}

class _$RoutinesList200ResponseSerializer implements PrimitiveSerializer<RoutinesList200Response> {
  @override
  final Iterable<Type> types = const [RoutinesList200Response, _$RoutinesList200Response];

  @override
  final String wireName = r'RoutinesList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RoutinesList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'routines';
    yield serializers.serialize(
      object.routines,
      specifiedType: const FullType(BuiltList, [FullType(Routine)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RoutinesList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RoutinesList200ResponseBuilder result,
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
        case r'routines':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Routine)]),
          ) as BuiltList<Routine>;
          result.routines.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RoutinesList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RoutinesList200ResponseBuilder();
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


