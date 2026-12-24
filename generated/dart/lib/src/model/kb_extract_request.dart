//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:chatpanel/src/model/kb_prefer_group.dart';
import 'package:chatpanel/src/model/kb_extract_request_steps.dart';
import 'package:built_collection/built_collection.dart';
import 'package:chatpanel/src/model/kb_catalog.dart';
import 'package:chatpanel/src/model/kb_filters.dart';
import 'package:chatpanel/src/model/kb_extract_field.dart';
import 'package:built_value/json_object.dart';
import 'package:chatpanel/src/model/kb_extract_request_cases_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kb_extract_request.g.dart';

/// What to look for: `schema`, `fields` or `catalog`, one of them; with none, the catalog kept with the base (gateway 0.259.0+).
///
/// Properties:
/// * [schema] - Any JSON Schema; its leaves are the fields, each `id` its path (`fees[].amount`). `x-unit`, `x-terms` (the words documents use), `x-avoid` (what it is mistaken for), `x-guide` (how to read it), `x-headings` (the headings it is usually set out under) and `x-same-as` (the path of the field it repeats) are read too.
/// * [fields] 
/// * [catalog] 
/// * [groups] - From a catalog: only the fields of these groups.
/// * [roles] - From a catalog: only the fields these roles read.
/// * [core] - From a catalog: only the ones marked `core`.
/// * [only] - Only these: an id and everything under it, a pattern (`*.amount`), or a section's title (gateway 0.204.0+). A name that is no field is an error, never an empty run.
/// * [cases] - What every field is wanted for — plans, regions, models: a name, or `{ id, names, places }` where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+).
/// * [scope] - What every field is about, in the documents' words — searched, and told to the model.
/// * [model] - A model (from `GET /v1/models`) that reads; token-gated. None: the map of evidence.
/// * [steps] 
/// * [stream] - Send each step and each field as it happens.
/// * [checkModel] - Another model for the second look — a very small one calls all its own values right.
/// * [docs] - Only these documents.
/// * [filters] 
/// * [prefer] - The order of authority, over the base's own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an `always` group in any case.
/// * [passages] - Read at a time; the next as many when those state nothing, or while a field of many values still gains some.
/// * [seek] - When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+).
/// * [follow] - How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in `report.needs`.
/// * [refWords] - More kinds of document these texts name by number, as they write them: `Technical Memo`.
/// * [parallel] 
@BuiltValue()
abstract class KbExtractRequest implements Built<KbExtractRequest, KbExtractRequestBuilder> {
  /// Any JSON Schema; its leaves are the fields, each `id` its path (`fees[].amount`). `x-unit`, `x-terms` (the words documents use), `x-avoid` (what it is mistaken for), `x-guide` (how to read it), `x-headings` (the headings it is usually set out under) and `x-same-as` (the path of the field it repeats) are read too.
  @BuiltValueField(wireName: r'schema')
  BuiltMap<String, JsonObject?>? get schema;

  @BuiltValueField(wireName: r'fields')
  BuiltList<KbExtractField>? get fields;

  @BuiltValueField(wireName: r'catalog')
  KbCatalog? get catalog;

  /// From a catalog: only the fields of these groups.
  @BuiltValueField(wireName: r'groups')
  BuiltList<String>? get groups;

  /// From a catalog: only the fields these roles read.
  @BuiltValueField(wireName: r'roles')
  BuiltList<String>? get roles;

  /// From a catalog: only the ones marked `core`.
  @BuiltValueField(wireName: r'core')
  bool? get core;

  /// Only these: an id and everything under it, a pattern (`*.amount`), or a section's title (gateway 0.204.0+). A name that is no field is an error, never an empty run.
  @BuiltValueField(wireName: r'only')
  BuiltList<String>? get only;

  /// What every field is wanted for — plans, regions, models: a name, or `{ id, names, places }` where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+).
  @BuiltValueField(wireName: r'cases')
  BuiltList<KbExtractRequestCasesInner>? get cases;

  /// What every field is about, in the documents' words — searched, and told to the model.
  @BuiltValueField(wireName: r'scope')
  String? get scope;

  /// A model (from `GET /v1/models`) that reads; token-gated. None: the map of evidence.
  @BuiltValueField(wireName: r'model')
  String? get model;

  @BuiltValueField(wireName: r'steps')
  KbExtractRequestSteps? get steps;

  /// Send each step and each field as it happens.
  @BuiltValueField(wireName: r'stream')
  bool? get stream;

  /// Another model for the second look — a very small one calls all its own values right.
  @BuiltValueField(wireName: r'checkModel')
  String? get checkModel;

  /// Only these documents.
  @BuiltValueField(wireName: r'docs')
  BuiltList<String>? get docs;

  @BuiltValueField(wireName: r'filters')
  KbFilters? get filters;

  /// The order of authority, over the base's own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an `always` group in any case.
  @BuiltValueField(wireName: r'prefer')
  BuiltList<KbPreferGroup>? get prefer;

  /// Read at a time; the next as many when those state nothing, or while a field of many values still gains some.
  @BuiltValueField(wireName: r'passages')
  int? get passages;

  /// When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+).
  @BuiltValueField(wireName: r'seek')
  int? get seek;

  /// How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in `report.needs`.
  @BuiltValueField(wireName: r'follow')
  int? get follow;

  /// More kinds of document these texts name by number, as they write them: `Technical Memo`.
  @BuiltValueField(wireName: r'refWords')
  BuiltList<String>? get refWords;

  @BuiltValueField(wireName: r'parallel')
  int? get parallel;

  KbExtractRequest._();

