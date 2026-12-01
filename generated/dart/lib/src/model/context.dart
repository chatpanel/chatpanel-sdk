//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/context_counts.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context.g.dart';

/// Context
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [color] 
/// * [about] 
/// * [keywords] 
/// * [counts] 
/// * [last] - The newest item's time (ms).
/// * [updatedAt] 
@BuiltValue()
abstract class Context implements Built<Context, ContextBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'color')
  ContextColorEnum get color;
  // enum colorEnum {  blue,  orange,  green,  purple,  pink,  teal,  gray,  };

  @BuiltValueField(wireName: r'about')
  String get about;

  @BuiltValueField(wireName: r'keywords')
  BuiltList<String> get keywords;

  @BuiltValueField(wireName: r'counts')
  ContextCounts? get counts;

  /// The newest item's time (ms).
  @BuiltValueField(wireName: r'last')
  int? get last;

  @BuiltValueField(wireName: r'updatedAt')
  int get updatedAt;

  Context._();

  factory Context([void updates(ContextBuilder b)]) = _$Context;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Context> get serializer => _$ContextSerializer();
}

class _$ContextSerializer implements PrimitiveSerializer<Context> {
  @override
  final Iterable<Type> types = const [Context, _$Context];

  @override
  final String wireName = r'Context';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Context object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'color';
    yield serializers.serialize(
      object.color,
      specifiedType: const FullType(ContextColorEnum),
    );
    yield r'about';
    yield serializers.serialize(
      object.about,
      specifiedType: const FullType(String),
    );
    yield r'keywords';
    yield serializers.serialize(
      object.keywords,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.counts != null) {
      yield r'counts';
      yield serializers.serialize(
        object.counts,
        specifiedType: const FullType(ContextCounts),
      );
    }
    if (object.last != null) {
      yield r'last';
      yield serializers.serialize(
        object.last,
        specifiedType: const FullType(int),
      );
    }
    yield r'updatedAt';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Context object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ContextColorEnum),
          ) as ContextColorEnum;
          result.color = valueDes;
          break;
        case r'about':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.about = valueDes;
          break;
        case r'keywords':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.keywords.replace(valueDes);
          break;
        case r'counts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContextCounts),
          ) as ContextCounts?;
          if (valueDes == null) continue;
          result.counts.replace(valueDes);
          break;
        case r'last':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.last = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Context deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextBuilder();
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


class ContextColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'blue')
  static const ContextColorEnum blue = _$contextColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'orange')
  static const ContextColorEnum orange = _$contextColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'green')
  static const ContextColorEnum green = _$contextColorEnum_green;
  @BuiltValueEnumConst(wireName: r'purple')
  static const ContextColorEnum purple = _$contextColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const ContextColorEnum pink = _$contextColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'teal')
  static const ContextColorEnum teal = _$contextColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'gray')
  static const ContextColorEnum gray = _$contextColorEnum_gray;

  static Serializer<ContextColorEnum> get serializer => _$contextColorEnumSerializer;

  const ContextColorEnum._(String name): super(name);

  static BuiltSet<ContextColorEnum> get values => _$contextColorEnumValues;
  static ContextColorEnum valueOf(String name) => _$contextColorEnumValueOf(name);
}

