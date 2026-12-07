//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dictation_edit_request.g.dart';

/// DictationEditRequest
///
/// Properties:
/// * [utterance] - One finished utterance from speech-to-text, as heard (up to 2,000 characters).
/// * [text] - What this dictation wrote so far; only its last 4,000 characters are read.
@BuiltValue()
abstract class DictationEditRequest implements Built<DictationEditRequest, DictationEditRequestBuilder> {
  /// One finished utterance from speech-to-text, as heard (up to 2,000 characters).
  @BuiltValueField(wireName: r'utterance')
  String get utterance;

  /// What this dictation wrote so far; only its last 4,000 characters are read.
  @BuiltValueField(wireName: r'text')
  String? get text;

  DictationEditRequest._();

  factory DictationEditRequest([void updates(DictationEditRequestBuilder b)]) = _$DictationEditRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DictationEditRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DictationEditRequest> get serializer => _$DictationEditRequestSerializer();
}

class _$DictationEditRequestSerializer implements PrimitiveSerializer<DictationEditRequest> {
  @override
  final Iterable<Type> types = const [DictationEditRequest, _$DictationEditRequest];

  @override
  final String wireName = r'DictationEditRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DictationEditRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'utterance';
    yield serializers.serialize(
      object.utterance,
      specifiedType: const FullType(String),
    );
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DictationEditRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DictationEditRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'utterance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.utterance = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DictationEditRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DictationEditRequestBuilder();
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


