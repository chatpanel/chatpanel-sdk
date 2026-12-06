//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tailscale_state_row.g.dart';

/// The Settings row every client draws (events tailscaleRow) — the words, and the one action to offer.
///
/// Properties:
/// * [text] 
/// * [action] 
@BuiltValue()
abstract class TailscaleStateRow implements Built<TailscaleStateRow, TailscaleStateRowBuilder> {
  @BuiltValueField(wireName: r'text')
  String? get text;

  @BuiltValueField(wireName: r'action')
  TailscaleStateRowActionEnum? get action;
  // enum actionEnum {  setup,  remove,  install,  admin,  ,  };

  TailscaleStateRow._();

  factory TailscaleStateRow([void updates(TailscaleStateRowBuilder b)]) = _$TailscaleStateRow;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TailscaleStateRowBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TailscaleStateRow> get serializer => _$TailscaleStateRowSerializer();
}

class _$TailscaleStateRowSerializer implements PrimitiveSerializer<TailscaleStateRow> {
  @override
  final Iterable<Type> types = const [TailscaleStateRow, _$TailscaleStateRow];

  @override
  final String wireName = r'TailscaleStateRow';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TailscaleStateRow object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.action != null) {
      yield r'action';
      yield serializers.serialize(
        object.action,
        specifiedType: const FullType.nullable(TailscaleStateRowActionEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TailscaleStateRow object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TailscaleStateRowBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        case r'action':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TailscaleStateRowActionEnum),
          ) as TailscaleStateRowActionEnum?;
          if (valueDes == null) continue;
          result.action = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TailscaleStateRow deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TailscaleStateRowBuilder();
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


class TailscaleStateRowActionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'setup')
  static const TailscaleStateRowActionEnum setup = _$tailscaleStateRowActionEnum_setup;
  @BuiltValueEnumConst(wireName: r'remove')
  static const TailscaleStateRowActionEnum remove = _$tailscaleStateRowActionEnum_remove;
  @BuiltValueEnumConst(wireName: r'install')
  static const TailscaleStateRowActionEnum install = _$tailscaleStateRowActionEnum_install;
  @BuiltValueEnumConst(wireName: r'admin')
  static const TailscaleStateRowActionEnum admin = _$tailscaleStateRowActionEnum_admin;

  static Serializer<TailscaleStateRowActionEnum> get serializer => _$tailscaleStateRowActionEnumSerializer;

  const TailscaleStateRowActionEnum._(String name): super(name);

  static BuiltSet<TailscaleStateRowActionEnum> get values => _$tailscaleStateRowActionEnumValues;
  static TailscaleStateRowActionEnum valueOf(String name) => _$tailscaleStateRowActionEnumValueOf(name);
}

