//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/runtime_plugins_engines_inner.dart';
import 'package:chatpanel/src/model/runtime_plugins_refused_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'runtime_plugins.g.dart';

/// RuntimePlugins
///
/// Properties:
/// * [ok] 
/// * [engines] 
/// * [refused] 
@BuiltValue()
abstract class RuntimePlugins implements Built<RuntimePlugins, RuntimePluginsBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool? get ok;

  @BuiltValueField(wireName: r'engines')
  BuiltList<RuntimePluginsEnginesInner>? get engines;

  @BuiltValueField(wireName: r'refused')
  BuiltList<RuntimePluginsRefusedInner>? get refused;

  RuntimePlugins._();

  factory RuntimePlugins([void updates(RuntimePluginsBuilder b)]) = _$RuntimePlugins;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuntimePluginsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuntimePlugins> get serializer => _$RuntimePluginsSerializer();
}

class _$RuntimePluginsSerializer implements PrimitiveSerializer<RuntimePlugins> {
  @override
  final Iterable<Type> types = const [RuntimePlugins, _$RuntimePlugins];

  @override
  final String wireName = r'RuntimePlugins';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuntimePlugins object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.ok != null) {
      yield r'ok';
      yield serializers.serialize(
        object.ok,
        specifiedType: const FullType(bool),
      );
    }
    if (object.engines != null) {
      yield r'engines';
      yield serializers.serialize(
        object.engines,
        specifiedType: const FullType(BuiltList, [FullType(RuntimePluginsEnginesInner)]),
      );
    }
    if (object.refused != null) {
      yield r'refused';
      yield serializers.serialize(
        object.refused,
        specifiedType: const FullType(BuiltList, [FullType(RuntimePluginsRefusedInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RuntimePlugins object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuntimePluginsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.ok = valueDes;
          break;
        case r'engines':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RuntimePluginsEnginesInner)]),
          ) as BuiltList<RuntimePluginsEnginesInner>?;
          if (valueDes == null) continue;
          result.engines.replace(valueDes);
          break;
        case r'refused':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RuntimePluginsRefusedInner)]),
          ) as BuiltList<RuntimePluginsRefusedInner>?;
          if (valueDes == null) continue;
          result.refused.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RuntimePlugins deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuntimePluginsBuilder();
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


