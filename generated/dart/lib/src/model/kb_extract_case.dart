//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_case.g.dart';

/// KbExtractCase
///
/// Properties:
/// * [id] 
/// * [names] - Other ways the documents write it, besides the id.
/// * [places] - The parts of the documents that set it out: a chapter's or a section's number (`23.45`), or the words of a heading. It is looked for there, with the other cases of the same place, and a figure for it printed elsewhere does not end the search.
@BuiltValue()
abstract class KbExtractCase implements Built<KbExtractCase, KbExtractCaseBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Other ways the documents write it, besides the id.
  @BuiltValueField(wireName: r'names')
  BuiltList<String>? get names;

  /// The parts of the documents that set it out: a chapter's or a section's number (`23.45`), or the words of a heading. It is looked for there, with the other cases of the same place, and a figure for it printed elsewhere does not end the search.
  @BuiltValueField(wireName: r'places')
  BuiltList<String>? get places;

  KbExtractCase._();

  factory KbExtractCase([void updates(KbExtractCaseBuilder b)]) = _$KbExtractCase;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractCaseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractCase> get serializer => _$KbExtractCaseSerializer();
}

class _$KbExtractCaseSerializer implements PrimitiveSerializer<KbExtractCase> {
  @override
  final Iterable<Type> types = const [KbExtractCase, _$KbExtractCase];

  @override
  final String wireName = r'KbExtractCase';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractCase object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.names != null) {
      yield r'names';
      yield serializers.serialize(
        object.names,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.places != null) {
      yield r'places';
      yield serializers.serialize(
        object.places,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractCase object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractCaseBuilder result,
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
        case r'names':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.names.replace(valueDes);
          break;
        case r'places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.places.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractCase deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractCaseBuilder();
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


