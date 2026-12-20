//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_changes_answers_changed_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes_answers.g.dart';

/// KbChangesAnswers
///
/// Properties:
/// * [same] 
/// * [changed] 
/// * [cases] - The same values, for cases worded differently.
/// * [unknown] - One run did not answer for it: nothing is known of a change.
@BuiltValue()
abstract class KbChangesAnswers implements Built<KbChangesAnswers, KbChangesAnswersBuilder> {
  @BuiltValueField(wireName: r'same')
  BuiltList<String>? get same;

  @BuiltValueField(wireName: r'changed')
  BuiltList<KbChangesAnswersChangedInner>? get changed;

  /// The same values, for cases worded differently.
  @BuiltValueField(wireName: r'cases')
  BuiltList<KbChangesAnswersChangedInner>? get cases;

  /// One run did not answer for it: nothing is known of a change.
  @BuiltValueField(wireName: r'unknown')
  BuiltList<String>? get unknown;

  KbChangesAnswers._();

  factory KbChangesAnswers([void updates(KbChangesAnswersBuilder b)]) = _$KbChangesAnswers;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesAnswersBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesAnswers> get serializer => _$KbChangesAnswersSerializer();
}

class _$KbChangesAnswersSerializer implements PrimitiveSerializer<KbChangesAnswers> {
  @override
  final Iterable<Type> types = const [KbChangesAnswers, _$KbChangesAnswers];

  @override
  final String wireName = r'KbChangesAnswers';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesAnswers object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.same != null) {
      yield r'same';
      yield serializers.serialize(
        object.same,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.changed != null) {
      yield r'changed';
      yield serializers.serialize(
        object.changed,
        specifiedType: const FullType(BuiltList, [FullType(KbChangesAnswersChangedInner)]),
      );
    }
    if (object.cases != null) {
      yield r'cases';
      yield serializers.serialize(
        object.cases,
        specifiedType: const FullType(BuiltList, [FullType(KbChangesAnswersChangedInner)]),
      );
    }
    if (object.unknown != null) {
      yield r'unknown';
      yield serializers.serialize(
        object.unknown,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesAnswers object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesAnswersBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'same':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.same.replace(valueDes);
          break;
        case r'changed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbChangesAnswersChangedInner)]),
          ) as BuiltList<KbChangesAnswersChangedInner>?;
          if (valueDes == null) continue;
          result.changed.replace(valueDes);
          break;
        case r'cases':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbChangesAnswersChangedInner)]),
          ) as BuiltList<KbChangesAnswersChangedInner>?;
          if (valueDes == null) continue;
          result.cases.replace(valueDes);
          break;
        case r'unknown':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.unknown.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChangesAnswers deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesAnswersBuilder();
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