  factory KbExtractRequest([void updates(KbExtractRequestBuilder b)]) = _$KbExtractRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KbExtractRequestBuilder b) => b
      ..core = false
      ..stream = false
      ..passages = 5
      ..seek = 2
      ..follow = 2
      ..parallel = 1;

  @BuiltValueSerializer(custom: true)
  static Serializer<KbExtractRequest> get serializer => _$KbExtractRequestSerializer();
}

class _$KbExtractRequestSerializer implements PrimitiveSerializer<KbExtractRequest> {
  @override
  final Iterable<Type> types = const [KbExtractRequest, _$KbExtractRequest];

  @override
  final String wireName = r'KbExtractRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KbExtractRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.schema != null) {
      yield r'schema';
      yield serializers.serialize(
        object.schema,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.fields != null) {
      yield r'fields';
      yield serializers.serialize(
        object.fields,
        specifiedType: const FullType(BuiltList, [FullType(KbExtractField)]),
      );
    }
    if (object.catalog != null) {
      yield r'catalog';
      yield serializers.serialize(
        object.catalog,
        specifiedType: const FullType(KbCatalog),
      );
    }
    if (object.groups != null) {
      yield r'groups';
      yield serializers.serialize(
        object.groups,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.roles != null) {
      yield r'roles';
      yield serializers.serialize(
        object.roles,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.core != null) {
      yield r'core';
      yield serializers.serialize(
        object.core,
        specifiedType: const FullType(bool),
      );
    }
    if (object.only != null) {
      yield r'only';
      yield serializers.serialize(
        object.only,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.cases != null) {
      yield r'cases';
      yield serializers.serialize(
        object.cases,
        specifiedType: const FullType(BuiltList, [FullType(KbExtractRequestCasesInner)]),
      );
    }
    if (object.scope != null) {
      yield r'scope';
      yield serializers.serialize(
        object.scope,
        specifiedType: const FullType(String),
      );
    }
    if (object.model != null) {
      yield r'model';
      yield serializers.serialize(
        object.model,
        specifiedType: const FullType(String),
      );
    }
    if (object.steps != null) {
      yield r'steps';
      yield serializers.serialize(
        object.steps,
        specifiedType: const FullType(KbExtractRequestSteps),
      );
    }
    if (object.stream != null) {
      yield r'stream';
      yield serializers.serialize(
        object.stream,
        specifiedType: const FullType(bool),
      );
    }
    if (object.checkModel != null) {
      yield r'checkModel';
      yield serializers.serialize(
        object.checkModel,
        specifiedType: const FullType(String),
      );
    }
    if (object.docs != null) {
      yield r'docs';
      yield serializers.serialize(
        object.docs,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.filters != null) {
      yield r'filters';
      yield serializers.serialize(
        object.filters,
        specifiedType: const FullType(KbFilters),
      );
    }
    if (object.prefer != null) {
      yield r'prefer';
      yield serializers.serialize(
        object.prefer,
        specifiedType: const FullType(BuiltList, [FullType(KbPreferGroup)]),
      );
    }
    if (object.passages != null) {
      yield r'passages';
      yield serializers.serialize(
        object.passages,
        specifiedType: const FullType(int),
      );
    }
    if (object.seek != null) {
      yield r'seek';
      yield serializers.serialize(
        object.seek,
        specifiedType: const FullType(int),
      );
    }
    if (object.follow != null) {
      yield r'follow';
      yield serializers.serialize(
        object.follow,
        specifiedType: const FullType(int),
      );
    }
    if (object.refWords != null) {
      yield r'refWords';
      yield serializers.serialize(
        object.refWords,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.parallel != null) {
      yield r'parallel';
      yield serializers.serialize(
        object.parallel,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    KbExtractRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KbExtractRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'schema':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.schema.replace(valueDes);
          break;
        case r'fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbExtractField)]),
          ) as BuiltList<KbExtractField>?;
          if (valueDes == null) continue;
          result.fields.replace(valueDes);
          break;
        case r'catalog':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbCatalog),
          ) as KbCatalog?;
          if (valueDes == null) continue;
          result.catalog.replace(valueDes);
          break;
        case r'groups':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.groups.replace(valueDes);
          break;
        case r'roles':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.roles.replace(valueDes);
          break;
        case r'core':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.core = valueDes;
          break;
        case r'only':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.only.replace(valueDes);
          break;
        case r'cases':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbExtractRequestCasesInner)]),
          ) as BuiltList<KbExtractRequestCasesInner>?;
          if (valueDes == null) continue;
          result.cases.replace(valueDes);
          break;
        case r'scope':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.scope = valueDes;
          break;
        case r'model':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.model = valueDes;
          break;
        case r'steps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbExtractRequestSteps),
          ) as KbExtractRequestSteps?;
          if (valueDes == null) continue;
          result.steps.replace(valueDes);
          break;
        case r'stream':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.stream = valueDes;
          break;
        case r'checkModel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.checkModel = valueDes;
          break;
        case r'docs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.docs.replace(valueDes);
          break;
        case r'filters':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(KbFilters),
          ) as KbFilters?;
          if (valueDes == null) continue;
          result.filters.replace(valueDes);
          break;
        case r'prefer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(KbPreferGroup)]),
          ) as BuiltList<KbPreferGroup>?;
          if (valueDes == null) continue;
          result.prefer.replace(valueDes);
          break;
        case r'passages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.passages = valueDes;
          break;
        case r'seek':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.seek = valueDes;
          break;
        case r'follow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.follow = valueDes;
          break;
        case r'refWords':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.refWords.replace(valueDes);
          break;
        case r'parallel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.parallel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KbExtractRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KbExtractRequestBuilder();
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


