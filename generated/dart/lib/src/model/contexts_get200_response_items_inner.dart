//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'contexts_get200_response_items_inner.g.dart';

/// ContextsGet200ResponseItemsInner
///
/// Properties:
/// * [id] 
/// * [kind] 
/// * [title] 
/// * [updatedAt] 
@BuiltValue()
abstract class ContextsGet200ResponseItemsInner implements Built<ContextsGet200ResponseItemsInner, ContextsGet200ResponseItemsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'kind')
  ContextsGet200ResponseItemsInnerKindEnum get kind;
  // enum kindEnum {  chat,  note,  meeting,  brief,  };

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'updatedAt')
  int get updatedAt;

  ContextsGet200ResponseItemsInner._();

  factory ContextsGet200ResponseItemsInner([void updates(ContextsGet200ResponseItemsInnerBuilder b)]) = _$ContextsGet200ResponseItemsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsGet200ResponseItemsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsGet200ResponseItemsInner> get serializer => _$ContextsGet200ResponseItemsInnerSerializer();
}

class _$ContextsGet200ResponseItemsInnerSerializer implements PrimitiveSerializer<ContextsGet200ResponseItemsInner> {
  @override
  final Iterable<Type> types = const [ContextsGet200ResponseItemsInner, _$ContextsGet200ResponseItemsInner];

  @override
  final String wireName = r'ContextsGet200ResponseItemsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsGet200ResponseItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(ContextsGet200ResponseItemsInnerKindEnum),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'updatedAt';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsGet200ResponseItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextsGet200ResponseItemsInnerBuilder result,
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
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ContextsGet200ResponseItemsInnerKindEnum),
          ) as ContextsGet200ResponseItemsInnerKindEnum;
          result.kind = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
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
  ContextsGet200ResponseItemsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsGet200ResponseItemsInnerBuilder();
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


class ContextsGet200ResponseItemsInnerKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'chat')
  static const ContextsGet200ResponseItemsInnerKindEnum chat = _$contextsGet200ResponseItemsInnerKindEnum_chat;
  @BuiltValueEnumConst(wireName: r'note')
  static const ContextsGet200ResponseItemsInnerKindEnum note = _$contextsGet200ResponseItemsInnerKindEnum_note;
  @BuiltValueEnumConst(wireName: r'meeting')
  static const ContextsGet200ResponseItemsInnerKindEnum meeting = _$contextsGet200ResponseItemsInnerKindEnum_meeting;
  @BuiltValueEnumConst(wireName: r'brief')
  static const ContextsGet200ResponseItemsInnerKindEnum brief = _$contextsGet200ResponseItemsInnerKindEnum_brief;

  static Serializer<ContextsGet200ResponseItemsInnerKindEnum> get serializer => _$contextsGet200ResponseItemsInnerKindEnumSerializer;

  const ContextsGet200ResponseItemsInnerKindEnum._(String name): super(name);

  static BuiltSet<ContextsGet200ResponseItemsInnerKindEnum> get values => _$contextsGet200ResponseItemsInnerKindEnumValues;
  static ContextsGet200ResponseItemsInnerKindEnum valueOf(String name) => _$contextsGet200ResponseItemsInnerKindEnumValueOf(name);
}

