import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for DictationEditRequest
void main() {
  final instance = DictationEditRequestBuilder();
  // TODO add properties to the builder and call build()

  group(DictationEditRequest, () {
    // One finished utterance from speech-to-text, as heard (up to 2,000 characters).
    // String utterance
    test('to test the property `utterance`', () async {
      // TODO
    });

    // What this dictation wrote so far; only its last 4,000 characters are read.
    // String text
    test('to test the property `text`', () async {
      // TODO
    });

  });
}
