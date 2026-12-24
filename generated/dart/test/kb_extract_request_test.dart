import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbExtractRequest
void main() {
  final instance = KbExtractRequestBuilder();
  // TODO add properties to the builder and call build()

  group(KbExtractRequest, () {
    // Any JSON Schema; its leaves are the fields, each `id` its path (`fees[].amount`). `x-unit`, `x-terms` (the words documents use), `x-avoid` (what it is mistaken for), `x-guide` (how to read it), `x-headings` (the headings it is usually set out under) and `x-same-as` (the path of the field it repeats) are read too.
    // BuiltMap<String, JsonObject> schema
    test('to test the property `schema`', () async {
      // TODO
    });

    // BuiltList<KbExtractField> fields
    test('to test the property `fields`', () async {
      // TODO
    });

    // KbCatalog catalog
    test('to test the property `catalog`', () async {
      // TODO
    });

    // From a catalog: only the fields of these groups.
    // BuiltList<String> groups
    test('to test the property `groups`', () async {
      // TODO
    });

    // From a catalog: only the fields these roles read.
    // BuiltList<String> roles
    test('to test the property `roles`', () async {
      // TODO
    });

    // From a catalog: only the ones marked `core`.
    // bool core (default value: false)
    test('to test the property `core`', () async {
      // TODO
    });

    // Only these: an id and everything under it, a pattern (`*.amount`), or a section's title (gateway 0.204.0+). A name that is no field is an error, never an empty run.
    // BuiltList<String> only
    test('to test the property `only`', () async {
      // TODO
    });

    // What every field is wanted for — plans, regions, models: a name, or `{ id, names, places }` where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+).
    // BuiltList<KbExtractRequestCasesInner> cases
    test('to test the property `cases`', () async {
      // TODO
    });

    // What every field is about, in the documents' words — searched, and told to the model.
    // String scope
    test('to test the property `scope`', () async {
      // TODO
    });

    // A model (from `GET /v1/models`) that reads; token-gated. None: the map of evidence.
    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // KbExtractRequestSteps steps
    test('to test the property `steps`', () async {
      // TODO
    });

    // Send each step and each field as it happens.
    // bool stream (default value: false)
    test('to test the property `stream`', () async {
      // TODO
    });

    // Another model for the second look — a very small one calls all its own values right.
    // String checkModel
    test('to test the property `checkModel`', () async {
      // TODO
    });

    // Only these documents.
    // BuiltList<String> docs
    test('to test the property `docs`', () async {
      // TODO
    });

    // KbFilters filters
    test('to test the property `filters`', () async {
      // TODO
    });

    // The order of authority, over the base's own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an `always` group in any case.
    // BuiltList<KbPreferGroup> prefer
    test('to test the property `prefer`', () async {
      // TODO
    });

    // Read at a time; the next as many when those state nothing, or while a field of many values still gains some.
    // int passages (default value: 5)
    test('to test the property `passages`', () async {
      // TODO
    });

    // When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+).
    // int seek (default value: 2)
    test('to test the property `seek`', () async {
      // TODO
    });

    // How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in `report.needs`.
    // int follow (default value: 2)
    test('to test the property `follow`', () async {
      // TODO
    });

    // More kinds of document these texts name by number, as they write them: `Technical Memo`.
    // BuiltList<String> refWords
    test('to test the property `refWords`', () async {
      // TODO
    });

    // int parallel (default value: 1)
    test('to test the property `parallel`', () async {
      // TODO
    });

  });
}
