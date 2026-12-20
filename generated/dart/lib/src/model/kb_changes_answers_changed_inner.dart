//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_extract_value.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_changes_answers_changed_inner.g.dart';

/// KbChangesAnswersChangedInner
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [added] 
/// * [removed] 
@BuiltValue()
abstract class KbChangesAnswersChangedInner implements Built<KbChangesAnswersChangedInner, KbChangesAnswersChangedInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'added')
  BuiltList<KbExtractValue>? get added;

  @BuiltValueField(wireName: r'removed')
  BuiltList<KbExtractValue>? get removed;

  KbChangesAnswersChangedInner._();

  factory KbChangesAnswersChangedInner([void updates(KbChangesAnswersChangedInnerBuilder b)]) = _$KbChangesAnswersChangedInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbChangesAnswersChangedInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbChangesAnswersChangedInner> get serializer => _$KbChangesAnswersChangedInnerSerializer();
}

class _$KbChangesAnswersChangedInnerSerializer implements PrimitiveSerializer<KbChangesAnswersChangedInner> {
  @override
  final Iterable<Type> types = const [KbChangesAnswersChangedInner, _$KbChangesAnswersChangedInner];

  @override
  final String wireName = r'KbChangesAnswersChangedInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbChangesAnswersChangedInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.added != null) {
      yield r'added';
      yield serializers.serialize(
        object.added,
        specifiedType: const FullType(BuiltList, [FullType(KbExtractValue)]),
      );
    }
    if (object.removed != null) {
      yield r'removed';
      yield serializers.serialize(
        object.removed,
        specifiedType: const FullType(BuiltList, [FullType(KbExtractValue)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbChangesAnswersChangedInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbChangesAnswersChangedInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'added':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbExtractValue)]),
          ) as BuiltList<KbExtractValue>?;
          if (valueDes == null) continue;
          result.added.replace(valueDes);
          break;
        case r'removed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbExtractValue)]),
          ) as BuiltList<KbExtractValue>?;
          if (valueDes == null) continue;
          result.removed.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbChangesAnswersChangedInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbChangesAnswersChangedInnerBuilder();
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


