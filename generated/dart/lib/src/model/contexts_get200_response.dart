//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/context.dart';
import 'package:chatpanel/src/model/contexts_get200_response_items_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_get200_response.g.dart';

/// ContextsGet200Response
///
/// Properties:
/// * [ok] 
/// * [context] 
/// * [items] 
@BuiltValue()
abstract class ContextsGet200Response implements Built<ContextsGet200Response, ContextsGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'context')
  Context get context;

  @BuiltValueField(wireName: r'items')
  BuiltList<ContextsGet200ResponseItemsInner> get items;

  ContextsGet200Response._();

  factory ContextsGet200Response([void updates(ContextsGet200ResponseBuilder b)]) = _$ContextsGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsGet200Response> get serializer => _$ContextsGet200ResponseSerializer();
}

class _$ContextsGet200ResponseSerializer implements PrimitiveSerializer<ContextsGet200Response> {
  @override
  final Iterable<Type> types = const [ContextsGet200Response, _$ContextsGet200Response];

  @override
  final String wireName = r'ContextsGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'context';
    yield serializers.serialize(
      object.context,
      specifiedType: const FullType(Context),
    );
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(ContextsGet200ResponseItemsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsGet200ResponseBuilder result,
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
        case r'context':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Context),
          ) as Context;
          result.context.replace(valueDes);
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ContextsGet200ResponseItemsInner)]),
          ) as BuiltList<ContextsGet200ResponseItemsInner>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextsGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsGet200ResponseBuilder();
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


