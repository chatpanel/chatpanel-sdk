//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_items_request.g.dart';

/// ContextsItemsRequest
///
/// Properties:
/// * [add] 
/// * [remove] 
@BuiltValue()
abstract class ContextsItemsRequest implements Built<ContextsItemsRequest, ContextsItemsRequestBuilder> {
  @BuiltValueField(wireName: r'add')
  BuiltList<String>? get add;

  @BuiltValueField(wireName: r'remove')
  BuiltList<String>? get remove;

  ContextsItemsRequest._();

  factory ContextsItemsRequest([void updates(ContextsItemsRequestBuilder b)]) = _$ContextsItemsRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsItemsRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsItemsRequest> get serializer => _$ContextsItemsRequestSerializer();
}

class _$ContextsItemsRequestSerializer implements PrimitiveSerializer<ContextsItemsRequest> {
  @override
  final Iterable<Type> types = const [ContextsItemsRequest, _$ContextsItemsRequest];

  @override
  final String wireName = r'ContextsItemsRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsItemsRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.add != null) {
      yield r'add';
      yield serializers.serialize(
        object.add,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.remove != null) {
      yield r'remove';
      yield serializers.serialize(
        object.remove,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsItemsRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsItemsRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'add':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.add.replace(valueDes);
          break;
        case r'remove':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.remove.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextsItemsRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsItemsRequestBuilder();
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


