//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dictation_edit_decision.g.dart';

/// DictationEditDecision
///
/// Properties:
/// * [kind] 
/// * [scope] - scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode.
/// * [text] - replace: the new words, as the utterance spells them.
/// * [find] - change: the written words to swap.
/// * [to] - change: what they become.
/// * [speaker] - rename_speaker: the label, e.g. 'Speaker 3'.
/// * [name] - rename_speaker: who that speaker is.
/// * [language] - language: an ISO 639-1 code.
@BuiltValue()
abstract class DictationEditDecision implements Built<DictationEditDecision, DictationEditDecisionBuilder> {
  @BuiltValueField(wireName: r'kind')
  DictationEditDecisionKindEnum get kind;
  // enum kindEnum {  text,  scratch,  replace,  change,  rename_speaker,  language,  transform,  transform_stop,  };

  /// scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode.
  @BuiltValueField(wireName: r'scope')
  DictationEditDecisionScopeEnum? get scope;
  // enum scopeEnum {  last_sentence,  last_paragraph,  all,  from_now_on,  };

  /// replace: the new words, as the utterance spells them.
  @BuiltValueField(wireName: r'text')
  String? get text;

  /// change: the written words to swap.
  @BuiltValueField(wireName: r'find')
  String? get find;

  /// change: what they become.
  @BuiltValueField(wireName: r'to')
  String? get to;

  /// rename_speaker: the label, e.g. 'Speaker 3'.
  @BuiltValueField(wireName: r'speaker')
  String? get speaker;

  /// rename_speaker: who that speaker is.
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// language: an ISO 639-1 code.
  @BuiltValueField(wireName: r'language')
  String? get language;

  DictationEditDecision._();

  factory DictationEditDecision([void updates(DictationEditDecisionBuilder b)]) = _$DictationEditDecision;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DictationEditDecisionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DictationEditDecision> get serializer => _$DictationEditDecisionSerializer();
}

class _$DictationEditDecisionSerializer implements PrimitiveSerializer<DictationEditDecision> {
  @override
  final Iterable<Type> types = const [DictationEditDecision, _$DictationEditDecision];

  @override
  final String wireName = r'DictationEditDecision';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DictationEditDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(DictationEditDecisionKindEnum),
    );
    if (object.scope != null) {
      yield r'scope';
      yield serializers.serialize(
        object.scope,
        specifiedType: const FullType(DictationEditDecisionScopeEnum),
      );
    }
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType(String),
      );
    }
    if (object.find != null) {
      yield r'find';
      yield serializers.serialize(
        object.find,
        specifiedType: const FullType(String),
      );
    }
    if (object.to != null) {
      yield r'to';
      yield serializers.serialize(
        object.to,
        specifiedType: const FullType(String),
      );
    }
    if (object.speaker != null) {
      yield r'speaker';
      yield serializers.serialize(
        object.speaker,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.language != null) {
      yield r'language';
      yield serializers.serialize(
        object.language,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DictationEditDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DictationEditDecisionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DictationEditDecisionKindEnum),
          ) as DictationEditDecisionKindEnum;
          result.kind = valueDes;
          break;
        case r'scope':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DictationEditDecisionScopeEnum),
          ) as DictationEditDecisionScopeEnum?;
          if (valueDes == null) continue;
          result.scope = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        case r'find':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.find = valueDes;
          break;
        case r'to':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.to = valueDes;
          break;
        case r'speaker':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.speaker = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'language':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.language = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DictationEditDecision deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DictationEditDecisionBuilder();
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


class DictationEditDecisionKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'text')
  static const DictationEditDecisionKindEnum text = _$dictationEditDecisionKindEnum_text;
  @BuiltValueEnumConst(wireName: r'scratch')
  static const DictationEditDecisionKindEnum scratch = _$dictationEditDecisionKindEnum_scratch;
  @BuiltValueEnumConst(wireName: r'replace')
  static const DictationEditDecisionKindEnum replace = _$dictationEditDecisionKindEnum_replace;
  @BuiltValueEnumConst(wireName: r'change')
  static const DictationEditDecisionKindEnum change = _$dictationEditDecisionKindEnum_change;
  @BuiltValueEnumConst(wireName: r'rename_speaker')
  static const DictationEditDecisionKindEnum renameSpeaker = _$dictationEditDecisionKindEnum_renameSpeaker;
  @BuiltValueEnumConst(wireName: r'language')
  static const DictationEditDecisionKindEnum language = _$dictationEditDecisionKindEnum_language;
  @BuiltValueEnumConst(wireName: r'transform')
  static const DictationEditDecisionKindEnum transform = _$dictationEditDecisionKindEnum_transform;
  @BuiltValueEnumConst(wireName: r'transform_stop')
  static const DictationEditDecisionKindEnum transformStop = _$dictationEditDecisionKindEnum_transformStop;

  static Serializer<DictationEditDecisionKindEnum> get serializer => _$dictationEditDecisionKindEnumSerializer;

  const DictationEditDecisionKindEnum._(String name): super(name);

  static BuiltSet<DictationEditDecisionKindEnum> get values => _$dictationEditDecisionKindEnumValues;
  static DictationEditDecisionKindEnum valueOf(String name) => _$dictationEditDecisionKindEnumValueOf(name);
}

/// scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode.
class DictationEditDecisionScopeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'last_sentence')
  static const DictationEditDecisionScopeEnum lastSentence = _$dictationEditDecisionScopeEnum_lastSentence;
  @BuiltValueEnumConst(wireName: r'last_paragraph')
  static const DictationEditDecisionScopeEnum lastParagraph = _$dictationEditDecisionScopeEnum_lastParagraph;
  @BuiltValueEnumConst(wireName: r'all')
  static const DictationEditDecisionScopeEnum all = _$dictationEditDecisionScopeEnum_all;
  @BuiltValueEnumConst(wireName: r'from_now_on')
  static const DictationEditDecisionScopeEnum fromNowOn = _$dictationEditDecisionScopeEnum_fromNowOn;

  static Serializer<DictationEditDecisionScopeEnum> get serializer => _$dictationEditDecisionScopeEnumSerializer;

  const DictationEditDecisionScopeEnum._(String name): super(name);

  static BuiltSet<DictationEditDecisionScopeEnum> get values => _$dictationEditDecisionScopeEnumValues;
  static DictationEditDecisionScopeEnum valueOf(String name) => _$dictationEditDecisionScopeEnumValueOf(name);
}

