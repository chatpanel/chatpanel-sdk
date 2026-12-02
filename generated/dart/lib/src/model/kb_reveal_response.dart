//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_reveal_response.g.dart';

/// KbRevealResponse
///
/// Properties:
/// * [ok] 
/// * [revealed] 
@BuiltValue()
abstract class KbRevealResponse implements Built<KbRevealResponse, KbRevealResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'revealed')
  KbRevealResponseRevealedEnum get revealed;
  // enum revealedEnum {  file,  folder,  index,  };

  KbRevealResponse._();

  factory KbRevealResponse([void updates(KbRevealResponseBuilder b)]) = _$KbRevealResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbRevealResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbRevealResponse> get serializer => _$KbRevealResponseSerializer();
}

class _$KbRevealResponseSerializer implements PrimitiveSerializer<KbRevealResponse> {
  @override
  final Iterable<Type> types = const [KbRevealResponse, _$KbRevealResponse];

  @override
  final String wireName = r'KbRevealResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbRevealResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'revealed';
    yield serializers.serialize(
      object.revealed,
      specifiedType: const FullType(KbRevealResponseRevealedEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbRevealResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbRevealResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        case r'revealed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbRevealResponseRevealedEnum),
          ) as KbRevealResponseRevealedEnum;
          result.revealed = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbRevealResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbRevealResponseBuilder();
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


class KbRevealResponseRevealedEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'file')
  static const KbRevealResponseRevealedEnum file = _$kbRevealResponseRevealedEnum_file;
  @BuiltValueEnumConst(wireName: r'folder')
  static const KbRevealResponseRevealedEnum folder = _$kbRevealResponseRevealedEnum_folder;
  @BuiltValueEnumConst(wireName: r'index')
  static const KbRevealResponseRevealedEnum index = _$kbRevealResponseRevealedEnum_index;

  static Serializer<KbRevealResponseRevealedEnum> get serializer => _$kbRevealResponseRevealedEnumSerializer;

  const KbRevealResponseRevealedEnum._(String name): super(name);

  static BuiltSet<KbRevealResponseRevealedEnum> get values => _$kbRevealResponseRevealedEnumValues;
  static KbRevealResponseRevealedEnum valueOf(String name) => _$kbRevealResponseRevealedEnumValueOf(name);
}

