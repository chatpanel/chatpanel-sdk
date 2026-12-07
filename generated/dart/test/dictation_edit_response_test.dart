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

    // The command the model leaned to when it held it under the floor and answered text (for example change at 0.825) — a near-miss for the activity log. Absent otherwise. Since gateway 0.173.6.
    // String heard
    test('to test the property `heard`', () async {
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
