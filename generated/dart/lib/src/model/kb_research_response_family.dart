//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_research_response_family_groups_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_research_response_family.g.dart';

/// The table family read for the question, as data (events kb-research.js readFamily): when the answer is a row of one kind of table repeated per schedule — the same title line, or with none the same columns — every such table in the document, in page order, each schedule with its name (its lead-in lines), page and citation, and only the rows the question names (`rowsOnly`). Identical rows are one group whose `also` names every other schedule they serve. Complete even when the block had room for only some of it. Null when the question asked of no such family. 
///
/// Properties:
/// * [title] - The tables' title line; empty for a family of columns.
/// * [columns] - The column headings after the first, lower-cased, for a family with no title.
/// * [doc] 
/// * [k] - The view key for links into the document, when this gateway signs them.
/// * [tables] - How many tables of the family were read.
/// * [rowsOnly] - Only the rows the question names are given (false: every table whole).
/// * [groups] 
@BuiltValue()
abstract class KbResearchResponseFamily implements Built<KbResearchResponseFamily, KbResearchResponseFamilyBuilder> {
  /// The tables' title line; empty for a family of columns.
  @BuiltValueField(wireName: r'title')
  String get title;

  /// The column headings after the first, lower-cased, for a family with no title.
  @BuiltValueField(wireName: r'columns')
  String? get columns;

  @BuiltValueField(wireName: r'doc')
  String get doc;

  /// The view key for links into the document, when this gateway signs them.
  @BuiltValueField(wireName: r'k')
  String? get k;

  /// How many tables of the family were read.
  @BuiltValueField(wireName: r'tables')
  int get tables;

  /// Only the rows the question names are given (false: every table whole).
  @BuiltValueField(wireName: r'rowsOnly')
  bool get rowsOnly;

  @BuiltValueField(wireName: r'groups')
  BuiltList<KbResearchResponseFamilyGroupsInner> get groups;

  KbResearchResponseFamily._();

  factory KbResearchResponseFamily([void updates(KbResearchResponseFamilyBuilder b)]) = _$KbResearchResponseFamily;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbResearchResponseFamilyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbResearchResponseFamily> get serializer => _$KbResearchResponseFamilySerializer();
}

class _$KbResearchResponseFamilySerializer implements PrimitiveSerializer<KbResearchResponseFamily> {
  @override
  final Iterable<Type> types = const [KbResearchResponseFamily, _$KbResearchResponseFamily];

  @override
  final String wireName = r'KbResearchResponseFamily';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbResearchResponseFamily object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.columns != null) {
      yield r'columns';
      yield serializers.serialize(
        object.columns,
        specifiedType: const FullType(String),
      );
    }
    yield r'doc';
    yield serializers.serialize(
      object.doc,
      specifiedType: const FullType(String),
    );
    if (object.k != null) {
      yield r'k';
      yield serializers.serialize(
        object.k,
        specifiedType: const FullType(String),
      );
    }
    yield r'tables';
    yield serializers.serialize(
      object.tables,
      specifiedType: const FullType(int),
    );
    yield r'rowsOnly';
    yield serializers.serialize(
      object.rowsOnly,
      specifiedType: const FullType(bool),
    );
    yield r'groups';
    yield serializers.serialize(
      object.groups,
      specifiedType: const FullType(BuiltList, [FullType(KbResearchResponseFamilyGroupsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbResearchResponseFamily object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbResearchResponseFamilyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'columns':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.columns = valueDes;
          break;
        case r'doc':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.doc = valueDes;
          break;
        case r'k':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.k = valueDes;
          break;
        case r'tables':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.tables = valueDes;
          break;
        case r'rowsOnly':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.rowsOnly = valueDes;
          break;
        case r'groups':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbResearchResponseFamilyGroupsInner)]),
          ) as BuiltList<KbResearchResponseFamilyGroupsInner>;
          result.groups.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbResearchResponseFamily deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbResearchResponseFamilyBuilder();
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


