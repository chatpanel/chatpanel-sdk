//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_pictures_response.g.dart';

/// KbPicturesResponse
///
/// Properties:
/// * [described] 
/// * [calls] 
/// * [left] - Pictures not looked at yet.
@BuiltValue()
abstract class KbPicturesResponse implements Built<KbPicturesResponse, KbPicturesResponseBuilder> {
  @BuiltValueField(wireName: r'described')
  int? get described;

  @BuiltValueField(wireName: r'calls')
  int? get calls;

  /// Pictures not looked at yet.
  @BuiltValueField(wireName: r'left')
  int get left;

  KbPicturesResponse._();

  factory KbPicturesResponse([void updates(KbPicturesResponseBuilder b)]) = _$KbPicturesResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPicturesResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPicturesResponse> get serializer => _$KbPicturesResponseSerializer();
}

class _$KbPicturesResponseSerializer implements PrimitiveSerializer<KbPicturesResponse> {
  @override
  final Iterable<Type> types = const [KbPicturesResponse, _$KbPicturesResponse];

  @override
  final String wireName = r'KbPicturesResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPicturesResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.described != null) {
      yield r'described';
      yield serializers.serialize(
        object.described,
        specifiedType: const FullType(int),
      );
    }
    if (object.calls != null) {
      yield r'calls';
      yield serializers.serialize(
        object.calls,
        specifiedType: const FullType(int),
      );
    }
    yield r'left';
    yield serializers.serialize(
      object.left,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPicturesResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbPicturesResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'described':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.described = valueDes;
          break;
        case r'calls':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.calls = valueDes;
          break;
        case r'left':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.left = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbPicturesResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPicturesResponseBuilder();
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


