//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_instructions.g.dart';

/// A base's own instructions for the model that answers from it, set by its administrator.
///
/// Properties:
/// * [text] 
/// * [personal] - `off`: a person's own instructions are not sent with this base.
/// * [at] - When they were last set (ms since the epoch).
@BuiltValue()
abstract class KbInstructions implements Built<KbInstructions, KbInstructionsBuilder> {
  @BuiltValueField(wireName: r'text')
  String get text;

  /// `off`: a person's own instructions are not sent with this base.
  @BuiltValueField(wireName: r'personal')
  KbInstructionsPersonalEnum get personal;
  // enum personalEnum {  allow,  false,  };

  /// When they were last set (ms since the epoch).
  @BuiltValueField(wireName: r'at')
  int? get at;

  KbInstructions._();

  factory KbInstructions([void updates(KbInstructionsBuilder b)]) = _$KbInstructions;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbInstructionsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbInstructions> get serializer => _$KbInstructionsSerializer();
}

class _$KbInstructionsSerializer implements PrimitiveSerializer<KbInstructions> {
  @override
  final Iterable<Type> types = const [KbInstructions, _$KbInstructions];

  @override
  final String wireName = r'KbInstructions';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbInstructions object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    yield r'personal';
    yield serializers.serialize(
      object.personal,
      specifiedType: const FullType(KbInstructionsPersonalEnum),
    );
    if (object.at != null) {
      yield r'at';
      yield serializers.serialize(
        object.at,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbInstructions object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbInstructionsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'personal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbInstructionsPersonalEnum),
          ) as KbInstructionsPersonalEnum;
          result.personal = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.at = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbInstructions deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbInstructionsBuilder();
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


/// `off`: a person's own instructions are not sent with this base.
class KbInstructionsPersonalEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'allow')
  static const KbInstructionsPersonalEnum allow = _$kbInstructionsPersonalEnum_allow;
  @BuiltValueEnumConst(wireName: r'false')
  static const KbInstructionsPersonalEnum false_ = _$kbInstructionsPersonalEnum_false_;

  static Serializer<KbInstructionsPersonalEnum> get serializer => _$kbInstructionsPersonalEnumSerializer;

  const KbInstructionsPersonalEnum._(String name): super(name);

  static BuiltSet<KbInstructionsPersonalEnum> get values => _$kbInstructionsPersonalEnumValues;
  static KbInstructionsPersonalEnum valueOf(String name) => _$kbInstructionsPersonalEnumValueOf(name);
}

