//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_prefer_group.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_policy.g.dart';

/// What a base is read from. `tags`/`docs`: only these. `notTags`/`notDocs`: never these, whatever else allows them. A request's own filters narrow it further; `filters.policy: off` looks past it.
///
/// Properties:
/// * [tags] 
/// * [notTags] 
/// * [docs] 
/// * [notDocs] 
/// * [prefer] - The order of authority, the first step the most authoritative.
@BuiltValue()
abstract class KbPolicy implements Built<KbPolicy, KbPolicyBuilder> {
  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  @BuiltValueField(wireName: r'notTags')
  BuiltList<String>? get notTags;

  @BuiltValueField(wireName: r'docs')
  BuiltList<String>? get docs;

  @BuiltValueField(wireName: r'notDocs')
  BuiltList<String>? get notDocs;

  /// The order of authority, the first step the most authoritative.
  @BuiltValueField(wireName: r'prefer')
  BuiltList<KbPreferGroup>? get prefer;

  KbPolicy._();

  factory KbPolicy([void updates(KbPolicyBuilder b)]) = _$KbPolicy;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbPolicyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbPolicy> get serializer => _$KbPolicySerializer();
}

class _$KbPolicySerializer implements PrimitiveSerializer<KbPolicy> {
  @override
  final Iterable<Type> types = const [KbPolicy, _$KbPolicy];

  @override
  final String wireName = r'KbPolicy';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbPolicy object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.notTags != null) {
      yield r'notTags';
      yield serializers.serialize(
        object.notTags,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.notDocs != null) {
      yield r'notDocs';
      yield serializers.serialize(
        object.notDocs,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.prefer != null) {
      yield r'prefer';
      yield serializers.serialize(
        object.prefer,
        specifiedType: const FullType(BuiltList, [FullType(KbPreferGroup)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbPolicy object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbPolicyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.tags.replace(valueDes);
          break;
        case r'notTags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.notTags.replace(valueDes);
          break;
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.docs.replace(valueDes);
          break;
        case r'notDocs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.notDocs.replace(valueDes);
          break;
        case r'prefer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbPreferGroup)]),
          ) as BuiltList<KbPreferGroup>?;
          if (valueDes == null) continue;
          result.prefer.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbPolicy deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbPolicyBuilder();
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


