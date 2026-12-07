import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for DictationEditDecision
void main() {
  final instance = DictationEditDecisionBuilder();
  // TODO add properties to the builder and call build()

  group(DictationEditDecision, () {
    // String kind
    test('to test the property `kind`', () async {
      // TODO
    });

    // scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode.
    // String scope
    test('to test the property `scope`', () async {
      // TODO
    });

    // replace: the new words, as the utterance spells them.
    // String text
    test('to test the property `text`', () async {
      // TODO
    });

    // change: the written words to swap.
    // String find
    test('to test the property `find`', () async {
      // TODO
    });

    // change: what they become.
    // String to
    test('to test the property `to`', () async {
      // TODO
    });

    // rename_speaker: the label, e.g. 'Speaker 3'.
    // String speaker
    test('to test the property `speaker`', () async {
      // TODO
    });

    // rename_speaker: who that speaker is.
    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // language: an ISO 639-1 code.
    // String language
    test('to test the property `language`', () async {
      // TODO
    });

  });
}
