import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbGraphRequest
void main() {
  final instance = KbGraphRequestBuilder();
  // TODO add properties to the builder and call build()

  group(KbGraphRequest, () {
    // A name, a defined term, a section or a topic — or a passage id as a search prints it (`d3f2a1b4c5d6#12`).
    // String node
    test('to test the property `node`', () async {
      // TODO
    });

    // A second node: the path from `node` to it.
    // String to
    test('to test the property `to`', () async {
      // TODO
    });

    // The question the walk is for (since 0.149.0): `passages` and `next` are ranked toward it.
    // String query
    test('to test the property `query`', () async {
      // TODO
    });

    // int hops (default value: 1)
    test('to test the property `hops`', () async {
      // TODO
    });

    // BuiltList<String> kinds
    test('to test the property `kinds`', () async {
      // TODO
    });

    // int limit (default value: 20)
    test('to test the property `limit`', () async {
      // TODO
    });

  });
}
