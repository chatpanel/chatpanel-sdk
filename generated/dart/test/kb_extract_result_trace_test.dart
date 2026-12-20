import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbExtractResultTrace
void main() {
  final instance = KbExtractResultTraceBuilder();
  // TODO add properties to the builder and call build()

  group(KbExtractResultTrace, () {
    // BuiltList<String> queries
    test('to test the property `queries`', () async {
      // TODO
    });

    // BuiltList<String> read
    test('to test the property `read`', () async {
      // TODO
    });

    // int rounds
    test('to test the property `rounds`', () async {
      // TODO
    });

    // Each time it was looked for elsewhere: `{ searches, around, fresh }` — leads asked for, and passages not read before that they brought.
    // BuiltList<BuiltMap<String, JsonObject>> seeks
    test('to test the property `seeks`', () async {
      // TODO
    });

    // Each place it was sent to: `{ ref, from, state, passages }` - `opened`, `read` already, `empty`, `missing`.
    // BuiltList<BuiltMap<String, JsonObject>> follows
    test('to test the property `follows`', () async {
      // TODO
    });

    // int calls
    test('to test the property `calls`', () async {
      // TODO
    });

    // num searchMs
    test('to test the property `searchMs`', () async {
      // TODO
    });

    // num modelMs
    test('to test the property `modelMs`', () async {
      // TODO
    });

    // String lost
    test('to test the property `lost`', () async {
      // TODO
    });

  });
}
