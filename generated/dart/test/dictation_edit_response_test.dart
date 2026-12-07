import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for DictationEditResponse
void main() {
  final instance = DictationEditResponseBuilder();
  // TODO add properties to the builder and call build()

  group(DictationEditResponse, () {
    // DictationEditDecision decision
    test('to test the property `decision`', () async {
      // TODO
    });

    // The model's probability for the kind; an instruction under 0.9 is already answered as text.
    // num confidence
    test('to test the property `confidence`', () async {
      // TODO
    });

    // num ms
    test('to test the property `ms`', () async {
      // TODO
    });

    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // The engine's state: ready, loading, downloading, error or off.
    // String state
    test('to test the property `state`', () async {
      // TODO
    });

  });
}
