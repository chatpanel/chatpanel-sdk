//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_document_tables.g.dart';

/// KbDocumentTables
///
/// Properties:
/// * [read] 
/// * [doubted] 
/// * [how] - How many were known by `ruled` lines, `markup` or `spacing`.
/// * [see] - The first doubted ones: `{ page, caption, why }`.
@BuiltValue()
abstract class KbDocumentTables implements Built<KbDocumentTables, KbDocumentTablesBuilder> {
  @BuiltValueField(wireName: r'read')
  int get read;

  @BuiltValueField(wireName: r'doubted')
  int get doubted;

  /// How many were known by `ruled` lines, `markup` or `spacing`.
  @BuiltValueField(wireName: r'how')
  BuiltMap<String, int> get how;

  /// The first doubted ones: `{ page, caption, why }`.
  @BuiltValueField(wireName: r'see')
  BuiltList<BuiltMap<String, JsonObject?>>? get see;

  KbDocumentTables._();

  factory KbDocumentTables([void updates(KbDocumentTablesBuilder b)]) = _$KbDocumentTables;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbDocumentTablesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbDocumentTables> get serializer => _$KbDocumentTablesSerializer();
}

class _$KbDocumentTablesSerializer implements PrimitiveSerializer<KbDocumentTables> {
  @override
  final Iterable<Type> types = const [KbDocumentTables, _$KbDocumentTables];

  @override
  final String wireName = r'KbDocumentTables';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbDocumentTables object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'read';
    yield serializers.serialize(
      object.read,
      specifiedType: const FullType(int),
    );
    yield r'doubted';
    yield serializers.serialize(
      object.doubted,
      specifiedType: const FullType(int),
    );
    yield r'how';
    yield serializers.serialize(
      object.how,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
    if (object.see != null) {
      yield r'see';
      yield serializers.serialize(
        object.see,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbDocumentTables object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbDocumentTablesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'read':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.read = valueDes;
          break;
        case r'doubted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.doubted = valueDes;
          break;
        case r'how':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.how.replace(valueDes);
          break;
        case r'see':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.see.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbDocumentTables deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbDocumentTablesBuilder();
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


