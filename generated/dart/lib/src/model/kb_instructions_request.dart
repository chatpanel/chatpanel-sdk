//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_instructions_request.g.dart';

/// KbInstructionsRequest
///
/// Properties:
/// * [text] - '' clears them.
/// * [personal] 
@BuiltValue()
abstract class KbInstructionsRequest implements Built<KbInstructionsRequest, KbInstructionsRequestBuilder> {
  /// '' clears them.
  @BuiltValueField(wireName: r'text')
  String? get text;

  @BuiltValueField(wireName: r'personal')
  KbInstructionsRequestPersonalEnum? get personal;
  // enum personalEnum {  allow,  false,  };

  KbInstructionsRequest._();

  factory KbInstructionsRequest([void updates(KbInstructionsRequestBuilder b)]) = _$KbInstructionsRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbInstructionsRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbInstructionsRequest> get serializer => _$KbInstructionsRequestSerializer();
}

class _$KbInstructionsRequestSerializer implements PrimitiveSerializer<KbInstructionsRequest> {
  @override
  final Iterable<Type> types = const [KbInstructionsRequest, _$KbInstructionsRequest];

  @override
  final String wireName = r'KbInstructionsRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbInstructionsRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.personal != null) {
      yield r'personal';
      yield serializers.serialize(
        object.personal,
        specifiedType: const FullType(KbInstructionsRequestPersonalEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbInstructionsRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbInstructionsRequestBuilder result,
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
        case r'personal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbInstructionsRequestPersonalEnum),
          ) as KbInstructionsRequestPersonalEnum?;
          if (valueDes == null) continue;
          result.personal = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbInstructionsRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbInstructionsRequestBuilder();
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


class KbInstructionsRequestPersonalEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'allow')
  static const KbInstructionsRequestPersonalEnum allow = _$kbInstructionsRequestPersonalEnum_allow;
  @BuiltValueEnumConst(wireName: r'false')
  static const KbInstructionsRequestPersonalEnum false_ = _$kbInstructionsRequestPersonalEnum_false_;

  static Serializer<KbInstructionsRequestPersonalEnum> get serializer => _$kbInstructionsRequestPersonalEnumSerializer;

  const KbInstructionsRequestPersonalEnum._(String name): super(name);

  static BuiltSet<KbInstructionsRequestPersonalEnum> get values => _$kbInstructionsRequestPersonalEnumValues;
  static KbInstructionsRequestPersonalEnum valueOf(String name) => _$kbInstructionsRequestPersonalEnumValueOf(name);
}

