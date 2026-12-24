//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_result_cases_inner.g.dart';

/// KbExtractResultCasesInner
///
/// Properties:
/// * [case_] 
/// * [state] 
/// * [passages] - With no `model`: the passages that name this case and answer the field. Empty with `general`: only rules for all cases were found.
@BuiltValue()
abstract class KbExtractResultCasesInner implements Built<KbExtractResultCasesInner, KbExtractResultCasesInnerBuilder> {
  @BuiltValueField(wireName: r'case')
  String get case_;

  @BuiltValueField(wireName: r'state')
  KbExtractResultCasesInnerStateEnum get state;
  // enum stateEnum {  found,  general,  rule,  not_stated,  not_reached,  error,  evidence,  weak,  no_evidence,  };

  /// With no `model`: the passages that name this case and answer the field. Empty with `general`: only rules for all cases were found.
  @BuiltValueField(wireName: r'passages')
  BuiltList<String>? get passages;

  KbExtractResultCasesInner._();

  factory KbExtractResultCasesInner([void updates(KbExtractResultCasesInnerBuilder b)]) = _$KbExtractResultCasesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractResultCasesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractResultCasesInner> get serializer => _$KbExtractResultCasesInnerSerializer();
}

class _$KbExtractResultCasesInnerSerializer implements PrimitiveSerializer<KbExtractResultCasesInner> {
  @override
  final Iterable<Type> types = const [KbExtractResultCasesInner, _$KbExtractResultCasesInner];

  @override
  final String wireName = r'KbExtractResultCasesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractResultCasesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'case';
    yield serializers.serialize(
      object.case_,
      specifiedType: const FullType(String),
    );
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(KbExtractResultCasesInnerStateEnum),
    );
    if (object.passages != null) {
      yield r'passages';
      yield serializers.serialize(
        object.passages,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractResultCasesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractResultCasesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'case':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.case_ = valueDes;
          break;
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(KbExtractResultCasesInnerStateEnum),
          ) as KbExtractResultCasesInnerStateEnum;
          result.state = valueDes;
          break;
        case r'passages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.passages.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractResultCasesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractResultCasesInnerBuilder();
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


class KbExtractResultCasesInnerStateEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'found')
  static const KbExtractResultCasesInnerStateEnum found = _$kbExtractResultCasesInnerStateEnum_found;
  @BuiltValueEnumConst(wireName: r'general')
  static const KbExtractResultCasesInnerStateEnum general = _$kbExtractResultCasesInnerStateEnum_general;
  @BuiltValueEnumConst(wireName: r'rule')
  static const KbExtractResultCasesInnerStateEnum rule = _$kbExtractResultCasesInnerStateEnum_rule;
  @BuiltValueEnumConst(wireName: r'not_stated')
  static const KbExtractResultCasesInnerStateEnum notStated = _$kbExtractResultCasesInnerStateEnum_notStated;
  @BuiltValueEnumConst(wireName: r'not_reached')
  static const KbExtractResultCasesInnerStateEnum notReached = _$kbExtractResultCasesInnerStateEnum_notReached;
  @BuiltValueEnumConst(wireName: r'error')
  static const KbExtractResultCasesInnerStateEnum error = _$kbExtractResultCasesInnerStateEnum_error;
  @BuiltValueEnumConst(wireName: r'evidence')
  static const KbExtractResultCasesInnerStateEnum evidence = _$kbExtractResultCasesInnerStateEnum_evidence;
  @BuiltValueEnumConst(wireName: r'weak')
  static const KbExtractResultCasesInnerStateEnum weak = _$kbExtractResultCasesInnerStateEnum_weak;
  @BuiltValueEnumConst(wireName: r'no_evidence')
  static const KbExtractResultCasesInnerStateEnum noEvidence = _$kbExtractResultCasesInnerStateEnum_noEvidence;

  static Serializer<KbExtractResultCasesInnerStateEnum> get serializer => _$kbExtractResultCasesInnerStateEnumSerializer;

  const KbExtractResultCasesInnerStateEnum._(String name): super(name);

  static BuiltSet<KbExtractResultCasesInnerStateEnum> get values => _$kbExtractResultCasesInnerStateEnumValues;
  static KbExtractResultCasesInnerStateEnum valueOf(String name) => _$kbExtractResultCasesInnerStateEnumValueOf(name);
}

