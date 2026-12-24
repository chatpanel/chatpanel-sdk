import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbExtractFrameField
void main() {
  final instance = KbExtractFrameFieldBuilder();
  // TODO add properties to the builder and call build()

  group(KbExtractFrameField, () {
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+).
    // String state
    test('to test the property `state`', () async {
      // TODO
    });

    // BuiltList<KbExtractValue> values
    test('to test the property `values`', () async {
      // TODO
    });

    // For a number: what the documents state in words in its place, each quoted and cited; `value` is those words.
    // BuiltList<KbExtractValue> rules
    test('to test the property `rules`', () async {
      // TODO
    });

    // BuiltList<KbExtractValue> rejected
    test('to test the property `rejected`', () async {
      // TODO
    });

    // BuiltList<KbExtractCite> passages
    test('to test the property `passages`', () async {
      // TODO
    });

    // String error
    test('to test the property `error`', () async {
      // TODO
    });

    // Answered by this field's lookup.
    // String sameAs
    test('to test the property `sameAs`', () async {
      // TODO
    });

    // BuiltList<KbNeed> needs
    test('to test the property `needs`', () async {
      // TODO
    });

    // With `cases` asked: each by its state. `general`: no value of its own, and one that is limited to no case.
    // BuiltList<KbExtractResultCasesInner> cases
    test('to test the property `cases`', () async {
      // TODO
    });

    // Its passages or its time ran out while they were still giving values: there may be more than these.
    // bool more
    test('to test the property `more`', () async {
      // TODO
    });

    // KbExtractResultTrace trace
    test('to test the property `trace`', () async {
      // TODO
    });

  });
}
