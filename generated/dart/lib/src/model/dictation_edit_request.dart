//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dictation_edit_request.g.dart';

/// DictationEditRequest
///
/// Properties:
/// * [utterance] - One finished utterance from speech-to-text, as heard (up to 2,000 characters).
/// * [text] - What this dictation wrote so far; only its last 4,000 characters are read.
/// * [session] - The speech session the utterance was heard on. When that session is kept (opened with `keep: true`), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept.
/// * [capture] - Where the utterance was said, for the kept record's typed text (events dictation-edit.js). Absent: dictation.
@BuiltValue()
abstract class DictationEditRequest implements Built<DictationEditRequest, DictationEditRequestBuilder> {
  /// One finished utterance from speech-to-text, as heard (up to 2,000 characters).
  @BuiltValueField(wireName: r'utterance')
  String get utterance;

  /// What this dictation wrote so far; only its last 4,000 characters are read.
  @BuiltValueField(wireName: r'text')
  String? get text;

  /// The speech session the utterance was heard on. When that session is kept (opened with `keep: true`), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept.
  @BuiltValueField(wireName: r'session')
  String? get session;

  /// Where the utterance was said, for the kept record's typed text (events dictation-edit.js). Absent: dictation.
  @BuiltValueField(wireName: r'capture')
  DictationEditRequestCaptureEnum? get capture;
  // enum captureEnum {  dictation,  room,  meeting,  };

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
    if (object.session != null) {
      yield r'session';
      yield serializers.serialize(
        object.session,
        specifiedType: const FullType(String),
      );
    }
    if (object.capture != null) {
      yield r'capture';
      yield serializers.serialize(
        object.capture,
        specifiedType: const FullType(DictationEditRequestCaptureEnum),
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
        case r'session':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.session = valueDes;
          break;
        case r'capture':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DictationEditRequestCaptureEnum),
          ) as DictationEditRequestCaptureEnum?;
          if (valueDes == null) continue;
          result.capture = valueDes;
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


/// Where the utterance was said, for the kept record's typed text (events dictation-edit.js). Absent: dictation.
class DictationEditRequestCaptureEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'dictation')
  static const DictationEditRequestCaptureEnum dictation = _$dictationEditRequestCaptureEnum_dictation;
  @BuiltValueEnumConst(wireName: r'room')
  static const DictationEditRequestCaptureEnum room = _$dictationEditRequestCaptureEnum_room;
  @BuiltValueEnumConst(wireName: r'meeting')
  static const DictationEditRequestCaptureEnum meeting = _$dictationEditRequestCaptureEnum_meeting;

  static Serializer<DictationEditRequestCaptureEnum> get serializer => _$dictationEditRequestCaptureEnumSerializer;

  const DictationEditRequestCaptureEnum._(String name): super(name);

  static BuiltSet<DictationEditRequestCaptureEnum> get values => _$dictationEditRequestCaptureEnumValues;
  static DictationEditRequestCaptureEnum valueOf(String name) => _$dictationEditRequestCaptureEnumValueOf(name);
}

