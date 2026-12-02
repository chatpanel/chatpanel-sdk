//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/context_provider_list_providers_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_provider_list.g.dart';

/// ContextProviderList
///
/// Properties:
/// * [providers] 
@BuiltValue()
abstract class ContextProviderList implements Built<ContextProviderList, ContextProviderListBuilder> {
  @BuiltValueField(wireName: r'providers')
  BuiltList<ContextProviderListProvidersInner> get providers;

  ContextProviderList._();

  factory ContextProviderList([void updates(ContextProviderListBuilder b)]) = _$ContextProviderList;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextProviderListBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextProviderList> get serializer => _$ContextProviderListSerializer();
}

class _$ContextProviderListSerializer implements PrimitiveSerializer<ContextProviderList> {
  @override
  final Iterable<Type> types = const [ContextProviderList, _$ContextProviderList];

  @override
  final String wireName = r'ContextProviderList';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextProviderList object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'providers';
    yield serializers.serialize(
      object.providers,
      specifiedType: const FullType(BuiltList, [FullType(ContextProviderListProvidersInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextProviderList object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextProviderListBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'providers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ContextProviderListProvidersInner)]),
          ) as BuiltList<ContextProviderListProvidersInner>;
          result.providers.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextProviderList deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextProviderListBuilder();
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


