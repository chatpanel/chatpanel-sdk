import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for DestinationInput
void main() {
  final instance = DestinationInputBuilder();
  // TODO add properties to the builder and call build()

  group(DestinationInput, () {
    // Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes.
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String type (default value: 'api')
    test('to test the property `type`', () async {
      // TODO
    });

    // DestinationInputModels models
    test('to test the property `models`', () async {
      // TODO
    });

    // api: required, http(s).
    // String baseUrl
    test('to test the property `baseUrl`', () async {
      // TODO
    });

    // String protocol (default value: 'openai')
    test('to test the property `protocol`', () async {
      // TODO
    });

    // api: write-only. Leave out to keep the saved one (same address only).
    // String apiKey
    test('to test the property `apiKey`', () async {
      // TODO
    });

    // String agent
    test('to test the property `agent`', () async {
      // TODO
    });

  });
}
