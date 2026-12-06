//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'link_tailscale_setup_request.g.dart';

/// LinkTailscaleSetupRequest
///
/// Properties:
/// * [action] 
/// * [fallback] - Keep ChatPanel Link as the phones' fallback (default true).
@BuiltValue()
abstract class LinkTailscaleSetupRequest implements Built<LinkTailscaleSetupRequest, LinkTailscaleSetupRequestBuilder> {
  @BuiltValueField(wireName: r'action')
  LinkTailscaleSetupRequestActionEnum get action;
  // enum actionEnum {  setup,  remove,  };

  /// Keep ChatPanel Link as the phones' fallback (default true).
  @BuiltValueField(wireName: r'fallback')
  bool? get fallback;

  LinkTailscaleSetupRequest._();

  factory LinkTailscaleSetupRequest([void updates(LinkTailscaleSetupRequestBuilder b)]) = _$LinkTailscaleSetupRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LinkTailscaleSetupRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LinkTailscaleSetupRequest> get serializer => _$LinkTailscaleSetupRequestSerializer();
}

class _$LinkTailscaleSetupRequestSerializer implements PrimitiveSerializer<LinkTailscaleSetupRequest> {
  @override
  final Iterable<Type> types = const [LinkTailscaleSetupRequest, _$LinkTailscaleSetupRequest];

  @override
  final String wireName = r'LinkTailscaleSetupRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LinkTailscaleSetupRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'action';
    yield serializers.serialize(
      object.action,
      specifiedType: const FullType(LinkTailscaleSetupRequestActionEnum),
    );
    if (object.fallback != null) {
      yield r'fallback';
      yield serializers.serialize(
        object.fallback,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LinkTailscaleSetupRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LinkTailscaleSetupRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'action':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LinkTailscaleSetupRequestActionEnum),
          ) as LinkTailscaleSetupRequestActionEnum;
          result.action = valueDes;
          break;
        case r'fallback':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.fallback = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LinkTailscaleSetupRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LinkTailscaleSetupRequestBuilder();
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


class LinkTailscaleSetupRequestActionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'setup')
  static const LinkTailscaleSetupRequestActionEnum setup = _$linkTailscaleSetupRequestActionEnum_setup;
  @BuiltValueEnumConst(wireName: r'remove')
  static const LinkTailscaleSetupRequestActionEnum remove = _$linkTailscaleSetupRequestActionEnum_remove;

  static Serializer<LinkTailscaleSetupRequestActionEnum> get serializer => _$linkTailscaleSetupRequestActionEnumSerializer;

  const LinkTailscaleSetupRequestActionEnum._(String name): super(name);

  static BuiltSet<LinkTailscaleSetupRequestActionEnum> get values => _$linkTailscaleSetupRequestActionEnumValues;
  static LinkTailscaleSetupRequestActionEnum valueOf(String name) => _$linkTailscaleSetupRequestActionEnumValueOf(name);
}

