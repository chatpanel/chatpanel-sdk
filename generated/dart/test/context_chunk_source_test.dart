import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for ContextChunkSource
void main() {
  final instance = ContextChunkSourceBuilder();
  // TODO add properties to the builder and call build()

  group(ContextChunkSource, () {
    // kb, web, bedrock, gw.
    // String type
    test('to test the property `type`', () async {
      // TODO
    });

    // The base id, the engine, the provider id.
    // String provider
    test('to test the property `provider`', () async {
      // TODO
    });

    // kb://<base>/<passage>, a web url, an s3:// location.
    // String uri
    test('to test the property `uri`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // The other gateway that answered, when one did.
    // String gateway
    test('to test the property `gateway`', () async {
      // TODO
    });

  });
}
