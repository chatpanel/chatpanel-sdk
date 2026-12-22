//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_research_response_family_groups_inner_also_inner.g.dart';

/// KbResearchResponseFamilyGroupsInnerAlsoInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [page] 
/// * [section] 
/// * [cite] 
@BuiltValue()
abstract class KbResearchResponseFamilyGroupsInnerAlsoInner implements Built<KbResearchResponseFamilyGroupsInnerAlsoInner, KbResearchResponseFamilyGroupsInnerAlsoInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'page')
  int? get page;

  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'cite')
  String? get cite;

  KbResearchResponseFamilyGroupsInnerAlsoInner._();

  factory KbResearchResponseFamilyGroupsInnerAlsoInner([void updates(KbResearchResponseFamilyGroupsInnerAlsoInnerBuilder b)]) = _$KbResearchResponseFamilyGroupsInnerAlsoInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbResearchResponseFamilyGroupsInnerAlsoInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbResearchResponseFamilyGroupsInnerAlsoInner> get serializer => _$KbResearchResponseFamilyGroupsInnerAlsoInnerSerializer();
}

class _$KbResearchResponseFamilyGroupsInnerAlsoInnerSerializer implements PrimitiveSerializer<KbResearchResponseFamilyGroupsInnerAlsoInner> {
  @override
  final Iterable<Type> types = const [KbResearchResponseFamilyGroupsInnerAlsoInner, _$KbResearchResponseFamilyGroupsInnerAlsoInner];

  @override
  final String wireName = r'KbResearchResponseFamilyGroupsInnerAlsoInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbResearchResponseFamilyGroupsInnerAlsoInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
    if (object.section != null) {
      yield r'section';
      yield serializers.serialize(
        object.section,
        specifiedType: const FullType(String),
      );
    }
    if (object.cite != null) {
      yield r'cite';
      yield serializers.serialize(
        object.cite,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbResearchResponseFamilyGroupsInnerAlsoInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbResearchResponseFamilyGroupsInnerAlsoInnerBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.page = valueDes;
          break;
        case r'section':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.section = valueDes;
          break;
        case r'cite':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cite = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbResearchResponseFamilyGroupsInnerAlsoInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbResearchResponseFamilyGroupsInnerAlsoInnerBuilder();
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


