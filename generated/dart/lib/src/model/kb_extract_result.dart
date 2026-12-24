//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_extract_cite.dart';
import 'package:chatpanel/src/model/kb_need.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_extract_result_trace.dart';
import 'package:chatpanel/src/model/kb_extract_result_cases_inner.dart';
import 'package:chatpanel/src/model/kb_extract_value.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_result.g.dart';

/// KbExtractResult
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [state] - `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+).
/// * [values] 
/// * [rules] - For a number: what the documents state in words in its place, each quoted and cited; `value` is those words.
/// * [rejected] 
/// * [passages] 
/// * [error] 
/// * [sameAs] - Answered by this field's lookup.
/// * [needs] 
/// * [cases] - With `cases` asked: each by its state. `general`: no value of its own, and one that is limited to no case.
/// * [more] - Its passages or its time ran out while they were still giving values: there may be more than these.
/// * [trace] 
@BuiltValue()
abstract class KbExtractResult implements Built<KbExtractResult, KbExtractResultBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  /// `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+).
  @BuiltValueField(wireName: r'state')
  KbExtractResultStateEnum get state;
  // enum stateEnum {  found,  conflict,  rule,  not_stated,  no_evidence,  not_reached,  error,  evidence,  weak,  };

  @BuiltValueField(wireName: r'values')
  BuiltList<KbExtractValue> get values;

  /// For a number: what the documents state in words in its place, each quoted and cited; `value` is those words.
  @BuiltValueField(wireName: r'rules')
  BuiltList<KbExtractValue>? get rules;

  @BuiltValueField(wireName: r'rejected')
  BuiltList<KbExtractValue> get rejected;

  @BuiltValueField(wireName: r'passages')
  BuiltList<KbExtractCite> get passages;

  @BuiltValueField(wireName: r'error')
  String? get error;

  /// Answered by this field's lookup.
  @BuiltValueField(wireName: r'sameAs')
  String? get sameAs;

  @BuiltValueField(wireName: r'needs')
  BuiltList<KbNeed>? get needs;

  /// With `cases` asked: each by its state. `general`: no value of its own, and one that is limited to no case.
  @BuiltValueField(wireName: r'cases')
  BuiltList<KbExtractResultCasesInner>? get cases;

  /// Its passages or its time ran out while they were still giving values: there may be more than these.
  @BuiltValueField(wireName: r'more')
  bool? get more;

  @BuiltValueField(wireName: r'trace')
  KbExtractResultTrace get trace;

  KbExtractResult._();

  factory KbExtractResult([void updates(KbExtractResultBuilder b)]) = _$KbExtractResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractResult> get serializer => _$KbExtractResultSerializer();
}

class _$KbExtractResultSerializer implements PrimitiveSerializer<KbExtractResult> {
  @override
  final Iterable<Type> types = const [KbExtractResult, _$KbExtractResult];

