//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_known_value.g.dart';

/// KbKnownValue
///
/// Properties:
/// * [value] - As the documents state it.
/// * [appliesTo] 
/// * [url] - The address of the document that states it — outlives the index, as a passage id does not.
/// * [doc] 
/// * [page] 
@BuiltValue()
abstract class KbKnownValue implements Built<KbKnownValue, KbKnownValueBuilder> {
  /// As the documents state it.
  @BuiltValueField(wireName: r'value')
  JsonObject? get value;

  @BuiltValueField(wireName: r'appliesTo')
  String? get appliesTo;

  /// The address of the document that states it — outlives the index, as a passage id does not.
  @BuiltValueField(wireName: r'url')
  String? get url;

  @BuiltValueField(wireName: r'doc')
  String? get doc;

  @BuiltValueField(wireName: r'page')
  int? get page;

  KbKnownValue._();

  factory KbKnownValue([void updates(KbKnownValueBuilder b)]) = _$KbKnownValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbKnownValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbKnownValue> get serializer => _$KbKnownValueSerializer();
}

class _$KbKnownValueSerializer implements PrimitiveSerializer<KbKnownValue> {
  @override
  final Iterable<Type> types = const [KbKnownValue, _$KbKnownValue];

  @override
  final String wireName = r'KbKnownValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbKnownValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'value';
    yield object.value == null ? null : serializers.serialize(
      object.value,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.appliesTo != null) {
      yield r'appliesTo';
      yield serializers.serialize(
        object.appliesTo,
        specifiedType: const FullType(String),
      );
    }
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType(String),
      );
    }
    if (object.doc != null) {
      yield r'doc';
      yield serializers.serialize(
        object.doc,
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
  }

  @override
  Object serialize(
    Serializers serializers,
    KbKnownValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbKnownValueBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.value = valueDes;
          break;
        case r'appliesTo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.appliesTo = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        case r'doc':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.doc = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.page = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbKnownValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbKnownValueBuilder();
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


