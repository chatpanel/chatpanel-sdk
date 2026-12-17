//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_items_items_inner.g.dart';

/// KbItemsItemsInner
///
/// Properties:
/// * [id] - A document's id, or a record's (`meeting:…`, `note:…`, `chat:…`).
/// * [title] 
/// * [type] 
/// * [date] 
@BuiltValue()
abstract class KbItemsItemsInner implements Built<KbItemsItemsInner, KbItemsItemsInnerBuilder> {
  /// A document's id, or a record's (`meeting:…`, `note:…`, `chat:…`).
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'type')
  KbItemsItemsInnerTypeEnum get type;
  // enum typeEnum {  youtube,  video,  meeting,  note,  chat,  };

  @BuiltValueField(wireName: r'date')
  int? get date;

  KbItemsItemsInner._();

  factory KbItemsItemsInner([void updates(KbItemsItemsInnerBuilder b)]) = _$KbItemsItemsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbItemsItemsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbItemsItemsInner> get serializer => _$KbItemsItemsInnerSerializer();
}

class _$KbItemsItemsInnerSerializer implements PrimitiveSerializer<KbItemsItemsInner> {
  @override
  final Iterable<Type> types = const [KbItemsItemsInner, _$KbItemsItemsInner];

  @override
  final String wireName = r'KbItemsItemsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbItemsItemsInner object, {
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
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(KbItemsItemsInnerTypeEnum),
    );
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbItemsItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbItemsItemsInnerBuilder result,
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
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbItemsItemsInnerTypeEnum),
          ) as KbItemsItemsInnerTypeEnum;
          result.type = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.date = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbItemsItemsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbItemsItemsInnerBuilder();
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


class KbItemsItemsInnerTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'youtube')
  static const KbItemsItemsInnerTypeEnum youtube = _$kbItemsItemsInnerTypeEnum_youtube;
  @BuiltValueEnumConst(wireName: r'video')
  static const KbItemsItemsInnerTypeEnum video = _$kbItemsItemsInnerTypeEnum_video;
  @BuiltValueEnumConst(wireName: r'meeting')
  static const KbItemsItemsInnerTypeEnum meeting = _$kbItemsItemsInnerTypeEnum_meeting;
  @BuiltValueEnumConst(wireName: r'note')
  static const KbItemsItemsInnerTypeEnum note = _$kbItemsItemsInnerTypeEnum_note;
  @BuiltValueEnumConst(wireName: r'chat')
  static const KbItemsItemsInnerTypeEnum chat = _$kbItemsItemsInnerTypeEnum_chat;

  static Serializer<KbItemsItemsInnerTypeEnum> get serializer => _$kbItemsItemsInnerTypeEnumSerializer;

  const KbItemsItemsInnerTypeEnum._(String name): super(name);

  static BuiltSet<KbItemsItemsInnerTypeEnum> get values => _$kbItemsItemsInnerTypeEnumValues;
  static KbItemsItemsInnerTypeEnum valueOf(String name) => _$kbItemsItemsInnerTypeEnumValueOf(name);
}

