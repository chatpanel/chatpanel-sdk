//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'facets_read.g.dart';

/// The constraints the ranking used — the question's and the caller's together.
///
/// Properties:
/// * [people] 
/// * [self] 
/// * [says] 
/// * [topics] 
/// * [contains] 
/// * [kind] 
/// * [mode] 
@BuiltValue()
abstract class FacetsRead implements Built<FacetsRead, FacetsReadBuilder> {
  @BuiltValueField(wireName: r'people')
  BuiltList<String>? get people;

  @BuiltValueField(wireName: r'self')
  bool? get self;

  @BuiltValueField(wireName: r'says')
  BuiltList<String>? get says;

  @BuiltValueField(wireName: r'topics')
  BuiltList<String>? get topics;

  @BuiltValueField(wireName: r'contains')
  BuiltList<String>? get contains;

  @BuiltValueField(wireName: r'kind')
  String? get kind;

  @BuiltValueField(wireName: r'mode')
  FacetsReadModeEnum? get mode;
  // enum modeEnum {  boost,  filter,  };

  FacetsRead._();

  factory FacetsRead([void updates(FacetsReadBuilder b)]) = _$FacetsRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FacetsReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FacetsRead> get serializer => _$FacetsReadSerializer();
}

class _$FacetsReadSerializer implements PrimitiveSerializer<FacetsRead> {
  @override
  final Iterable<Type> types = const [FacetsRead, _$FacetsRead];

  @override
  final String wireName = r'FacetsRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FacetsRead object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.people != null) {
      yield r'people';
      yield serializers.serialize(
        object.people,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.self != null) {
      yield r'self';
      yield serializers.serialize(
        object.self,
        specifiedType: const FullType(bool),
      );
    }
    if (object.says != null) {
      yield r'says';
      yield serializers.serialize(
        object.says,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.topics != null) {
      yield r'topics';
      yield serializers.serialize(
        object.topics,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.contains != null) {
      yield r'contains';
      yield serializers.serialize(
        object.contains,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.kind != null) {
      yield r'kind';
      yield serializers.serialize(
        object.kind,
        specifiedType: const FullType(String),
      );
    }
    if (object.mode != null) {
      yield r'mode';
      yield serializers.serialize(
        object.mode,
        specifiedType: const FullType(FacetsReadModeEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FacetsRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FacetsReadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'people':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.people.replace(valueDes);
          break;
        case r'self':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.self = valueDes;
          break;
        case r'says':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.says.replace(valueDes);
          break;
        case r'topics':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.topics.replace(valueDes);
          break;
        case r'contains':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.contains.replace(valueDes);
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.kind = valueDes;
          break;
        case r'mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(FacetsReadModeEnum),
          ) as FacetsReadModeEnum?;
          if (valueDes == null) continue;
          result.mode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FacetsRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FacetsReadBuilder();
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


class FacetsReadModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'boost')
  static const FacetsReadModeEnum boost = _$facetsReadModeEnum_boost;
  @BuiltValueEnumConst(wireName: r'filter')
  static const FacetsReadModeEnum filter = _$facetsReadModeEnum_filter;

  static Serializer<FacetsReadModeEnum> get serializer => _$facetsReadModeEnumSerializer;

  const FacetsReadModeEnum._(String name): super(name);

  static BuiltSet<FacetsReadModeEnum> get values => _$facetsReadModeEnumValues;
  static FacetsReadModeEnum valueOf(String name) => _$facetsReadModeEnumValueOf(name);
}

