//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/record_guide_scope.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:chatpanel/src/model/record_guide_facets_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'record_guide.g.dart';

/// A record's guide (events record-guide.js). Each item carries `units`, the line indices it rests on.
///
/// Properties:
/// * [scope] 
/// * [facets] 
/// * [decided] 
/// * [owed] 
/// * [disputed] 
/// * [open] 
/// * [drove] 
/// * [exchanges] 
/// * [drew] 
/// * [note] 
@BuiltValue()
abstract class RecordGuide implements Built<RecordGuide, RecordGuideBuilder> {
  @BuiltValueField(wireName: r'scope')
  RecordGuideScope? get scope;

  @BuiltValueField(wireName: r'facets')
  BuiltList<RecordGuideFacetsInner>? get facets;

  @BuiltValueField(wireName: r'decided')
  BuiltList<BuiltMap<String, JsonObject?>>? get decided;

  @BuiltValueField(wireName: r'owed')
  BuiltList<BuiltMap<String, JsonObject?>>? get owed;

  @BuiltValueField(wireName: r'disputed')
  BuiltList<BuiltMap<String, JsonObject?>>? get disputed;

  @BuiltValueField(wireName: r'open')
  BuiltList<BuiltMap<String, JsonObject?>>? get open;

  @BuiltValueField(wireName: r'drove')
  BuiltList<BuiltMap<String, JsonObject?>>? get drove;

  @BuiltValueField(wireName: r'exchanges')
  BuiltList<BuiltMap<String, JsonObject?>>? get exchanges;

  @BuiltValueField(wireName: r'drew')
  BuiltList<BuiltMap<String, JsonObject?>>? get drew;

  @BuiltValueField(wireName: r'note')
  String? get note;

  RecordGuide._();

  factory RecordGuide([void updates(RecordGuideBuilder b)]) = _$RecordGuide;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecordGuideBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecordGuide> get serializer => _$RecordGuideSerializer();
}

class _$RecordGuideSerializer implements PrimitiveSerializer<RecordGuide> {
  @override
  final Iterable<Type> types = const [RecordGuide, _$RecordGuide];

  @override
  final String wireName = r'RecordGuide';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecordGuide object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.scope != null) {
      yield r'scope';
      yield serializers.serialize(
        object.scope,
        specifiedType: const FullType(RecordGuideScope),
      );
    }
    if (object.facets != null) {
      yield r'facets';
      yield serializers.serialize(
        object.facets,
        specifiedType: const FullType(BuiltList, [FullType(RecordGuideFacetsInner)]),
      );
    }
    if (object.decided != null) {
      yield r'decided';
      yield serializers.serialize(
        object.decided,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.owed != null) {
      yield r'owed';
      yield serializers.serialize(
        object.owed,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.disputed != null) {
      yield r'disputed';
      yield serializers.serialize(
        object.disputed,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.open != null) {
      yield r'open';
      yield serializers.serialize(
        object.open,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.drove != null) {
      yield r'drove';
      yield serializers.serialize(
        object.drove,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.exchanges != null) {
      yield r'exchanges';
      yield serializers.serialize(
        object.exchanges,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.drew != null) {
      yield r'drew';
      yield serializers.serialize(
        object.drew,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RecordGuide object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecordGuideBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'scope':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RecordGuideScope),
          ) as RecordGuideScope?;
          if (valueDes == null) continue;
          result.scope = valueDes;
          break;
        case r'facets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RecordGuideFacetsInner)]),
          ) as BuiltList<RecordGuideFacetsInner>?;
          if (valueDes == null) continue;
          result.facets.replace(valueDes);
          break;
        case r'decided':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.decided.replace(valueDes);
          break;
        case r'owed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.owed.replace(valueDes);
          break;
        case r'disputed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.disputed.replace(valueDes);
          break;
        case r'open':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.open.replace(valueDes);
          break;
        case r'drove':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.drove.replace(valueDes);
          break;
        case r'exchanges':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.exchanges.replace(valueDes);
          break;
        case r'drew':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.drew.replace(valueDes);
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecordGuide deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecordGuideBuilder();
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


