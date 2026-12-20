import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbExtractValue
void main() {
  final instance = KbExtractValueBuilder();
  // TODO add properties to the builder and call build()

  group(KbExtractValue, () {
    // Typed as the field is; as written, when rejected.
    // JsonObject value
    test('to test the property `value`', () async {
      // TODO
    });

    // String unit
    test('to test the property `unit`', () async {
      // TODO
    });

    // The case it is limited to, in the document's words.
    // String appliesTo
    test('to test the property `appliesTo`', () async {
      // TODO
    });

    // With `cases` asked: which of them it is for, read by code from its words, its table's caption and heading, or its place. Empty: it names none.
    // BuiltList<String> cases
    test('to test the property `cases`', () async {
      // TODO
    });

    // Its words name no case: `cases` are those of the place it is printed in.
    // String casesBy
    test('to test the property `casesBy`', () async {
      // TODO
    });

    // String quote
    test('to test the property `quote`', () async {
      // TODO
    });

    // With an order of authority: the step it came from (gateway 0.207.0+).
    // String group
    test('to test the property `group`', () async {
      // TODO
    });

    // An earlier step states something else for the same case (gateway 0.207.0+).
    // bool differs
    test('to test the property `differs`', () async {
      // TODO
    });

    // When the quote is a row of a table: the headings of its columns (gateway 0.203.2+).
    // String columns
    test('to test the property `columns`', () async {
      // TODO
    });

    // KbExtractCite cite
    test('to test the property `cite`', () async {
      // TODO
    });

    // Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under.
    // String doubt
    test('to test the property `doubt`', () async {
      // TODO
    });

    // KbExtractValueVia via
    test('to test the property `via`', () async {
      // TODO
    });

    // The second look was read and did not refuse it.
    // bool confirmed
    test('to test the property `confirmed`', () async {
      // TODO
    });

    // On a rejected value: the check it failed.
    // String why
    test('to test the property `why`', () async {
      // TODO
    });

    // On one refused by the second look: what the quote is about.
    // String is_
    test('to test the property `is_`', () async {
      // TODO
    });

  });
}
