import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbChangesRequest
void main() {
  final instance = KbChangesRequestBuilder();
  // TODO add properties to the builder and call build()

  group(KbChangesRequest, () {
    // KbChangesRequestSince since
    test('to test the property `since`', () async {
      // TODO
    });

    // Only these documents, whenever they were added.
    // BuiltList<String> docs
    test('to test the property `docs`', () async {
      // TODO
    });

    // Statements listed per document and kind; `more` counts the rest.
    // int limit (default value: 50)
    test('to test the property `limit`', () async {
      // TODO
    });

    // The schema as it is now.
    // BuiltMap<String, JsonObject> schema
    test('to test the property `schema`', () async {
      // TODO
    });

    // BuiltList<KbExtractField> fields
    test('to test the property `fields`', () async {
      // TODO
    });

    // KbRun before
    test('to test the property `before`', () async {
      // TODO
    });

    // A new run, to compare with `before.answers`.
    // BuiltList<KbExtractResult> answers
    test('to test the property `answers`', () async {
      // TODO
    });

  });
}
