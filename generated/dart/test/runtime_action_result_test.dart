import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for RuntimeActionResult
void main() {
  final instance = RuntimeActionResultBuilder();
  // TODO add properties to the builder and call build()

  group(RuntimeActionResult, () {
    // bool ok
    test('to test the property `ok`', () async {
      // TODO
    });

    // String error
    test('to test the property `error`', () async {
      // TODO
    });

    // bool already
    test('to test the property `already`', () async {
      // TODO
    });

    // String url
    test('to test the property `url`', () async {
      // TODO
    });

    // bool answering
    test('to test the property `answering`', () async {
      // TODO
    });

    // A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is.
    // BuiltMap<String, JsonObject> install
    test('to test the property `install`', () async {
      // TODO
    });

    // The capabilities the service now stands behind (gateway 0.20+).
    // BuiltList<String> provides
    test('to test the property `provides`', () async {
      // TODO
    });

    // The model the container runs, on a start or a model pick (gateway 0.22+).
    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // A model pick re-created a running container.
    // bool restarted
    test('to test the property `restarted`', () async {
      // TODO
    });

    // A model pick that fits but is tight for the engine's memory.
    // String note
    test('to test the property `note`', () async {
      // TODO
    });

    // `delete-model` (gateway 0.172+): the bytes removed from the disk.
    // int freed
    test('to test the property `freed`', () async {
      // TODO
    });

    // `delete-model`: how many files and folders went.
    // int removed
    test('to test the property `removed`', () async {
      // TODO
    });

    // RuntimePlan plan
    test('to test the property `plan`', () async {
      // TODO
    });

  });
}
