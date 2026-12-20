//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_statement.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes_documents_inner.g.dart';

/// KbChangesDocumentsInner
///
/// Properties:
/// * [doc] 
/// * [title] 
/// * [work] 
/// * [is_] 
/// * [before] - The version it is compared with.
/// * [holds] 
/// * [same] - Statements in both.
/// * [changed] 
/// * [added] 
/// * [removed] 
/// * [more] 
@BuiltValue()
abstract class KbChangesDocumentsInner implements Built<KbChangesDocumentsInner, KbChangesDocumentsInnerBuilder> {
  @BuiltValueField(wireName: r'doc')
  String get doc;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'work')
  String? get work;

  @BuiltValueField(wireName: r'is')
  KbChangesDocumentsInnerIs_Enum get is_;
  // enum is_Enum {  new,  version,  };

  /// The version it is compared with.
  @BuiltValueField(wireName: r'before')
  String? get before;

  @BuiltValueField(wireName: r'holds')
  bool get holds;

  /// Statements in both.
  @BuiltValueField(wireName: r'same')
  int get same;

  @BuiltValueField(wireName: r'changed')
  BuiltList<KbStatement> get changed;

  @BuiltValueField(wireName: r'added')
  BuiltList<KbStatement> get added;

  @BuiltValueField(wireName: r'removed')
  BuiltList<KbStatement> get removed;

  @BuiltValueField(wireName: r'more')
  BuiltMap<String, int>? get more;

  KbChangesDocumentsInner._();

  factory KbChangesDocumentsInner([void updates(KbChangesDocumentsInnerBuilder b)]) = _$KbChangesDocumentsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesDocumentsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesDocumentsInner> get serializer => _$KbChangesDocumentsInnerSerializer();
}

class _$KbChangesDocumentsInnerSerializer implements PrimitiveSerializer<KbChangesDocumentsInner> {
  @override
  final Iterable<Type> types = const [KbChangesDocumentsInner, _$KbChangesDocumentsInner];

  @override
  final String wireName = r'KbChangesDocumentsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesDocumentsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'doc';
    yield serializers.serialize(
      object.doc,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.work != null) {
      yield r'work';
      yield serializers.serialize(
        object.work,
        specifiedType: const FullType(String),
      );
    }
    yield r'is';
    yield serializers.serialize(
      object.is_,
      specifiedType: const FullType(KbChangesDocumentsInnerIs_Enum),
    );
    if (object.before != null) {
      yield r'before';
      yield serializers.serialize(
        object.before,
        specifiedType: const FullType(String),
      );
    }
    yield r'holds';
    yield serializers.serialize(
      object.holds,
      specifiedType: const FullType(bool),
    );
    yield r'same';
    yield serializers.serialize(
      object.same,
      specifiedType: const FullType(int),
    );
    yield r'changed';
    yield serializers.serialize(
      object.changed,
      specifiedType: const FullType(BuiltList, [FullType(KbStatement)]),
    );
    yield r'added';
    yield serializers.serialize(
      object.added,
      specifiedType: const FullType(BuiltList, [FullType(KbStatement)]),
    );
    yield r'removed';
    yield serializers.serialize(
      object.removed,
      specifiedType: const FullType(BuiltList, [FullType(KbStatement)]),
    );
    if (object.more != null) {
      yield r'more';
      yield serializers.serialize(
        object.more,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesDocumentsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesDocumentsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'doc':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.doc = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'work':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.work = valueDes;
          break;
        case r'is':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbChangesDocumentsInnerIs_Enum),
          ) as KbChangesDocumentsInnerIs_Enum;
          result.is_ = valueDes;
          break;
        case r'before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.before = valueDes;
          break;
        case r'holds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.holds = valueDes;
          break;
        case r'same':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.same = valueDes;
          break;
        case r'changed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbStatement)]),
          ) as BuiltList<KbStatement>;
          result.changed.replace(valueDes);
          break;
        case r'added':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbStatement)]),
          ) as BuiltList<KbStatement>;
          result.added.replace(valueDes);
          break;
        case r'removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbStatement)]),
          ) as BuiltList<KbStatement>;
          result.removed.replace(valueDes);
          break;
        case r'more':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>?;
          if (valueDes == null) continue;
          result.more.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChangesDocumentsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesDocumentsInnerBuilder();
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


class KbChangesDocumentsInnerIs_Enum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'new')
  static const KbChangesDocumentsInnerIs_Enum new_ = _$kbChangesDocumentsInnerIsEnum_new_;
  @BuiltValueEnumConst(wireName: r'version')
  static const KbChangesDocumentsInnerIs_Enum version = _$kbChangesDocumentsInnerIsEnum_version;

  static Serializer<KbChangesDocumentsInnerIs_Enum> get serializer => _$kbChangesDocumentsInnerIsEnumSerializer;

  const KbChangesDocumentsInnerIs_Enum._(String name): super(name);

  static BuiltSet<KbChangesDocumentsInnerIs_Enum> get values => _$kbChangesDocumentsInnerIsEnumValues;
  static KbChangesDocumentsInnerIs_Enum valueOf(String name) => _$kbChangesDocumentsInnerIsEnumValueOf(name);
}

