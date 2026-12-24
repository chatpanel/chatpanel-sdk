//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_research_response_set_out.g.dart';

/// Asked for ALL of something (\"how many zones are there\", \"list all permit types\"): the one place in the documents that establishes it (events kb-setout.js). `n` and `marks` are its list counted by code, given only when the rows are certain — a name and its short mark each, under a heading. To find every form the documents write of each mark, pass `marks` as `count` to the search. The list is what the documents set out: forms that exist only on a map or in a register outside them are not in it. 
///
/// Properties:
/// * [doc] 
/// * [k] - The view key for links into the document, when this gateway signs them.
/// * [page] 
/// * [section] 
/// * [cite] 
/// * [ids] - Its passages, in the document's order.
/// * [n] - How many rows its list has.
/// * [marks] - The short name each row gives.
@BuiltValue()
abstract class KbResearchResponseSetOut implements Built<KbResearchResponseSetOut, KbResearchResponseSetOutBuilder> {
  @BuiltValueField(wireName: r'doc')
  String get doc;

  /// The view key for links into the document, when this gateway signs them.
  @BuiltValueField(wireName: r'k')
  String? get k;

  @BuiltValueField(wireName: r'page')
  int get page;

  @BuiltValueField(wireName: r'section')
  String get section;

  @BuiltValueField(wireName: r'cite')
  String get cite;

  /// Its passages, in the document's order.
  @BuiltValueField(wireName: r'ids')
  BuiltList<String> get ids;

  /// How many rows its list has.
  @BuiltValueField(wireName: r'n')
  int? get n;

  /// The short name each row gives.
  @BuiltValueField(wireName: r'marks')
  BuiltList<String>? get marks;

  KbResearchResponseSetOut._();

  factory KbResearchResponseSetOut([void updates(KbResearchResponseSetOutBuilder b)]) = _$KbResearchResponseSetOut;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbResearchResponseSetOutBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbResearchResponseSetOut> get serializer => _$KbResearchResponseSetOutSerializer();
}

class _$KbResearchResponseSetOutSerializer implements PrimitiveSerializer<KbResearchResponseSetOut> {
  @override
  final Iterable<Type> types = const [KbResearchResponseSetOut, _$KbResearchResponseSetOut];

  @override
  final String wireName = r'KbResearchResponseSetOut';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbResearchResponseSetOut object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    yield r'section';
    yield serializers.serialize(
      object.section,
      specifiedType: const FullType(String),
    );
    yield r'cite';
    yield serializers.serialize(
      object.cite,
      specifiedType: const FullType(String),
    );
    yield r'ids';
    yield serializers.serialize(
      object.ids,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.n != null) {
      yield r'n';
      yield serializers.serialize(
        object.n,
        specifiedType: const FullType(int),
      );
    }
    if (object.marks != null) {
      yield r'marks';
      yield serializers.serialize(
        object.marks,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbResearchResponseSetOut object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbResearchResponseSetOutBuilder result,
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
        case r'k':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.k = valueDes;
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
            specifiedType: const FullType(String),
          ) as String;
          result.section = valueDes;
          break;
        case r'cite':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.cite = valueDes;
          break;
        case r'ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.ids.replace(valueDes);
          break;
        case r'n':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.n = valueDes;
          break;
        case r'marks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.marks.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbResearchResponseSetOut deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbResearchResponseSetOutBuilder();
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


