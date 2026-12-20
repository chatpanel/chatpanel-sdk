import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbEmbedResponse
void main() {
  final instance = KbEmbedResponseBuilder();
  // TODO add properties to the builder and call build()

  group(KbEmbedResponse, () {
    // int embedded
    test('to test the property `embedded`', () async {
      // TODO
    });

    // Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+).
    // int left
    test('to test the property `left`', () async {
      // TODO
    });

    // int vectors
    test('to test the property `vectors`', () async {
      // TODO
    });

    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // int dims
    test('to test the property `dims`', () async {
      // TODO
    });

    // `ready`, `idle`, `loading`, `downloading`, `down`, `off`.
    // String state
    test('to test the property `state`', () async {
      // TODO
    });

    // BuiltMap<String, JsonObject> progress
    test('to test the property `progress`', () async {
      // TODO
    });

  });
}
