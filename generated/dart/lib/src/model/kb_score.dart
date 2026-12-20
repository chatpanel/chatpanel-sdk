//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_score_rows_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_score.g.dart';

/// KbScore
///
/// Properties:
/// * [rows] 
/// * [report] - `results` by kind, `found` (share of the known values), `right` (share of the fields), `lost` by stage.
/// * [change] - Against `before`: `fixed`, `broken`, `same`, and `ok` — nothing that was right is lost.
@BuiltValue()
abstract class KbScore implements Built<KbScore, KbScoreBuilder> {
  @BuiltValueField(wireName: r'rows')
  BuiltList<KbScoreRowsInner> get rows;

  /// `results` by kind, `found` (share of the known values), `right` (share of the fields), `lost` by stage.
  @BuiltValueField(wireName: r'report')
  BuiltMap<String, JsonObject?>? get report;

  /// Against `before`: `fixed`, `broken`, `same`, and `ok` — nothing that was right is lost.
  @BuiltValueField(wireName: r'change')
  BuiltMap<String, JsonObject?>? get change;

  KbScore._();

  factory KbScore([void updates(KbScoreBuilder b)]) = _$KbScore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbScoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbScore> get serializer => _$KbScoreSerializer();
}

class _$KbScoreSerializer implements PrimitiveSerializer<KbScore> {
  @override
  final Iterable<Type> types = const [KbScore, _$KbScore];

  @override
  final String wireName = r'KbScore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbScore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'rows';
    yield serializers.serialize(
      object.rows,
      specifiedType: const FullType(BuiltList, [FullType(KbScoreRowsInner)]),
    );
    if (object.report != null) {
      yield r'report';
      yield serializers.serialize(
        object.report,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.change != null) {
      yield r'change';
      yield serializers.serialize(
        object.change,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbScore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbScoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'rows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbScoreRowsInner)]),
          ) as BuiltList<KbScoreRowsInner>;
          result.rows.replace(valueDes);
          break;
        case r'report':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.report.replace(valueDes);
          break;
        case r'change':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.change.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbScore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbScoreBuilder();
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


