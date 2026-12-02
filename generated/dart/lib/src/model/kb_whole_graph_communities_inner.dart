//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_whole_graph_communities_inner.g.dart';

/// KbWholeGraphCommunitiesInner
///
/// Properties:
/// * [id] 
/// * [label] 
/// * [members] 
/// * [size] 
@BuiltValue()
abstract class KbWholeGraphCommunitiesInner implements Built<KbWholeGraphCommunitiesInner, KbWholeGraphCommunitiesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'members')
  BuiltList<String>? get members;

  @BuiltValueField(wireName: r'size')
  int? get size;

  KbWholeGraphCommunitiesInner._();

  factory KbWholeGraphCommunitiesInner([void updates(KbWholeGraphCommunitiesInnerBuilder b)]) = _$KbWholeGraphCommunitiesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbWholeGraphCommunitiesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbWholeGraphCommunitiesInner> get serializer => _$KbWholeGraphCommunitiesInnerSerializer();
}

class _$KbWholeGraphCommunitiesInnerSerializer implements PrimitiveSerializer<KbWholeGraphCommunitiesInner> {
  @override
  final Iterable<Type> types = const [KbWholeGraphCommunitiesInner, _$KbWholeGraphCommunitiesInner];

  @override
  final String wireName = r'KbWholeGraphCommunitiesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbWholeGraphCommunitiesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
    if (object.members != null) {
      yield r'members';
      yield serializers.serialize(
        object.members,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.size != null) {
      yield r'size';
      yield serializers.serialize(
        object.size,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbWholeGraphCommunitiesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbWholeGraphCommunitiesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'members':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.members.replace(valueDes);
          break;
        case r'size':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.size = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbWholeGraphCommunitiesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbWholeGraphCommunitiesInnerBuilder();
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


