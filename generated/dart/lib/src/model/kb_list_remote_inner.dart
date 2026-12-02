//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_card.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_list_remote_inner.g.dart';

/// KbListRemoteInner
///
/// Properties:
/// * [gateway] 
/// * [id] 
/// * [host] 
/// * [cards] 
/// * [error] 
@BuiltValue()
abstract class KbListRemoteInner implements Built<KbListRemoteInner, KbListRemoteInnerBuilder> {
  @BuiltValueField(wireName: r'gateway')
  String? get gateway;

  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'host')
  String? get host;

  @BuiltValueField(wireName: r'cards')
  BuiltList<KbCard>? get cards;

  @BuiltValueField(wireName: r'error')
  String? get error;

  KbListRemoteInner._();

  factory KbListRemoteInner([void updates(KbListRemoteInnerBuilder b)]) = _$KbListRemoteInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbListRemoteInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbListRemoteInner> get serializer => _$KbListRemoteInnerSerializer();
}

class _$KbListRemoteInnerSerializer implements PrimitiveSerializer<KbListRemoteInner> {
  @override
  final Iterable<Type> types = const [KbListRemoteInner, _$KbListRemoteInner];

  @override
  final String wireName = r'KbListRemoteInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbListRemoteInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.gateway != null) {
      yield r'gateway';
      yield serializers.serialize(
        object.gateway,
        specifiedType: const FullType(String),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.host != null) {
      yield r'host';
      yield serializers.serialize(
        object.host,
        specifiedType: const FullType(String),
      );
    }
    if (object.cards != null) {
      yield r'cards';
      yield serializers.serialize(
        object.cards,
        specifiedType: const FullType(BuiltList, [FullType(KbCard)]),
      );
    }
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbListRemoteInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbListRemoteInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'gateway':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.gateway = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'host':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.host = valueDes;
          break;
        case r'cards':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbCard)]),
          ) as BuiltList<KbCard>?;
          if (valueDes == null) continue;
          result.cards.replace(valueDes);
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbListRemoteInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbListRemoteInnerBuilder();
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


