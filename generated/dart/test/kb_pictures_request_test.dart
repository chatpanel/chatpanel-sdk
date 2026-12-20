import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbPicturesRequest
void main() {
  final instance = KbPicturesRequestBuilder();
  // TODO add properties to the builder and call build()

  group(KbPicturesRequest, () {
    // A model that can look at a picture (from `GET /v1/models`).
    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // Only these documents.
    // BuiltList<String> docs
    test('to test the property `docs`', () async {
      // TODO
    });

    // At most this many pictures in this call.
    // int limit
    test('to test the property `limit`', () async {
      // TODO
    });

    // int parallel (default value: 1)
    test('to test the property `parallel`', () async {
      // TODO
    });

    // Look at every picture afresh.
    // bool again (default value: false)
    test('to test the property `again`', () async {
      // TODO
    });

    // The pictures may leave this machine.
    // bool cloud (default value: false)
    test('to test the property `cloud`', () async {
      // TODO
    });

  });
}
