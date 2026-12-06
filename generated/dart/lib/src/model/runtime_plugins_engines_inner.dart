//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'runtime_plugins_engines_inner.g.dart';

/// RuntimePluginsEnginesInner
///
/// Properties:
/// * [id] 
/// * [label] 
/// * [kind] - local | remote for a manifest; local | container for a built-in.
/// * [builtin] 
/// * [source_] - shipped | own
/// * [provides] 
@BuiltValue()
abstract class RuntimePluginsEnginesInner implements Built<RuntimePluginsEnginesInner, RuntimePluginsEnginesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'label')
  String get label;

  /// local | remote for a manifest; local | container for a built-in.
  @BuiltValueField(wireName: r'kind')
  String get kind;

  @BuiltValueField(wireName: r'builtin')
  bool? get builtin;

  /// shipped | own
  @BuiltValueField(wireName: r'source')
  String? get source_;

  @BuiltValueField(wireName: r'provides')
  BuiltList<String>? get provides;

  RuntimePluginsEnginesInner._();

  factory RuntimePluginsEnginesInner([void updates(RuntimePluginsEnginesInnerBuilder b)]) = _$RuntimePluginsEnginesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuntimePluginsEnginesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuntimePluginsEnginesInner> get serializer => _$RuntimePluginsEnginesInnerSerializer();
}

class _$RuntimePluginsEnginesInnerSerializer implements PrimitiveSerializer<RuntimePluginsEnginesInner> {
  @override
  final Iterable<Type> types = const [RuntimePluginsEnginesInner, _$RuntimePluginsEnginesInner];

  @override
  final String wireName = r'RuntimePluginsEnginesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuntimePluginsEnginesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(String),
    );
    if (object.builtin != null) {
      yield r'builtin';
      yield serializers.serialize(
        object.builtin,
        specifiedType: const FullType(bool),
      );
    }
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType(String),
      );
    }
    if (object.provides != null) {
      yield r'provides';
      yield serializers.serialize(
        object.provides,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RuntimePluginsEnginesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuntimePluginsEnginesInnerBuilder result,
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
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.kind = valueDes;
          break;
        case r'builtin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.builtin = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.source_ = valueDes;
          break;
        case r'provides':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.provides.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RuntimePluginsEnginesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuntimePluginsEnginesInnerBuilder();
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


