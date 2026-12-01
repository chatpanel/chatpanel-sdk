//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/context.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_list200_response.g.dart';

/// ContextsList200Response
///
/// Properties:
/// * [ok] 
/// * [contexts] 
@BuiltValue()
abstract class ContextsList200Response implements Built<ContextsList200Response, ContextsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'contexts')
  BuiltList<Context> get contexts;

  ContextsList200Response._();

  factory ContextsList200Response([void updates(ContextsList200ResponseBuilder b)]) = _$ContextsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsList200Response> get serializer => _$ContextsList200ResponseSerializer();
}

class _$ContextsList200ResponseSerializer implements PrimitiveSerializer<ContextsList200Response> {
  @override
  final Iterable<Type> types = const [ContextsList200Response, _$ContextsList200Response];

  @override
  final String wireName = r'ContextsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'contexts';
    yield serializers.serialize(
      object.contexts,
      specifiedType: const FullType(BuiltList, [FullType(Context)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsList200ResponseBuilder result,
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
        case r'contexts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Context)]),
          ) as BuiltList<Context>;
          result.contexts.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsList200ResponseBuilder();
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


