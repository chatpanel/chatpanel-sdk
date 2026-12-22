//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/restore_item.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'settings_import_result.g.dart';

/// SettingsImportResult
///
/// Properties:
/// * [ok] 
/// * [sections] - The shared sections restored.
/// * [applied] - The gateway config sections restored.
/// * [redo] 
@BuiltValue()
abstract class SettingsImportResult implements Built<SettingsImportResult, SettingsImportResultBuilder> {
  @BuiltValueField(wireName: r'ok')
  bool get ok;

  /// The shared sections restored.
  @BuiltValueField(wireName: r'sections')
  BuiltList<String>? get sections;

  /// The gateway config sections restored.
  @BuiltValueField(wireName: r'applied')
  BuiltList<String>? get applied;

  @BuiltValueField(wireName: r'redo')
  BuiltList<RestoreItem>? get redo;

  SettingsImportResult._();

  factory SettingsImportResult([void updates(SettingsImportResultBuilder b)]) = _$SettingsImportResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SettingsImportResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SettingsImportResult> get serializer => _$SettingsImportResultSerializer();
}

class _$SettingsImportResultSerializer implements PrimitiveSerializer<SettingsImportResult> {
  @override
  final Iterable<Type> types = const [SettingsImportResult, _$SettingsImportResult];

  @override
  final String wireName = r'SettingsImportResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SettingsImportResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ok';
    yield serializers.serialize(
      object.ok,
      specifiedType: const FullType(bool),
    );
    if (object.sections != null) {
      yield r'sections';
      yield serializers.serialize(
        object.sections,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.applied != null) {
      yield r'applied';
      yield serializers.serialize(
        object.applied,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.redo != null) {
      yield r'redo';
      yield serializers.serialize(
        object.redo,
        specifiedType: const FullType(BuiltList, [FullType(RestoreItem)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SettingsImportResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SettingsImportResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ok':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ok = valueDes;
          break;
        case r'sections':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.sections.replace(valueDes);
          break;
        case r'applied':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.applied.replace(valueDes);
          break;
        case r'redo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RestoreItem)]),
          ) as BuiltList<RestoreItem>?;
          if (valueDes == null) continue;
          result.redo.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SettingsImportResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SettingsImportResultBuilder();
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


