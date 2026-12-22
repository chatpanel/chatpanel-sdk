//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'history_index_sweep200_response.g.dart';

/// HistoryIndexSweep200Response
///
/// Properties:
/// * [ok] 
/// * [applied] 
/// * [orphans] 
/// * [ambiguous] 
/// * [skipped] 
@BuiltValue()
abstract class HistoryIndexSweep200Response implements Built<HistoryIndexSweep200Response, HistoryIndexSweep200ResponseBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'applied')
  bool get applied;

  @BuiltValueField(wireName: r'orphans')
  BuiltMap<String, int> get orphans;

  @BuiltValueField(wireName: r'ambiguous')
  BuiltMap<String, int> get ambiguous;

  @BuiltValueField(wireName: r'skipped')
  BuiltList<String> get skipped;

  HistoryIndexSweep200Response._();

  factory HistoryIndexSweep200Response([void updates(HistoryIndexSweep200ResponseBuilder b)]) = _$HistoryIndexSweep200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HistoryIndexSweep200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HistoryIndexSweep200Response> get serializer => _$HistoryIndexSweep200ResponseSerializer();
}

class _$HistoryIndexSweep200ResponseSerializer implements PrimitiveSerializer<HistoryIndexSweep200Response> {
  @override
  final Iterable<Type> types = const [HistoryIndexSweep200Response, _$HistoryIndexSweep200Response];

  @override
  final String wireName = r'HistoryIndexSweep200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HistoryIndexSweep200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    yield r'applied';
    yield serializers.serialize(
      object.applied,
      specifiedType: const FullType(bool),
    );
    yield r'orphans';
    yield serializers.serialize(
      object.orphans,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
    yield r'ambiguous';
    yield serializers.serialize(
      object.ambiguous,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
    );
    yield r'skipped';
    yield serializers.serialize(
      object.skipped,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HistoryIndexSweep200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HistoryIndexSweep200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        case r'applied':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.applied = valueDes;
          break;
        case r'orphans':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.orphans.replace(valueDes);
          break;
        case r'ambiguous':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(int)]),
          ) as BuiltMap<String, int>;
          result.ambiguous.replace(valueDes);
          break;
        case r'skipped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.skipped.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HistoryIndexSweep200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HistoryIndexSweep200ResponseBuilder();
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


