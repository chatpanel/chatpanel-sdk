//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_research_response_family_groups_inner_also_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_research_response_family_groups_inner.g.dart';

/// KbResearchResponseFamilyGroupsInner
///
/// Properties:
/// * [id] - The table's passage id.
/// * [name] - What names its schedule: its lead-in lines (and, for columns, its own first heading).
/// * [page] 
/// * [section] 
/// * [cite] 
/// * [head] - The table's header row.
/// * [rows] - Its rows, cells joined by ` | `, in the document's words.
/// * [also] - The other schedules whose rows are the same.
@BuiltValue()
abstract class KbResearchResponseFamilyGroupsInner implements Built<KbResearchResponseFamilyGroupsInner, KbResearchResponseFamilyGroupsInnerBuilder> {
  /// The table's passage id.
  @BuiltValueField(wireName: r'id')
  String get id;

  /// What names its schedule: its lead-in lines (and, for columns, its own first heading).
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'page')
  int get page;

  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'cite')
  String get cite;

  /// The table's header row.
  @BuiltValueField(wireName: r'head')
  String? get head;

  /// Its rows, cells joined by ` | `, in the document's words.
  @BuiltValueField(wireName: r'rows')
  BuiltList<String> get rows;

  /// The other schedules whose rows are the same.
  @BuiltValueField(wireName: r'also')
  BuiltList<KbResearchResponseFamilyGroupsInnerAlsoInner> get also;

  KbResearchResponseFamilyGroupsInner._();

  factory KbResearchResponseFamilyGroupsInner([void updates(KbResearchResponseFamilyGroupsInnerBuilder b)]) = _$KbResearchResponseFamilyGroupsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbResearchResponseFamilyGroupsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbResearchResponseFamilyGroupsInner> get serializer => _$KbResearchResponseFamilyGroupsInnerSerializer();
}

class _$KbResearchResponseFamilyGroupsInnerSerializer implements PrimitiveSerializer<KbResearchResponseFamilyGroupsInner> {
  @override
  final Iterable<Type> types = const [KbResearchResponseFamilyGroupsInner, _$KbResearchResponseFamilyGroupsInner];

  @override
  final String wireName = r'KbResearchResponseFamilyGroupsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbResearchResponseFamilyGroupsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    if (object.section != null) {
      yield r'section';
      yield serializers.serialize(
        object.section,
        specifiedType: const FullType(String),
      );
    }
    yield r'cite';
    yield serializers.serialize(
      object.cite,
      specifiedType: const FullType(String),
    );
    if (object.head != null) {
      yield r'head';
      yield serializers.serialize(
        object.head,
        specifiedType: const FullType(String),
      );
    }
    yield r'rows';
    yield serializers.serialize(
      object.rows,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'also';
    yield serializers.serialize(
      object.also,
      specifiedType: const FullType(BuiltList, [FullType(KbResearchResponseFamilyGroupsInnerAlsoInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbResearchResponseFamilyGroupsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbResearchResponseFamilyGroupsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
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
            specifiedType: const FullType(String),
          ) as String;
          result.cite = valueDes;
          break;
        case r'head':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.head = valueDes;
          break;
        case r'rows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.rows.replace(valueDes);
          break;
        case r'also':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbResearchResponseFamilyGroupsInnerAlsoInner)]),
          ) as BuiltList<KbResearchResponseFamilyGroupsInnerAlsoInner>;
          result.also.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbResearchResponseFamilyGroupsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbResearchResponseFamilyGroupsInnerBuilder();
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


