//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_response_providers_value.g.dart';

/// ContextResponseProvidersValue
///
/// Properties:
/// * [ms] 
/// * [count] 
/// * [error] 
/// * [timedOut] 
/// * [redacted] 
@BuiltValue()
abstract class ContextResponseProvidersValue implements Built<ContextResponseProvidersValue, ContextResponseProvidersValueBuilder> {
  @BuiltValueField(wireName: r'ms')
  num? get ms;

  @BuiltValueField(wireName: r'count')
  int? get count;

  @BuiltValueField(wireName: r'error')
  String? get error;

  @BuiltValueField(wireName: r'timedOut')
  bool? get timedOut;

  @BuiltValueField(wireName: r'redacted')
  bool? get redacted;

  ContextResponseProvidersValue._();

  factory ContextResponseProvidersValue([void updates(ContextResponseProvidersValueBuilder b)]) = _$ContextResponseProvidersValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextResponseProvidersValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextResponseProvidersValue> get serializer => _$ContextResponseProvidersValueSerializer();
}

class _$ContextResponseProvidersValueSerializer implements PrimitiveSerializer<ContextResponseProvidersValue> {
  @override
  final Iterable<Type> types = const [ContextResponseProvidersValue, _$ContextResponseProvidersValue];

  @override
  final String wireName = r'ContextResponseProvidersValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextResponseProvidersValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.ms != null) {
      yield r'ms';
      yield serializers.serialize(
        object.ms,
        specifiedType: const FullType(num),
      );
    }
    if (object.count != null) {
      yield r'count';
      yield serializers.serialize(
        object.count,
        specifiedType: const FullType(int),
      );
    }
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType(String),
      );
    }
    if (object.timedOut != null) {
      yield r'timedOut';
      yield serializers.serialize(
        object.timedOut,
        specifiedType: const FullType(bool),
      );
    }
    if (object.redacted != null) {
      yield r'redacted';
      yield serializers.serialize(
        object.redacted,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextResponseProvidersValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextResponseProvidersValueBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.ms = valueDes;
          break;
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.count = valueDes;
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
          break;
        case r'timedOut':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.timedOut = valueDes;
          break;
        case r'redacted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.redacted = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextResponseProvidersValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextResponseProvidersValueBuilder();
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


