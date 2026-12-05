//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'context_ref.g.dart';

/// ContextRef
///
/// Properties:
/// * [key] - `<type>:<id>`.
/// * [type] 
/// * [id] 
/// * [name] 
/// * [provider] 
/// * [noAccess] - Overrides the context's choice for this ref.
/// * [locked] - The caller cannot open it in its own system; only its name is shown.
/// * [at] 
@BuiltValue()
abstract class ContextRef implements Built<ContextRef, ContextRefBuilder> {
  /// `<type>:<id>`.
  @BuiltValueField(wireName: r'key')
  String get key;

  @BuiltValueField(wireName: r'type')
  ContextRefTypeEnum get type;
  // enum typeEnum {  kb,  folder,  gw,  bedrock,  copilot-space,  vector-store,  file-search-store,  notebook,  mcp-resource,  };

  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'provider')
  String? get provider;

  /// Overrides the context's choice for this ref.
  @BuiltValueField(wireName: r'noAccess')
  ContextRefNoAccessEnum? get noAccess;
  // enum noAccessEnum {  locked,  hidden,  };

  /// The caller cannot open it in its own system; only its name is shown.
  @BuiltValueField(wireName: r'locked')
  bool? get locked;

  @BuiltValueField(wireName: r'at')
  int? get at;

  ContextRef._();

  factory ContextRef([void updates(ContextRefBuilder b)]) = _$ContextRef;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextRefBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextRef> get serializer => _$ContextRefSerializer();
}

class _$ContextRefSerializer implements PrimitiveSerializer<ContextRef> {
  @override
  final Iterable<Type> types = const [ContextRef, _$ContextRef];

  @override
  final String wireName = r'ContextRef';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextRef object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'key';
    yield serializers.serialize(
      object.key,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(ContextRefTypeEnum),
    );
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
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
    if (object.provider != null) {
      yield r'provider';
      yield serializers.serialize(
        object.provider,
        specifiedType: const FullType(String),
      );
    }
    if (object.noAccess != null) {
      yield r'noAccess';
      yield serializers.serialize(
        object.noAccess,
        specifiedType: const FullType(ContextRefNoAccessEnum),
      );
    }
    if (object.locked != null) {
      yield r'locked';
      yield serializers.serialize(
        object.locked,
        specifiedType: const FullType(bool),
      );
    }
    if (object.at != null) {
      yield r'at';
      yield serializers.serialize(
        object.at,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextRef object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ContextRefBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.key = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ContextRefTypeEnum),
          ) as ContextRefTypeEnum;
          result.type = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'provider':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.provider = valueDes;
          break;
        case r'noAccess':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ContextRefNoAccessEnum),
          ) as ContextRefNoAccessEnum?;
          if (valueDes == null) continue;
          result.noAccess = valueDes;
          break;
        case r'locked':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.locked = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.at = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ContextRef deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextRefBuilder();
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


class ContextRefTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'kb')
  static const ContextRefTypeEnum kb = _$contextRefTypeEnum_kb;
  @BuiltValueEnumConst(wireName: r'folder')
  static const ContextRefTypeEnum folder = _$contextRefTypeEnum_folder;
  @BuiltValueEnumConst(wireName: r'gw')
  static const ContextRefTypeEnum gw = _$contextRefTypeEnum_gw;
  @BuiltValueEnumConst(wireName: r'bedrock')
  static const ContextRefTypeEnum bedrock = _$contextRefTypeEnum_bedrock;
  @BuiltValueEnumConst(wireName: r'copilot-space')
  static const ContextRefTypeEnum copilotSpace = _$contextRefTypeEnum_copilotSpace;
  @BuiltValueEnumConst(wireName: r'vector-store')
  static const ContextRefTypeEnum vectorStore = _$contextRefTypeEnum_vectorStore;
  @BuiltValueEnumConst(wireName: r'file-search-store')
  static const ContextRefTypeEnum fileSearchStore = _$contextRefTypeEnum_fileSearchStore;
  @BuiltValueEnumConst(wireName: r'notebook')
  static const ContextRefTypeEnum notebook = _$contextRefTypeEnum_notebook;
  @BuiltValueEnumConst(wireName: r'mcp-resource')
  static const ContextRefTypeEnum mcpResource = _$contextRefTypeEnum_mcpResource;

  static Serializer<ContextRefTypeEnum> get serializer => _$contextRefTypeEnumSerializer;

  const ContextRefTypeEnum._(String name): super(name);

  static BuiltSet<ContextRefTypeEnum> get values => _$contextRefTypeEnumValues;
  static ContextRefTypeEnum valueOf(String name) => _$contextRefTypeEnumValueOf(name);
}

/// Overrides the context's choice for this ref.
class ContextRefNoAccessEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'locked')
  static const ContextRefNoAccessEnum locked = _$contextRefNoAccessEnum_locked;
  @BuiltValueEnumConst(wireName: r'hidden')
  static const ContextRefNoAccessEnum hidden = _$contextRefNoAccessEnum_hidden;

  static Serializer<ContextRefNoAccessEnum> get serializer => _$contextRefNoAccessEnumSerializer;

  const ContextRefNoAccessEnum._(String name): super(name);

  static BuiltSet<ContextRefNoAccessEnum> get values => _$contextRefNoAccessEnumValues;
  static ContextRefNoAccessEnum valueOf(String name) => _$contextRefNoAccessEnumValueOf(name);
}

