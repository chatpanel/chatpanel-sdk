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

    // The speech session the utterance was heard on. When that session is kept (opened with `keep: true`), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept.
    // String session
    test('to test the property `session`', () async {
      // TODO
    });

    // Where the utterance was said, for the kept record's typed text (events dictation-edit.js). Absent: dictation.
    // String capture
    test('to test the property `capture`', () async {
      // TODO
    });

  });
}
