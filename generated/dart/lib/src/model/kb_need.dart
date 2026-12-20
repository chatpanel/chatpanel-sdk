//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_need.g.dart';

/// What an answer rests on and the base does not hold. Fetch it, add it to the base, and ask for `fields` again.
///
/// Properties:
/// * [ref] - As a person would say it: `Ordinance 127376`.
/// * [kind] 
/// * [number] 
/// * [key] 
/// * [document] - A document of its own, not a section.
/// * [from] - The passage that sends there.
/// * [why] - Its words.
/// * [fields] - In `report.needs`: the fields that rest on it.
@BuiltValue()
abstract class KbNeed implements Built<KbNeed, KbNeedBuilder> {
  /// As a person would say it: `Ordinance 127376`.
  @BuiltValueField(wireName: r'ref')
  String get ref;

  @BuiltValueField(wireName: r'kind')
  String get kind;

  @BuiltValueField(wireName: r'number')
  String get number;

  @BuiltValueField(wireName: r'key')
  String get key;

  /// A document of its own, not a section.
  @BuiltValueField(wireName: r'document')
  bool? get document;

  /// The passage that sends there.
  @BuiltValueField(wireName: r'from')
  String get from;

  /// Its words.
  @BuiltValueField(wireName: r'why')
  String get why;

  /// In `report.needs`: the fields that rest on it.
  @BuiltValueField(wireName: r'fields')
  BuiltList<String>? get fields;

  KbNeed._();

  factory KbNeed([void updates(KbNeedBuilder b)]) = _$KbNeed;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbNeedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbNeed> get serializer => _$KbNeedSerializer();
}

class _$KbNeedSerializer implements PrimitiveSerializer<KbNeed> {
  @override
  final Iterable<Type> types = const [KbNeed, _$KbNeed];

  @override
  final String wireName = r'KbNeed';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbNeed object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ref';
    yield serializers.serialize(
      object.ref,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(String),
    );
    yield r'number';
    yield serializers.serialize(
      object.number,
      specifiedType: const FullType(String),
    );
    yield r'key';
    yield serializers.serialize(
      object.key,
      specifiedType: const FullType(String),
    );
    if (object.document != null) {
      yield r'document';
      yield serializers.serialize(
        object.document,
        specifiedType: const FullType(bool),
      );
    }
    yield r'from';
    yield serializers.serialize(
      object.from,
      specifiedType: const FullType(String),
    );
    yield r'why';
    yield serializers.serialize(
      object.why,
      specifiedType: const FullType(String),
    );
    if (object.fields != null) {
      yield r'fields';
      yield serializers.serialize(
        object.fields,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbNeed object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbNeedBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ref':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.ref = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.kind = valueDes;
          break;
        case r'number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.number = valueDes;
          break;
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.key = valueDes;
          break;
        case r'document':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.document = valueDes;
          break;
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.from = valueDes;
          break;
        case r'why':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.why = valueDes;
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.fields.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbNeed deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbNeedBuilder();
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


