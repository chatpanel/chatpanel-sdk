//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_sight.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_sight_response.g.dart';

/// KbSightResponse
///
/// Properties:
/// * [sight] 
/// * [by] - The model that would be asked now; '' when none can.
/// * [waiting] - Pages still to be shown to it.
@BuiltValue()
abstract class KbSightResponse implements Built<KbSightResponse, KbSightResponseBuilder> {
  @BuiltValueField(wireName: r'sight')
  KbSight get sight;

  /// The model that would be asked now; '' when none can.
  @BuiltValueField(wireName: r'by')
  String get by;

  /// Pages still to be shown to it.
  @BuiltValueField(wireName: r'waiting')
  int get waiting;

  KbSightResponse._();

  factory KbSightResponse([void updates(KbSightResponseBuilder b)]) = _$KbSightResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbSightResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbSightResponse> get serializer => _$KbSightResponseSerializer();
}

class _$KbSightResponseSerializer implements PrimitiveSerializer<KbSightResponse> {
  @override
  final Iterable<Type> types = const [KbSightResponse, _$KbSightResponse];

  @override
  final String wireName = r'KbSightResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbSightResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sight';
    yield serializers.serialize(
      object.sight,
      specifiedType: const FullType(KbSight),
    );
    yield r'by';
    yield serializers.serialize(
      object.by,
      specifiedType: const FullType(String),
    );
    yield r'waiting';
    yield serializers.serialize(
      object.waiting,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbSightResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbSightResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sight':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbSight),
          ) as KbSight;
          result.sight.replace(valueDes);
          break;
        case r'by':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.by = valueDes;
          break;
        case r'waiting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.waiting = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbSightResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbSightResponseBuilder();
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


