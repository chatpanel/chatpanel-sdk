//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_whole_graph_items_inner.g.dart';

/// KbWholeGraphItemsInner
///
/// Properties:
/// * [id] 
/// * [label] - Its title.
/// * [type] 
/// * [kind] 
/// * [date] 
/// * [near] - Ids of `nodes`, the ones it is most about first.
@BuiltValue()
abstract class KbWholeGraphItemsInner implements Built<KbWholeGraphItemsInner, KbWholeGraphItemsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Its title.
  @BuiltValueField(wireName: r'label')
  String get label;

  @BuiltValueField(wireName: r'type')
  String? get type;

  @BuiltValueField(wireName: r'kind')
  KbWholeGraphItemsInnerKindEnum get kind;
  // enum kindEnum {  videos,  meetings,  notes,  chats,  };

  @BuiltValueField(wireName: r'date')
  int? get date;

  /// Ids of `nodes`, the ones it is most about first.
  @BuiltValueField(wireName: r'near')
  BuiltList<String>? get near;

  KbWholeGraphItemsInner._();

  factory KbWholeGraphItemsInner([void updates(KbWholeGraphItemsInnerBuilder b)]) = _$KbWholeGraphItemsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbWholeGraphItemsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbWholeGraphItemsInner> get serializer => _$KbWholeGraphItemsInnerSerializer();
}

class _$KbWholeGraphItemsInnerSerializer implements PrimitiveSerializer<KbWholeGraphItemsInner> {
  @override
  final Iterable<Type> types = const [KbWholeGraphItemsInner, _$KbWholeGraphItemsInner];

  @override
  final String wireName = r'KbWholeGraphItemsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbWholeGraphItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(String),
      );
    }
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(KbWholeGraphItemsInnerKindEnum),
    );
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(int),
      );
    }
    if (object.near != null) {
      yield r'near';
      yield serializers.serialize(
        object.near,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbWholeGraphItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbWholeGraphItemsInnerBuilder result,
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
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbWholeGraphItemsInnerKindEnum),
          ) as KbWholeGraphItemsInnerKindEnum;
          result.kind = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.date = valueDes;
          break;
        case r'near':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.near.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbWholeGraphItemsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbWholeGraphItemsInnerBuilder();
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


class KbWholeGraphItemsInnerKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'videos')
  static const KbWholeGraphItemsInnerKindEnum videos = _$kbWholeGraphItemsInnerKindEnum_videos;
  @BuiltValueEnumConst(wireName: r'meetings')
  static const KbWholeGraphItemsInnerKindEnum meetings = _$kbWholeGraphItemsInnerKindEnum_meetings;
  @BuiltValueEnumConst(wireName: r'notes')
  static const KbWholeGraphItemsInnerKindEnum notes = _$kbWholeGraphItemsInnerKindEnum_notes;
  @BuiltValueEnumConst(wireName: r'chats')
  static const KbWholeGraphItemsInnerKindEnum chats = _$kbWholeGraphItemsInnerKindEnum_chats;

  static Serializer<KbWholeGraphItemsInnerKindEnum> get serializer => _$kbWholeGraphItemsInnerKindEnumSerializer;

  const KbWholeGraphItemsInnerKindEnum._(String name): super(name);

  static BuiltSet<KbWholeGraphItemsInnerKindEnum> get values => _$kbWholeGraphItemsInnerKindEnumValues;
  static KbWholeGraphItemsInnerKindEnum valueOf(String name) => _$kbWholeGraphItemsInnerKindEnumValueOf(name);
}

