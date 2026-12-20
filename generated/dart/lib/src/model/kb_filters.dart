//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_filters.g.dart';

/// Structure filters (gateway 0.147.0): only passages on pages [from, to], with a printed page label, in a section whose path contains a string, of one form, in documents of these types.
///
/// Properties:
/// * [pages] 
/// * [label] 
/// * [section] 
/// * [form] 
/// * [types] 
/// * [docs] 
/// * [notDocs] - Never these (gateway 0.207.0+).
/// * [tags] - Only documents with one of these tags (gateway 0.207.0+).
/// * [notTags] - Never documents with one of these tags (gateway 0.207.0+).
/// * [policy] - `off`: look past the base's saved policy (gateway 0.207.0+).
/// * [asOf] - Read each document's version that held on this day (gateway 0.203.0+); without it, the one that holds now.
/// * [versions] - `all`: every version, the past ones marked `past` (gateway 0.203.0+).
@BuiltValue()
abstract class KbFilters implements Built<KbFilters, KbFiltersBuilder> {
  @BuiltValueField(wireName: r'pages')
  BuiltList<int>? get pages;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'section')
  String? get section;

  @BuiltValueField(wireName: r'form')
  KbFiltersFormEnum? get form;
  // enum formEnum {  prose,  list,  table,  };

  @BuiltValueField(wireName: r'types')
  BuiltList<String>? get types;

  @BuiltValueField(wireName: r'docs')
  BuiltList<String>? get docs;

  /// Never these (gateway 0.207.0+).
  @BuiltValueField(wireName: r'notDocs')
  BuiltList<String>? get notDocs;

  /// Only documents with one of these tags (gateway 0.207.0+).
  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  /// Never documents with one of these tags (gateway 0.207.0+).
  @BuiltValueField(wireName: r'notTags')
  BuiltList<String>? get notTags;

  /// `off`: look past the base's saved policy (gateway 0.207.0+).
  @BuiltValueField(wireName: r'policy')
  KbFiltersPolicyEnum? get policy;
  // enum policyEnum {  on,  off,  };

  /// Read each document's version that held on this day (gateway 0.203.0+); without it, the one that holds now.
  @BuiltValueField(wireName: r'asOf')
  Date? get asOf;

  /// `all`: every version, the past ones marked `past` (gateway 0.203.0+).
  @BuiltValueField(wireName: r'versions')
  KbFiltersVersionsEnum? get versions;
  // enum versionsEnum {  current,  all,  };

  KbFilters._();

  factory KbFilters([void updates(KbFiltersBuilder b)]) = _$KbFilters;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbFiltersBuilder b) => b
      ..policy = KbFiltersPolicyEnum.valueOf('on')
      ..versions = KbFiltersVersionsEnum.valueOf('current');

  @BuiltValueSerializer(custom: true)
  static Serializer<KbFilters> get serializer => _$KbFiltersSerializer();
}

class _$KbFiltersSerializer implements PrimitiveSerializer<KbFilters> {
  @override
  final Iterable<Type> types = const [KbFilters, _$KbFilters];

  @override
  final String wireName = r'KbFilters';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbFilters object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.pages != null) {
      yield r'pages';
      yield serializers.serialize(
        object.pages,
        specifiedType: const FullType(BuiltList, [FullType(int)]),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType(String),
      );
    }
    if (object.section != null) {
      yield r'section';
      yield serializers.serialize(
        object.section,
        specifiedType: const FullType(String),
      );
    }
    if (object.form != null) {
      yield r'form';
      yield serializers.serialize(
        object.form,
        specifiedType: const FullType(KbFiltersFormEnum),
      );
    }
    if (object.types != null) {
      yield r'types';
      yield serializers.serialize(
        object.types,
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
    if (object.policy != null) {
      yield r'policy';
      yield serializers.serialize(
        object.policy,
        specifiedType: const FullType(KbFiltersPolicyEnum),
      );
    }
    if (object.asOf != null) {
      yield r'asOf';
      yield serializers.serialize(
        object.asOf,
        specifiedType: const FullType(Date),
      );
    }
    if (object.versions != null) {
      yield r'versions';
      yield serializers.serialize(
        object.versions,
        specifiedType: const FullType(KbFiltersVersionsEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbFilters object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbFiltersBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(int)]),
          ) as BuiltList<int>?;
          if (valueDes == null) continue;
          result.pages.replace(valueDes);
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'section':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.section = valueDes;
          break;
        case r'form':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbFiltersFormEnum),
          ) as KbFiltersFormEnum?;
          if (valueDes == null) continue;
          result.form = valueDes;
          break;
        case r'types':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.types.replace(valueDes);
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
        case r'policy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbFiltersPolicyEnum),
          ) as KbFiltersPolicyEnum?;
          if (valueDes == null) continue;
          result.policy = valueDes;
          break;
        case r'asOf':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.asOf = valueDes;
          break;
        case r'versions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbFiltersVersionsEnum),
          ) as KbFiltersVersionsEnum?;
          if (valueDes == null) continue;
          result.versions = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbFilters deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbFiltersBuilder();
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


class KbFiltersFormEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'prose')
  static const KbFiltersFormEnum prose = _$kbFiltersFormEnum_prose;
  @BuiltValueEnumConst(wireName: r'list')
  static const KbFiltersFormEnum list = _$kbFiltersFormEnum_list;
  @BuiltValueEnumConst(wireName: r'table')
  static const KbFiltersFormEnum table = _$kbFiltersFormEnum_table;

  static Serializer<KbFiltersFormEnum> get serializer => _$kbFiltersFormEnumSerializer;

  const KbFiltersFormEnum._(String name): super(name);

  static BuiltSet<KbFiltersFormEnum> get values => _$kbFiltersFormEnumValues;
  static KbFiltersFormEnum valueOf(String name) => _$kbFiltersFormEnumValueOf(name);
}

/// `off`: look past the base's saved policy (gateway 0.207.0+).
class KbFiltersPolicyEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'on')
  static const KbFiltersPolicyEnum on_ = _$kbFiltersPolicyEnum_on_;
  @BuiltValueEnumConst(wireName: r'off')
  static const KbFiltersPolicyEnum off = _$kbFiltersPolicyEnum_off;

  static Serializer<KbFiltersPolicyEnum> get serializer => _$kbFiltersPolicyEnumSerializer;

  const KbFiltersPolicyEnum._(String name): super(name);

  static BuiltSet<KbFiltersPolicyEnum> get values => _$kbFiltersPolicyEnumValues;
  static KbFiltersPolicyEnum valueOf(String name) => _$kbFiltersPolicyEnumValueOf(name);
}

/// `all`: every version, the past ones marked `past` (gateway 0.203.0+).
class KbFiltersVersionsEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'current')
  static const KbFiltersVersionsEnum current = _$kbFiltersVersionsEnum_current;
  @BuiltValueEnumConst(wireName: r'all')
  static const KbFiltersVersionsEnum all = _$kbFiltersVersionsEnum_all;

  static Serializer<KbFiltersVersionsEnum> get serializer => _$kbFiltersVersionsEnumSerializer;

  const KbFiltersVersionsEnum._(String name): super(name);

  static BuiltSet<KbFiltersVersionsEnum> get values => _$kbFiltersVersionsEnumValues;
  static KbFiltersVersionsEnum valueOf(String name) => _$kbFiltersVersionsEnumValueOf(name);
}

