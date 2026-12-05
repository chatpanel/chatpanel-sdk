//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/contexts_resources_request_add_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_resources_request.g.dart';

/// ContextsResourcesRequest
///
/// Properties:
/// * [add] 
/// * [remove] 
@BuiltValue()
abstract class ContextsResourcesRequest implements Built<ContextsResourcesRequest, ContextsResourcesRequestBuilder> {
  @BuiltValueField(wireName: r'add')
  BuiltList<ContextsResourcesRequestAddInner>? get add;

  @BuiltValueField(wireName: r'remove')
  BuiltList<ContextsResourcesRequestAddInner>? get remove;

  ContextsResourcesRequest._();

  factory ContextsResourcesRequest([void updates(ContextsResourcesRequestBuilder b)]) = _$ContextsResourcesRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsResourcesRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsResourcesRequest> get serializer => _$ContextsResourcesRequestSerializer();
}

class _$ContextsResourcesRequestSerializer implements PrimitiveSerializer<ContextsResourcesRequest> {
  @override
  final Iterable<Type> types = const [ContextsResourcesRequest, _$ContextsResourcesRequest];

  @override
  final String wireName = r'ContextsResourcesRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsResourcesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.add != null) {
      yield r'add';
      yield serializers.serialize(
        object.add,
        specifiedType: const FullType(BuiltList, [FullType(ContextsResourcesRequestAddInner)]),
      );
    }
    if (object.remove != null) {
      yield r'remove';
      yield serializers.serialize(
        object.remove,
        specifiedType: const FullType(BuiltList, [FullType(ContextsResourcesRequestAddInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsResourcesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsResourcesRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'add':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ContextsResourcesRequestAddInner)]),
          ) as BuiltList<ContextsResourcesRequestAddInner>?;
          if (valueDes == null) continue;
          result.add.replace(valueDes);
          break;
        case r'remove':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ContextsResourcesRequestAddInner)]),
          ) as BuiltList<ContextsResourcesRequestAddInner>?;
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
  ContextsResourcesRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsResourcesRequestBuilder();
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


