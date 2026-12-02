//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_card_types_inner.g.dart';

/// KbCardTypesInner
///
/// Properties:
/// * [type] 
/// * [docs] 
/// * [chunks] 
/// * [share] 
@BuiltValue()
abstract class KbCardTypesInner implements Built<KbCardTypesInner, KbCardTypesInnerBuilder> {
  @BuiltValueField(wireName: r'type')
  String? get type;

  @BuiltValueField(wireName: r'docs')
  int? get docs;

  @BuiltValueField(wireName: r'chunks')
  int? get chunks;

  @BuiltValueField(wireName: r'share')
  num? get share;

  KbCardTypesInner._();

  factory KbCardTypesInner([void updates(KbCardTypesInnerBuilder b)]) = _$KbCardTypesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCardTypesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCardTypesInner> get serializer => _$KbCardTypesInnerSerializer();
}

class _$KbCardTypesInnerSerializer implements PrimitiveSerializer<KbCardTypesInner> {
  @override
  final Iterable<Type> types = const [KbCardTypesInner, _$KbCardTypesInner];

  @override
  final String wireName = r'KbCardTypesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCardTypesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(String),
      );
    }
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(int),
      );
    }
    if (object.chunks != null) {
      yield r'chunks';
      yield serializers.serialize(
        object.chunks,
        specifiedType: const FullType(int),
      );
    }
    if (object.share != null) {
      yield r'share';
      yield serializers.serialize(
        object.share,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCardTypesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCardTypesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.docs = valueDes;
          break;
        case r'chunks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.chunks = valueDes;
          break;
        case r'share':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.share = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCardTypesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCardTypesInnerBuilder();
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


