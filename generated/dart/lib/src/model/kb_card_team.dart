//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_card_team_freshness.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_card_team.g.dart';

/// KbCardTeam
///
/// Properties:
/// * [revision] 
/// * [builtAt] 
/// * [builtBy] 
/// * [where] - The store, its region, the bucket and prefix — never a key.
/// * [freshness] 
@BuiltValue()
abstract class KbCardTeam implements Built<KbCardTeam, KbCardTeamBuilder> {
  @BuiltValueField(wireName: r'revision')
  int? get revision;

  @BuiltValueField(wireName: r'builtAt')
  int? get builtAt;

  @BuiltValueField(wireName: r'builtBy')
  String? get builtBy;

  /// The store, its region, the bucket and prefix — never a key.
  @BuiltValueField(wireName: r'where')
  BuiltMap<String, JsonObject?>? get where;

  @BuiltValueField(wireName: r'freshness')
  KbCardTeamFreshness? get freshness;

  KbCardTeam._();

  factory KbCardTeam([void updates(KbCardTeamBuilder b)]) = _$KbCardTeam;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbCardTeamBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbCardTeam> get serializer => _$KbCardTeamSerializer();
}

class _$KbCardTeamSerializer implements PrimitiveSerializer<KbCardTeam> {
  @override
  final Iterable<Type> types = const [KbCardTeam, _$KbCardTeam];

  @override
  final String wireName = r'KbCardTeam';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbCardTeam object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.revision != null) {
      yield r'revision';
      yield serializers.serialize(
        object.revision,
        specifiedType: const FullType(int),
      );
    }
    if (object.builtAt != null) {
      yield r'builtAt';
      yield serializers.serialize(
        object.builtAt,
        specifiedType: const FullType(int),
      );
    }
    if (object.builtBy != null) {
      yield r'builtBy';
      yield serializers.serialize(
        object.builtBy,
        specifiedType: const FullType(String),
      );
    }
    if (object.where != null) {
      yield r'where';
      yield serializers.serialize(
        object.where,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.freshness != null) {
      yield r'freshness';
      yield serializers.serialize(
        object.freshness,
        specifiedType: const FullType(KbCardTeamFreshness),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbCardTeam object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbCardTeamBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.revision = valueDes;
          break;
        case r'builtAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.builtAt = valueDes;
          break;
        case r'builtBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.builtBy = valueDes;
          break;
        case r'where':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.where.replace(valueDes);
          break;
        case r'freshness':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCardTeamFreshness),
          ) as KbCardTeamFreshness?;
          if (valueDes == null) continue;
          result.freshness = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbCardTeam deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbCardTeamBuilder();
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


