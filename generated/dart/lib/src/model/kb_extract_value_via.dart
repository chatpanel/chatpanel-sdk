//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_value_via.g.dart';

/// It was reached through another passage (`from`) that sends the reader to `ref`.
///
/// Properties:
/// * [ref] 
/// * [from] 
@BuiltValue()
abstract class KbExtractValueVia implements Built<KbExtractValueVia, KbExtractValueViaBuilder> {
  @BuiltValueField(wireName: r'ref')
  String? get ref;

  @BuiltValueField(wireName: r'from')
  String? get from;

  KbExtractValueVia._();

  factory KbExtractValueVia([void updates(KbExtractValueViaBuilder b)]) = _$KbExtractValueVia;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractValueViaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractValueVia> get serializer => _$KbExtractValueViaSerializer();
}

class _$KbExtractValueViaSerializer implements PrimitiveSerializer<KbExtractValueVia> {
  @override
  final Iterable<Type> types = const [KbExtractValueVia, _$KbExtractValueVia];

  @override
  final String wireName = r'KbExtractValueVia';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractValueVia object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.ref != null) {
      yield r'ref';
      yield serializers.serialize(
        object.ref,
        specifiedType: const FullType(String),
      );
    }
    if (object.from != null) {
      yield r'from';
      yield serializers.serialize(
        object.from,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractValueVia object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractValueViaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ref':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.ref = valueDes;
          break;
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.from = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractValueVia deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractValueViaBuilder();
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


