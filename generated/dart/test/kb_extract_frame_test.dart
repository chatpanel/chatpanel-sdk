import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbExtractFrame
void main() {
  final instance = KbExtractFrameBuilder();
  // TODO add properties to the builder and call build()

  group(KbExtractFrame, () {
    // String type
    test('to test the property `type`', () async {
      // TODO
    });

    // On a `step`: it begins, or it is over.
    // String at
    test('to test the property `at`', () async {
      // TODO
    });

    // On a `step`: the field's name.
    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // KbExtractFrameField field
    test('to test the property `field`', () async {
      // TODO
    });

    // `stage` (search, read, propose, confirm, seek) and what it was given and passed on; with `steps: text`, the `prompt` too.
    // BuiltMap<String, JsonObject?> step
    test('to test the property `step`', () async {
      // TODO
    });

    // On `done`.
    // BuiltMap<String, JsonObject?> report
    test('to test the property `report`', () async {
      // TODO
    });

    // KbReach reach
    test('to test the property `reach`', () async {
      // TODO
    });

    // On `done`: the fields not reached.
    // BuiltList<String> next
    test('to test the property `next`', () async {
      // TODO
    });

    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // On `error`: `message`.
    // BuiltMap<String, JsonObject?> error
    test('to test the property `error`', () async {
      // TODO
    });

  });
}
