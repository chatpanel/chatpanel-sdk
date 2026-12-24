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

    // How `cases` is known where its words name none: `place`, the part of the document it is printed in; `column`, the column or table of the case it was read from (gateway 0.260.0+).
    // String casesBy
    test('to test the property `casesBy`', () async {
      // TODO
    });

    // The line's own label counts in multiples (\"Thousands of Sq. Ft.\"): `value` is the figure as printed, times this.
    // num times
    test('to test the property `times`', () async {
      // TODO
    });

    // The amount as printed, where the words give it in another unit of the field's kind (\"42 inches\" for 3.5 feet): `value` is in the field's own.
    // String printed
    test('to test the property `printed`', () async {
      // TODO
    });

    // The part of the documents it stands in holds for the case only on this condition (an overlay, a program): what must be true, in a few words.
    // String when_
    test('to test the property `when_`', () async {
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
