//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/dictation_edit_decision.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dictation_edit_response.g.dart';

/// DictationEditResponse
///
/// Properties:
/// * [decision] 
/// * [confidence] - The model's probability for the kind; an instruction under 0.9 is already answered as text.
/// * [heard] - When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6.
/// * [heardConfidence] - How likely `heard` was. Since gateway 0.173.6.
/// * [ms] 
/// * [model] 
/// * [state] - The engine's state: ready, loading, downloading, error or off.
@BuiltValue()
abstract class DictationEditResponse implements Built<DictationEditResponse, DictationEditResponseBuilder> {
  @BuiltValueField(wireName: r'decision')
  DictationEditDecision get decision;

  /// The model's probability for the kind; an instruction under 0.9 is already answered as text.
  @BuiltValueField(wireName: r'confidence')
  num get confidence;

  /// When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6.
  @BuiltValueField(wireName: r'heard')
  String? get heard;

  /// How likely `heard` was. Since gateway 0.173.6.
  @BuiltValueField(wireName: r'heardConfidence')
  num? get heardConfidence;

  @BuiltValueField(wireName: r'ms')
  num? get ms;

  @BuiltValueField(wireName: r'model')
  String? get model;

  /// The engine's state: ready, loading, downloading, error or off.
  @BuiltValueField(wireName: r'state')
  String get state;

  DictationEditResponse._();

  factory DictationEditResponse([void updates(DictationEditResponseBuilder b)]) = _$DictationEditResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DictationEditResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DictationEditResponse> get serializer => _$DictationEditResponseSerializer();
}

class _$DictationEditResponseSerializer implements PrimitiveSerializer<DictationEditResponse> {
  @override
  final Iterable<Type> types = const [DictationEditResponse, _$DictationEditResponse];

  @override
  final String wireName = r'DictationEditResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DictationEditResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'decision';
    yield serializers.serialize(
      object.decision,
      specifiedType: const FullType(DictationEditDecision),
    );
    yield r'confidence';
    yield serializers.serialize(
      object.confidence,
      specifiedType: const FullType(num),
    );
    if (object.heard != null) {
      yield r'heard';
      yield serializers.serialize(
        object.heard,
        specifiedType: const FullType(String),
      );
    }
    if (object.heardConfidence != null) {
      yield r'heardConfidence';
      yield serializers.serialize(
        object.heardConfidence,
        specifiedType: const FullType(num),
      );
    }
    if (object.ms != null) {
      yield r'ms';
      yield serializers.serialize(
        object.ms,
        specifiedType: const FullType(num),
      );
    }
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DictationEditResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DictationEditResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'decision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DictationEditDecision),
          ) as DictationEditDecision;
          result.decision.replace(valueDes);
          break;
        case r'confidence':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.confidence = valueDes;
          break;
        case r'heard':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.heard = valueDes;
          break;
        case r'heardConfidence':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.heardConfidence = valueDes;
          break;
        case r'ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.ms = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.state = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DictationEditResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DictationEditResponseBuilder();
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


