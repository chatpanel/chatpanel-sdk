//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_score_rows_inner.g.dart';

/// KbScoreRowsInner
///
/// Properties:
/// * [id] 
/// * [result] 
/// * [missing] - `{ value, lost, why?, rank? }` for each value not given.
/// * [wrong] - Values given that are not among the known ones.
@BuiltValue()
abstract class KbScoreRowsInner implements Built<KbScoreRowsInner, KbScoreRowsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'result')
  KbScoreRowsInnerResultEnum get result;
  // enum resultEnum {  right,  partial,  wrong,  missed,  invented,  error,  not_run,  };

  /// `{ value, lost, why?, rank? }` for each value not given.
  @BuiltValueField(wireName: r'missing')
  BuiltList<BuiltMap<String, JsonObject?>>? get missing;

  /// Values given that are not among the known ones.
  @BuiltValueField(wireName: r'wrong')
  BuiltList<JsonObject?>? get wrong;

  KbScoreRowsInner._();

  factory KbScoreRowsInner([void updates(KbScoreRowsInnerBuilder b)]) = _$KbScoreRowsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbScoreRowsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbScoreRowsInner> get serializer => _$KbScoreRowsInnerSerializer();
}

class _$KbScoreRowsInnerSerializer implements PrimitiveSerializer<KbScoreRowsInner> {
  @override
  final Iterable<Type> types = const [KbScoreRowsInner, _$KbScoreRowsInner];

  @override
  final String wireName = r'KbScoreRowsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbScoreRowsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'result';
    yield serializers.serialize(
      object.result,
      specifiedType: const FullType(KbScoreRowsInnerResultEnum),
    );
    if (object.missing != null) {
      yield r'missing';
      yield serializers.serialize(
        object.missing,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.wrong != null) {
      yield r'wrong';
      yield serializers.serialize(
        object.wrong,
        specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbScoreRowsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbScoreRowsInnerBuilder result,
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
        case r'result':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbScoreRowsInnerResultEnum),
          ) as KbScoreRowsInnerResultEnum;
          result.result = valueDes;
          break;
        case r'missing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.missing.replace(valueDes);
          break;
        case r'wrong':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>?;
          if (valueDes == null) continue;
          result.wrong.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbScoreRowsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbScoreRowsInnerBuilder();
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


class KbScoreRowsInnerResultEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'right')
  static const KbScoreRowsInnerResultEnum right = _$kbScoreRowsInnerResultEnum_right;
  @BuiltValueEnumConst(wireName: r'partial')
  static const KbScoreRowsInnerResultEnum partial = _$kbScoreRowsInnerResultEnum_partial;
  @BuiltValueEnumConst(wireName: r'wrong')
  static const KbScoreRowsInnerResultEnum wrong = _$kbScoreRowsInnerResultEnum_wrong;
  @BuiltValueEnumConst(wireName: r'missed')
  static const KbScoreRowsInnerResultEnum missed = _$kbScoreRowsInnerResultEnum_missed;
  @BuiltValueEnumConst(wireName: r'invented')
  static const KbScoreRowsInnerResultEnum invented = _$kbScoreRowsInnerResultEnum_invented;
  @BuiltValueEnumConst(wireName: r'error')
  static const KbScoreRowsInnerResultEnum error = _$kbScoreRowsInnerResultEnum_error;
  @BuiltValueEnumConst(wireName: r'not_run')
  static const KbScoreRowsInnerResultEnum notRun = _$kbScoreRowsInnerResultEnum_notRun;

  static Serializer<KbScoreRowsInnerResultEnum> get serializer => _$kbScoreRowsInnerResultEnumSerializer;

  const KbScoreRowsInnerResultEnum._(String name): super(name);

  static BuiltSet<KbScoreRowsInnerResultEnum> get values => _$kbScoreRowsInnerResultEnumValues;
  static KbScoreRowsInnerResultEnum valueOf(String name) => _$kbScoreRowsInnerResultEnumValueOf(name);
}

