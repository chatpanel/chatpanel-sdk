//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_card_strip_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_card_types_inner.dart';
import 'package:chatpanel/src/model/kb_card_health_inner.dart';
import 'package:chatpanel/src/model/kb_card_pill.dart';
import 'package:chatpanel/src/model/kb_card_team.dart';
import 'package:built_value/json_object.dart';
import 'package:chatpanel/src/model/kb_record_counts.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_card.g.dart';

/// KbCard
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [kind] - `team`: copied from a bucket by revision; `remote`: held on another gateway.
/// * [gateway] - The gateway that holds a remote base.
/// * [docs] 
/// * [pages] 
/// * [chunks] 
/// * [vectors] 
/// * [entities] 
/// * [notes] 
/// * [coverage] - Percent of passages meaning search reaches.
/// * [types] 
/// * [records] 
/// * [strip] 
/// * [health] 
/// * [pill] 
/// * [updatedAt] 
/// * [syncedAt] 
/// * [team] 
/// * [reveal] - Whether this computer has a file to show.
@BuiltValue()
abstract class KbCard implements Built<KbCard, KbCardBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  /// `team`: copied from a bucket by revision; `remote`: held on another gateway.
  @BuiltValueField(wireName: r'kind')
  KbCardKindEnum get kind;
  // enum kindEnum {  local,  team,  remote,  };

  /// The gateway that holds a remote base.
  @BuiltValueField(wireName: r'gateway')
  String? get gateway;

  @BuiltValueField(wireName: r'docs')
  int? get docs;

  @BuiltValueField(wireName: r'pages')
  int? get pages;

  @BuiltValueField(wireName: r'chunks')
  int? get chunks;

  @BuiltValueField(wireName: r'vectors')
  int? get vectors;

  @BuiltValueField(wireName: r'entities')
  int? get entities;

  @BuiltValueField(wireName: r'notes')
  int? get notes;

  /// Percent of passages meaning search reaches.
  @BuiltValueField(wireName: r'coverage')
  int? get coverage;

  @BuiltValueField(wireName: r'types')
  BuiltList<KbCardTypesInner>? get types;

  @BuiltValueField(wireName: r'records')
  KbRecordCounts? get records;

  @BuiltValueField(wireName: r'strip')
  BuiltList<KbCardStripInner>? get strip;

  @BuiltValueField(wireName: r'health')
  BuiltList<KbCardHealthInner>? get health;

  @BuiltValueField(wireName: r'pill')
  KbCardPill? get pill;

  @BuiltValueField(wireName: r'updatedAt')
  int? get updatedAt;

  @BuiltValueField(wireName: r'syncedAt')
  int? get syncedAt;

  @BuiltValueField(wireName: r'team')
  KbCardTeam? get team;

  /// Whether this computer has a file to show.
  @BuiltValueField(wireName: r'reveal')
  bool? get reveal;

  KbCard._();

  factory KbCard([void updates(KbCardBuilder b)]) = _$KbCard;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCardBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCard> get serializer => _$KbCardSerializer();
}

class _$KbCardSerializer implements PrimitiveSerializer<KbCard> {
  @override
  final Iterable<Type> types = const [KbCard, _$KbCard];

