//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/cloud_profile_list_profiles_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cloud_profile_list.g.dart';

/// CloudProfileList
///
/// Properties:
/// * [profiles] 
@BuiltValue()
abstract class CloudProfileList implements Built<CloudProfileList, CloudProfileListBuilder> {
  @BuiltValueField(wireName: r'profiles')
  BuiltList<CloudProfileListProfilesInner> get profiles;

  CloudProfileList._();

  factory CloudProfileList([void updates(CloudProfileListBuilder b)]) = _$CloudProfileList;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CloudProfileListBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CloudProfileList> get serializer => _$CloudProfileListSerializer();
}

class _$CloudProfileListSerializer implements PrimitiveSerializer<CloudProfileList> {
  @override
  final Iterable<Type> types = const [CloudProfileList, _$CloudProfileList];

  @override
  final String wireName = r'CloudProfileList';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CloudProfileList object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'profiles';
    yield serializers.serialize(
      object.profiles,
      specifiedType: const FullType(BuiltList, [FullType(CloudProfileListProfilesInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CloudProfileList object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CloudProfileListBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'profiles':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CloudProfileListProfilesInner)]),
          ) as BuiltList<CloudProfileListProfilesInner>;
          result.profiles.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CloudProfileList deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CloudProfileListBuilder();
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


