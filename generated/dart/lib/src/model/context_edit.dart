//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_edit.g.dart';

/// ContextEdit
///
/// Properties:
/// * [name] 
/// * [color] 
/// * [about] 
/// * [keywords] 
@BuiltValue()
abstract class ContextEdit implements Built<ContextEdit, ContextEditBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'color')
  ContextEditColorEnum? get color;
  // enum colorEnum {  blue,  orange,  green,  purple,  pink,  teal,  gray,  };

  @BuiltValueField(wireName: r'about')
  String? get about;

  @BuiltValueField(wireName: r'keywords')
  BuiltList<String>? get keywords;

  ContextEdit._();

  factory ContextEdit([void updates(ContextEditBuilder b)]) = _$ContextEdit;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextEditBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextEdit> get serializer => _$ContextEditSerializer();
}

class _$ContextEditSerializer implements PrimitiveSerializer<ContextEdit> {
  @override
  final Iterable<Type> types = const [ContextEdit, _$ContextEdit];

  @override
  final String wireName = r'ContextEdit';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextEdit object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.color != null) {
      yield r'color';
      yield serializers.serialize(
        object.color,
        specifiedType: const FullType(ContextEditColorEnum),
      );
    }
    if (object.about != null) {
      yield r'about';
      yield serializers.serialize(
        object.about,
        specifiedType: const FullType(String),
      );
    }
    if (object.keywords != null) {
      yield r'keywords';
      yield serializers.serialize(
        object.keywords,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextEdit object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextEditBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContextEditColorEnum),
          ) as ContextEditColorEnum?;
          if (valueDes == null) continue;
          result.color = valueDes;
          break;
        case r'about':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.about = valueDes;
          break;
        case r'keywords':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.keywords.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextEdit deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextEditBuilder();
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


class ContextEditColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'blue')
  static const ContextEditColorEnum blue = _$contextEditColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'orange')
  static const ContextEditColorEnum orange = _$contextEditColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'green')
  static const ContextEditColorEnum green = _$contextEditColorEnum_green;
  @BuiltValueEnumConst(wireName: r'purple')
  static const ContextEditColorEnum purple = _$contextEditColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const ContextEditColorEnum pink = _$contextEditColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'teal')
  static const ContextEditColorEnum teal = _$contextEditColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'gray')
  static const ContextEditColorEnum gray = _$contextEditColorEnum_gray;

  static Serializer<ContextEditColorEnum> get serializer => _$contextEditColorEnumSerializer;

  const ContextEditColorEnum._(String name): super(name);

  static BuiltSet<ContextEditColorEnum> get values => _$contextEditColorEnumValues;
  static ContextEditColorEnum valueOf(String name) => _$contextEditColorEnumValueOf(name);
}

