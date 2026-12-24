//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_catalog_choice.g.dart';

/// KbCatalogChoice
///
/// Properties:
/// * [value] 
/// * [meaning] 
@BuiltValue()
abstract class KbCatalogChoice implements Built<KbCatalogChoice, KbCatalogChoiceBuilder> {
  @BuiltValueField(wireName: r'value')
  String get value;

  @BuiltValueField(wireName: r'meaning')
  String? get meaning;

  KbCatalogChoice._();

  factory KbCatalogChoice([void updates(KbCatalogChoiceBuilder b)]) = _$KbCatalogChoice;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCatalogChoiceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCatalogChoice> get serializer => _$KbCatalogChoiceSerializer();
}

class _$KbCatalogChoiceSerializer implements PrimitiveSerializer<KbCatalogChoice> {
  @override
  final Iterable<Type> types = const [KbCatalogChoice, _$KbCatalogChoice];

  @override
  final String wireName = r'KbCatalogChoice';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCatalogChoice object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(String),
    );
    if (object.meaning != null) {
      yield r'meaning';
      yield serializers.serialize(
        object.meaning,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCatalogChoice object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCatalogChoiceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.value = valueDes;
          break;
        case r'meaning':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.meaning = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCatalogChoice deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCatalogChoiceBuilder();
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


