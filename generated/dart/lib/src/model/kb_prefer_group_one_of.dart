//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_prefer_group_one_of.g.dart';

/// KbPreferGroupOneOf
///
/// Properties:
/// * [tags] 
/// * [always] - An extraction reads this step even when an earlier one answered — for what amends it.
@BuiltValue()
abstract class KbPreferGroupOneOf implements Built<KbPreferGroupOneOf, KbPreferGroupOneOfBuilder> {
  @BuiltValueField(wireName: r'tags')
  BuiltList<String> get tags;

  /// An extraction reads this step even when an earlier one answered — for what amends it.
  @BuiltValueField(wireName: r'always')
  bool? get always;

  KbPreferGroupOneOf._();

  factory KbPreferGroupOneOf([void updates(KbPreferGroupOneOfBuilder b)]) = _$KbPreferGroupOneOf;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPreferGroupOneOfBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPreferGroupOneOf> get serializer => _$KbPreferGroupOneOfSerializer();
}

class _$KbPreferGroupOneOfSerializer implements PrimitiveSerializer<KbPreferGroupOneOf> {
  @override
  final Iterable<Type> types = const [KbPreferGroupOneOf, _$KbPreferGroupOneOf];

  @override
  final String wireName = r'KbPreferGroupOneOf';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPreferGroupOneOf object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'tags';
    yield serializers.serialize(
      object.tags,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.always != null) {
      yield r'always';
      yield serializers.serialize(
        object.always,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPreferGroupOneOf object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbPreferGroupOneOfBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.tags.replace(valueDes);
          break;
        case r'always':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.always = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbPreferGroupOneOf deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPreferGroupOneOfBuilder();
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


