//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_result_trace.g.dart';

/// What was searched, read and spent; `lost` says where a field with no value was lost (search, read, gate).
///
/// Properties:
/// * [queries] 
/// * [read] 
/// * [rounds] 
/// * [seeks] - Each time it was looked for elsewhere: `{ searches, around, fresh }` — leads asked for, and passages not read before that they brought.
/// * [follows] - Each place it was sent to: `{ ref, from, state, passages }` - `opened`, `read` already, `empty`, `missing`.
/// * [calls] 
/// * [searchMs] 
/// * [modelMs] 
/// * [lost] 
@BuiltValue()
abstract class KbExtractResultTrace implements Built<KbExtractResultTrace, KbExtractResultTraceBuilder> {
  @BuiltValueField(wireName: r'queries')
  BuiltList<String>? get queries;

  @BuiltValueField(wireName: r'read')
  BuiltList<String>? get read;

  @BuiltValueField(wireName: r'rounds')
  int? get rounds;

  /// Each time it was looked for elsewhere: `{ searches, around, fresh }` — leads asked for, and passages not read before that they brought.
  @BuiltValueField(wireName: r'seeks')
  BuiltList<BuiltMap<String, JsonObject?>>? get seeks;

  /// Each place it was sent to: `{ ref, from, state, passages }` - `opened`, `read` already, `empty`, `missing`.
  @BuiltValueField(wireName: r'follows')
  BuiltList<BuiltMap<String, JsonObject?>>? get follows;

  @BuiltValueField(wireName: r'calls')
  int? get calls;

  @BuiltValueField(wireName: r'searchMs')
  num? get searchMs;

  @BuiltValueField(wireName: r'modelMs')
  num? get modelMs;

  @BuiltValueField(wireName: r'lost')
  String? get lost;

  KbExtractResultTrace._();

  factory KbExtractResultTrace([void updates(KbExtractResultTraceBuilder b)]) = _$KbExtractResultTrace;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractResultTraceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractResultTrace> get serializer => _$KbExtractResultTraceSerializer();
}

class _$KbExtractResultTraceSerializer implements PrimitiveSerializer<KbExtractResultTrace> {
  @override
  final Iterable<Type> types = const [KbExtractResultTrace, _$KbExtractResultTrace];

  @override
  final String wireName = r'KbExtractResultTrace';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractResultTrace object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.queries != null) {
      yield r'queries';
      yield serializers.serialize(
        object.queries,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.read != null) {
      yield r'read';
      yield serializers.serialize(
        object.read,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.rounds != null) {
      yield r'rounds';
      yield serializers.serialize(
        object.rounds,
        specifiedType: const FullType(int),
      );
    }
    if (object.seeks != null) {
      yield r'seeks';
      yield serializers.serialize(
        object.seeks,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.follows != null) {
      yield r'follows';
      yield serializers.serialize(
        object.follows,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.calls != null) {
      yield r'calls';
      yield serializers.serialize(
        object.calls,
        specifiedType: const FullType(int),
      );
    }
    if (object.searchMs != null) {
      yield r'searchMs';
      yield serializers.serialize(
        object.searchMs,
        specifiedType: const FullType(num),
      );
    }
    if (object.modelMs != null) {
      yield r'modelMs';
      yield serializers.serialize(
        object.modelMs,
        specifiedType: const FullType(num),
      );
    }
    if (object.lost != null) {
      yield r'lost';
      yield serializers.serialize(
        object.lost,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractResultTrace object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractResultTraceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'queries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.queries.replace(valueDes);
          break;
        case r'read':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.read.replace(valueDes);
          break;
        case r'rounds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rounds = valueDes;
          break;
        case r'seeks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.seeks.replace(valueDes);
          break;
        case r'follows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.follows.replace(valueDes);
          break;
        case r'calls':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.calls = valueDes;
          break;
        case r'searchMs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.searchMs = valueDes;
          break;
        case r'modelMs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.modelMs = valueDes;
          break;
        case r'lost':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lost = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractResultTrace deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractResultTraceBuilder();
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


