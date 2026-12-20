import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbChangesAnswers
void main() {
  final instance = KbChangesAnswersBuilder();
  // TODO add properties to the builder and call build()

  group(KbChangesAnswers, () {
    // BuiltList<String> same
    test('to test the property `same`', () async {
      // TODO
    });

    // BuiltList<KbChangesAnswersChangedInner> changed
    test('to test the property `changed`', () async {
      // TODO
    });

    // The same values, for cases worded differently.
    // BuiltList<KbChangesAnswersChangedInner> cases
    test('to test the property `cases`', () async {
      // TODO
    });

    // One run did not answer for it: nothing is known of a change.
    // BuiltList<String> unknown
    test('to test the property `unknown`', () async {
      // TODO
    });

  });
}
