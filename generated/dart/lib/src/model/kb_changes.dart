//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_changes_answers.dart';
import 'package:chatpanel/src/model/kb_changes_plan.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_changes_schema.dart';
import 'package:chatpanel/src/model/kb_changes_documents_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes.g.dart';

/// KbChanges
///
/// Properties:
/// * [documents] 
/// * [gone] - Documents that do not hold now, or were taken out of the base.
/// * [plan] 
/// * [schema] 
/// * [answers] 
@BuiltValue()
abstract class KbChanges implements Built<KbChanges, KbChangesBuilder> {
  @BuiltValueField(wireName: r'documents')
  BuiltList<KbChangesDocumentsInner> get documents;

  /// Documents that do not hold now, or were taken out of the base.
  @BuiltValueField(wireName: r'gone')
  BuiltList<String> get gone;

  @BuiltValueField(wireName: r'plan')
  KbChangesPlan? get plan;

  @BuiltValueField(wireName: r'schema')
  KbChangesSchema? get schema;

  @BuiltValueField(wireName: r'answers')
  KbChangesAnswers? get answers;

  KbChanges._();

  factory KbChanges([void updates(KbChangesBuilder b)]) = _$KbChanges;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChanges> get serializer => _$KbChangesSerializer();
}

class _$KbChangesSerializer implements PrimitiveSerializer<KbChanges> {
  @override
  final Iterable<Type> types = const [KbChanges, _$KbChanges];

  @override
  final String wireName = r'KbChanges';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChanges object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'documents';
    yield serializers.serialize(
      object.documents,
      specifiedType: const FullType(BuiltList, [FullType(KbChangesDocumentsInner)]),
    );
    yield r'gone';
    yield serializers.serialize(
      object.gone,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.plan != null) {
      yield r'plan';
      yield serializers.serialize(
        object.plan,
        specifiedType: const FullType(KbChangesPlan),
      );
    }
    if (object.schema != null) {
      yield r'schema';
      yield serializers.serialize(
        object.schema,
        specifiedType: const FullType(KbChangesSchema),
      );
    }
    if (object.answers != null) {
      yield r'answers';
      yield serializers.serialize(
        object.answers,
        specifiedType: const FullType(KbChangesAnswers),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChanges object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'documents':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(KbChangesDocumentsInner)]),
          ) as BuiltList<KbChangesDocumentsInner>;
          result.documents.replace(valueDes);
          break;
        case r'gone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.gone.replace(valueDes);
          break;
        case r'plan':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbChangesPlan),
          ) as KbChangesPlan?;
          if (valueDes == null) continue;
          result.plan.replace(valueDes);
          break;
        case r'schema':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbChangesSchema),
          ) as KbChangesSchema?;
          if (valueDes == null) continue;
          result.schema.replace(valueDes);
          break;
        case r'answers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbChangesAnswers),
          ) as KbChangesAnswers?;
          if (valueDes == null) continue;
          result.answers.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChanges deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesBuilder();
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