  @override
  final String wireName = r'KbCard';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCard object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(KbCardKindEnum),
    );
    if (object.gateway != null) {
      yield r'gateway';
      yield serializers.serialize(
        object.gateway,
        specifiedType: const FullType(String),
      );
    }
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(int),
      );
    }
    if (object.pages != null) {
      yield r'pages';
      yield serializers.serialize(
        object.pages,
        specifiedType: const FullType(int),
      );
    }
    if (object.chunks != null) {
      yield r'chunks';
      yield serializers.serialize(
        object.chunks,
        specifiedType: const FullType(int),
      );
    }
    if (object.vectors != null) {
      yield r'vectors';
      yield serializers.serialize(
        object.vectors,
        specifiedType: const FullType(int),
      );
    }
    if (object.entities != null) {
      yield r'entities';
      yield serializers.serialize(
        object.entities,
        specifiedType: const FullType(int),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType(int),
      );
    }
    if (object.coverage != null) {
      yield r'coverage';
      yield serializers.serialize(
        object.coverage,
        specifiedType: const FullType(int),
      );
    }
    if (object.types != null) {
      yield r'types';
      yield serializers.serialize(
        object.types,
        specifiedType: const FullType(BuiltList, [FullType(KbCardTypesInner)]),
      );
    }
    if (object.records != null) {
      yield r'records';
      yield serializers.serialize(
        object.records,
        specifiedType: const FullType(KbRecordCounts),
      );
    }
    if (object.strip != null) {
      yield r'strip';
      yield serializers.serialize(
        object.strip,
        specifiedType: const FullType(BuiltList, [FullType(KbCardStripInner)]),
      );
    }
    if (object.health != null) {
      yield r'health';
      yield serializers.serialize(
        object.health,
        specifiedType: const FullType(BuiltList, [FullType(KbCardHealthInner)]),
      );
    }
    if (object.pill != null) {
      yield r'pill';
      yield serializers.serialize(
        object.pill,
        specifiedType: const FullType(KbCardPill),
      );
    }
    if (object.updatedAt != null) {
      yield r'updatedAt';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.syncedAt != null) {
      yield r'syncedAt';
      yield serializers.serialize(
        object.syncedAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.team != null) {
      yield r'team';
      yield serializers.serialize(
        object.team,
        specifiedType: const FullType(KbCardTeam),
      );
    }
    if (object.reveal != null) {
      yield r'reveal';
      yield serializers.serialize(
        object.reveal,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCard object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCardBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbCardKindEnum),
          ) as KbCardKindEnum;
          result.kind = valueDes;
          break;
        case r'gateway':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.gateway = valueDes;
          break;
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.docs = valueDes;
          break;
        case r'pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.pages = valueDes;
          break;
        case r'chunks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.chunks = valueDes;
          break;
        case r'vectors':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.vectors = valueDes;
          break;
        case r'entities':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.entities = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'coverage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.coverage = valueDes;
          break;
        case r'types':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbCardTypesInner)]),
          ) as BuiltList<KbCardTypesInner>?;
          if (valueDes == null) continue;
          result.types.replace(valueDes);
          break;
        case r'records':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbRecordCounts),
          ) as KbRecordCounts?;
          if (valueDes == null) continue;
          result.records.replace(valueDes);
          break;
        case r'strip':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbCardStripInner)]),
          ) as BuiltList<KbCardStripInner>?;
          if (valueDes == null) continue;
          result.strip.replace(valueDes);
          break;
        case r'health':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbCardHealthInner)]),
          ) as BuiltList<KbCardHealthInner>?;
          if (valueDes == null) continue;
          result.health.replace(valueDes);
          break;
        case r'pill':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCardPill),
          ) as KbCardPill?;
          if (valueDes == null) continue;
          result.pill.replace(valueDes);
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        case r'syncedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.syncedAt = valueDes;
          break;
        case r'team':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCardTeam),
          ) as KbCardTeam?;
          if (valueDes == null) continue;
          result.team.replace(valueDes);
          break;
        case r'reveal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reveal = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCard deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCardBuilder();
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


/// `team`: copied from a bucket by revision; `remote`: held on another gateway.
class KbCardKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'local')
  static const KbCardKindEnum local = _$kbCardKindEnum_local;
  @BuiltValueEnumConst(wireName: r'team')
  static const KbCardKindEnum team = _$kbCardKindEnum_team;
  @BuiltValueEnumConst(wireName: r'remote')
  static const KbCardKindEnum remote = _$kbCardKindEnum_remote;

  static Serializer<KbCardKindEnum> get serializer => _$kbCardKindEnumSerializer;

  const KbCardKindEnum._(String name): super(name);

  static BuiltSet<KbCardKindEnum> get values => _$kbCardKindEnumValues;
  static KbCardKindEnum valueOf(String name) => _$kbCardKindEnumValueOf(name);
}

