//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/context_ref.dart';
import 'package:built_collection/built_collection.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'contexts_resources_request_add_inner.g.dart';

/// ContextsResourcesRequestAddInner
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
abstract class ContextsResourcesRequestAddInner implements Built<ContextsResourcesRequestAddInner, ContextsResourcesRequestAddInnerBuilder> {
  /// One Of [ContextRef], [String]
  OneOf get oneOf;

  ContextsResourcesRequestAddInner._();

  factory ContextsResourcesRequestAddInner([void updates(ContextsResourcesRequestAddInnerBuilder b)]) = _$ContextsResourcesRequestAddInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ContextsResourcesRequestAddInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ContextsResourcesRequestAddInner> get serializer => _$ContextsResourcesRequestAddInnerSerializer();
}

class _$ContextsResourcesRequestAddInnerSerializer implements PrimitiveSerializer<ContextsResourcesRequestAddInner> {
  @override
  final Iterable<Type> types = const [ContextsResourcesRequestAddInner, _$ContextsResourcesRequestAddInner];

  @override
  final String wireName = r'ContextsResourcesRequestAddInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ContextsResourcesRequestAddInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    ContextsResourcesRequestAddInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  ContextsResourcesRequestAddInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ContextsResourcesRequestAddInnerBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(String), FullType(ContextRef), ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}


class ContextsResourcesRequestAddInnerTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'kb')
  static const ContextsResourcesRequestAddInnerTypeEnum kb = _$contextsResourcesRequestAddInnerTypeEnum_kb;
  @BuiltValueEnumConst(wireName: r'folder')
  static const ContextsResourcesRequestAddInnerTypeEnum folder = _$contextsResourcesRequestAddInnerTypeEnum_folder;
  @BuiltValueEnumConst(wireName: r'gw')
  static const ContextsResourcesRequestAddInnerTypeEnum gw = _$contextsResourcesRequestAddInnerTypeEnum_gw;
  @BuiltValueEnumConst(wireName: r'bedrock')
  static const ContextsResourcesRequestAddInnerTypeEnum bedrock = _$contextsResourcesRequestAddInnerTypeEnum_bedrock;
  @BuiltValueEnumConst(wireName: r'copilot-space')
  static const ContextsResourcesRequestAddInnerTypeEnum copilotSpace = _$contextsResourcesRequestAddInnerTypeEnum_copilotSpace;
  @BuiltValueEnumConst(wireName: r'vector-store')
  static const ContextsResourcesRequestAddInnerTypeEnum vectorStore = _$contextsResourcesRequestAddInnerTypeEnum_vectorStore;
  @BuiltValueEnumConst(wireName: r'file-search-store')
  static const ContextsResourcesRequestAddInnerTypeEnum fileSearchStore = _$contextsResourcesRequestAddInnerTypeEnum_fileSearchStore;
  @BuiltValueEnumConst(wireName: r'notebook')
  static const ContextsResourcesRequestAddInnerTypeEnum notebook = _$contextsResourcesRequestAddInnerTypeEnum_notebook;
  @BuiltValueEnumConst(wireName: r'mcp-resource')
  static const ContextsResourcesRequestAddInnerTypeEnum mcpResource = _$contextsResourcesRequestAddInnerTypeEnum_mcpResource;

  static Serializer<ContextsResourcesRequestAddInnerTypeEnum> get serializer => _$contextsResourcesRequestAddInnerTypeEnumSerializer;

  const ContextsResourcesRequestAddInnerTypeEnum._(String name): super(name);

  static BuiltSet<ContextsResourcesRequestAddInnerTypeEnum> get values => _$contextsResourcesRequestAddInnerTypeEnumValues;
  static ContextsResourcesRequestAddInnerTypeEnum valueOf(String name) => _$contextsResourcesRequestAddInnerTypeEnumValueOf(name);
}

/// Overrides the context's choice for this ref.
class ContextsResourcesRequestAddInnerNoAccessEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'locked')
  static const ContextsResourcesRequestAddInnerNoAccessEnum locked = _$contextsResourcesRequestAddInnerNoAccessEnum_locked;
  @BuiltValueEnumConst(wireName: r'hidden')
  static const ContextsResourcesRequestAddInnerNoAccessEnum hidden = _$contextsResourcesRequestAddInnerNoAccessEnum_hidden;

  static Serializer<ContextsResourcesRequestAddInnerNoAccessEnum> get serializer => _$contextsResourcesRequestAddInnerNoAccessEnumSerializer;

  const ContextsResourcesRequestAddInnerNoAccessEnum._(String name): super(name);

  static BuiltSet<ContextsResourcesRequestAddInnerNoAccessEnum> get values => _$contextsResourcesRequestAddInnerNoAccessEnumValues;
  static ContextsResourcesRequestAddInnerNoAccessEnum valueOf(String name) => _$contextsResourcesRequestAddInnerNoAccessEnumValueOf(name);
}

