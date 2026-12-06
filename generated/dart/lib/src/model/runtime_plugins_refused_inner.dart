//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'runtime_plugins_refused_inner.g.dart';

/// RuntimePluginsRefusedInner
///
/// Properties:
/// * [file] 
/// * [error] 
@BuiltValue()
abstract class RuntimePluginsRefusedInner implements Built<RuntimePluginsRefusedInner, RuntimePluginsRefusedInnerBuilder> {
  @BuiltValueField(wireName: r'file')
  String? get file;

  @BuiltValueField(wireName: r'error')
  String? get error;

  RuntimePluginsRefusedInner._();

  factory RuntimePluginsRefusedInner([void updates(RuntimePluginsRefusedInnerBuilder b)]) = _$RuntimePluginsRefusedInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuntimePluginsRefusedInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuntimePluginsRefusedInner> get serializer => _$RuntimePluginsRefusedInnerSerializer();
}

class _$RuntimePluginsRefusedInnerSerializer implements PrimitiveSerializer<RuntimePluginsRefusedInner> {
  @override
  final Iterable<Type> types = const [RuntimePluginsRefusedInner, _$RuntimePluginsRefusedInner];

  @override
  final String wireName = r'RuntimePluginsRefusedInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuntimePluginsRefusedInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.file != null) {
      yield r'file';
      yield serializers.serialize(
        object.file,
        specifiedType: const FullType(String),
      );
    }
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RuntimePluginsRefusedInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuntimePluginsRefusedInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'file':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.file = valueDes;
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RuntimePluginsRefusedInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuntimePluginsRefusedInnerBuilder();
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


