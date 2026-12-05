//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_access.g.dart';

/// Who may reach the context — shown to its owner and managers only (v2, 0.156.0).
///
/// Properties:
/// * [agents] - Agents that may find and use it, by name; null = none.
/// * [people] - A person's id or `group:<id>` → role.
/// * [noAccess] - What a viewer sees of a ref they cannot open in its own system.
@BuiltValue()
abstract class ContextAccess implements Built<ContextAccess, ContextAccessBuilder> {
  /// Agents that may find and use it, by name; null = none.
  @BuiltValueField(wireName: r'agents')
  BuiltList<String>? get agents;

  /// A person's id or `group:<id>` → role.
  @BuiltValueField(wireName: r'people')
  BuiltMap<String, ContextAccessPeopleEnum>? get people;
  // enum peopleEnum {  viewer,  editor,  manager,  };

  /// What a viewer sees of a ref they cannot open in its own system.
  @BuiltValueField(wireName: r'noAccess')
  ContextAccessNoAccessEnum? get noAccess;
  // enum noAccessEnum {  locked,  hidden,  };

  ContextAccess._();

  factory ContextAccess([void updates(ContextAccessBuilder b)]) = _$ContextAccess;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextAccessBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextAccess> get serializer => _$ContextAccessSerializer();
}

class _$ContextAccessSerializer implements PrimitiveSerializer<ContextAccess> {
  @override
  final Iterable<Type> types = const [ContextAccess, _$ContextAccess];

  @override
  final String wireName = r'ContextAccess';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextAccess object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.agents != null) {
      yield r'agents';
      yield serializers.serialize(
        object.agents,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.people != null) {
      yield r'people';
      yield serializers.serialize(
        object.people,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(ContextAccessPeopleEnum)]),
      );
    }
    if (object.noAccess != null) {
      yield r'noAccess';
      yield serializers.serialize(
        object.noAccess,
        specifiedType: const FullType(ContextAccessNoAccessEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextAccess object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextAccessBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'agents':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.agents.replace(valueDes);
          break;
        case r'people':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(ContextAccessPeopleEnum)]),
          ) as BuiltMap<String, ContextAccessPeopleEnum>?;
          if (valueDes == null) continue;
          result.people.replace(valueDes);
          break;
        case r'noAccess':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContextAccessNoAccessEnum),
          ) as ContextAccessNoAccessEnum?;
          if (valueDes == null) continue;
          result.noAccess = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextAccess deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextAccessBuilder();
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


class ContextAccessPeopleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'viewer')
  static const ContextAccessPeopleEnum viewer = _$contextAccessPeopleEnum_viewer;
  @BuiltValueEnumConst(wireName: r'editor')
  static const ContextAccessPeopleEnum editor = _$contextAccessPeopleEnum_editor;
  @BuiltValueEnumConst(wireName: r'manager')
  static const ContextAccessPeopleEnum manager = _$contextAccessPeopleEnum_manager;

  static Serializer<ContextAccessPeopleEnum> get serializer => _$contextAccessPeopleEnumSerializer;

  const ContextAccessPeopleEnum._(String name): super(name);

  static BuiltSet<ContextAccessPeopleEnum> get values => _$contextAccessPeopleEnumValues;
  static ContextAccessPeopleEnum valueOf(String name) => _$contextAccessPeopleEnumValueOf(name);
}

/// What a viewer sees of a ref they cannot open in its own system.
class ContextAccessNoAccessEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'locked')
  static const ContextAccessNoAccessEnum locked = _$contextAccessNoAccessEnum_locked;
  @BuiltValueEnumConst(wireName: r'hidden')
  static const ContextAccessNoAccessEnum hidden = _$contextAccessNoAccessEnum_hidden;

  static Serializer<ContextAccessNoAccessEnum> get serializer => _$contextAccessNoAccessEnumSerializer;

  const ContextAccessNoAccessEnum._(String name): super(name);

  static BuiltSet<ContextAccessNoAccessEnum> get values => _$contextAccessNoAccessEnumValues;
  static ContextAccessNoAccessEnum valueOf(String name) => _$contextAccessNoAccessEnumValueOf(name);
}