  @override
  final String wireName = r'KbExtractResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(KbExtractResultStateEnum),
    );
    yield r'values';
    yield serializers.serialize(
      object.values,
      specifiedType: const FullType(BuiltList, [FullType(KbExtractValue)]),
    );
    if (object.rules != null) {
      yield r'rules';
      yield serializers.serialize(
        object.rules,
        specifiedType: const FullType(BuiltList, [FullType(KbExtractValue)]),
      );
    }
    yield r'rejected';
    yield serializers.serialize(
      object.rejected,
      specifiedType: const FullType(BuiltList, [FullType(KbExtractValue)]),
    );
    yield r'passages';
    yield serializers.serialize(
      object.passages,
      specifiedType: const FullType(BuiltList, [FullType(KbExtractCite)]),
    );
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType(String),
      );
    }
    if (object.sameAs != null) {
      yield r'sameAs';
      yield serializers.serialize(
        object.sameAs,
        specifiedType: const FullType(String),
      );
    }
    if (object.needs != null) {
      yield r'needs';
      yield serializers.serialize(
        object.needs,
        specifiedType: const FullType(BuiltList, [FullType(KbNeed)]),
      );
    }
    if (object.cases != null) {
      yield r'cases';
      yield serializers.serialize(
        object.cases,
        specifiedType: const FullType(BuiltList, [FullType(KbExtractResultCasesInner)]),
      );
    }
    if (object.more != null) {
      yield r'more';
      yield serializers.serialize(
        object.more,
        specifiedType: const FullType(bool),
      );
    }
    yield r'trace';
    yield serializers.serialize(
      object.trace,
      specifiedType: const FullType(KbExtractResultTrace),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractResultBuilder result,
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
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbExtractResultStateEnum),
          ) as KbExtractResultStateEnum;
          result.state = valueDes;
          break;
        case r'values':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbExtractValue)]),
          ) as BuiltList<KbExtractValue>;
          result.values.replace(valueDes);
          break;
        case r'rules':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbExtractValue)]),
          ) as BuiltList<KbExtractValue>?;
          if (valueDes == null) continue;
          result.rules.replace(valueDes);
          break;
        case r'rejected':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbExtractValue)]),
          ) as BuiltList<KbExtractValue>;
          result.rejected.replace(valueDes);
          break;
        case r'passages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbExtractCite)]),
          ) as BuiltList<KbExtractCite>;
          result.passages.replace(valueDes);
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
          break;
        case r'sameAs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sameAs = valueDes;
          break;
        case r'needs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbNeed)]),
          ) as BuiltList<KbNeed>?;
          if (valueDes == null) continue;
          result.needs.replace(valueDes);
          break;
        case r'cases':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbExtractResultCasesInner)]),
          ) as BuiltList<KbExtractResultCasesInner>?;
          if (valueDes == null) continue;
          result.cases.replace(valueDes);
          break;
        case r'more':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.more = valueDes;
          break;
        case r'trace':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbExtractResultTrace),
          ) as KbExtractResultTrace;
          result.trace.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractResultBuilder();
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


/// `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+).
class KbExtractResultStateEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'found')
  static const KbExtractResultStateEnum found = _$kbExtractResultStateEnum_found;
  @BuiltValueEnumConst(wireName: r'conflict')
  static const KbExtractResultStateEnum conflict = _$kbExtractResultStateEnum_conflict;
  @BuiltValueEnumConst(wireName: r'rule')
  static const KbExtractResultStateEnum rule = _$kbExtractResultStateEnum_rule;
  @BuiltValueEnumConst(wireName: r'not_stated')
  static const KbExtractResultStateEnum notStated = _$kbExtractResultStateEnum_notStated;
  @BuiltValueEnumConst(wireName: r'no_evidence')
  static const KbExtractResultStateEnum noEvidence = _$kbExtractResultStateEnum_noEvidence;
  @BuiltValueEnumConst(wireName: r'not_reached')
  static const KbExtractResultStateEnum notReached = _$kbExtractResultStateEnum_notReached;
  @BuiltValueEnumConst(wireName: r'error')
  static const KbExtractResultStateEnum error = _$kbExtractResultStateEnum_error;
  @BuiltValueEnumConst(wireName: r'evidence')
  static const KbExtractResultStateEnum evidence = _$kbExtractResultStateEnum_evidence;
  @BuiltValueEnumConst(wireName: r'weak')
  static const KbExtractResultStateEnum weak = _$kbExtractResultStateEnum_weak;

  static Serializer<KbExtractResultStateEnum> get serializer => _$kbExtractResultStateEnumSerializer;

  const KbExtractResultStateEnum._(String name): super(name);

  static BuiltSet<KbExtractResultStateEnum> get values => _$kbExtractResultStateEnumValues;
  static KbExtractResultStateEnum valueOf(String name) => _$kbExtractResultStateEnumValueOf(name);
}

