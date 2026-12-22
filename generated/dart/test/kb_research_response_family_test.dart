import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbResearchResponseFamily
void main() {
  final instance = KbResearchResponseFamilyBuilder();
  // TODO add properties to the builder and call build()

  group(KbResearchResponseFamily, () {
    // The tables' title line; empty for a family of columns.
    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // The column headings after the first, lower-cased, for a family with no title.
    // String columns
    test('to test the property `columns`', () async {
      // TODO
    });

    // String doc
    test('to test the property `doc`', () async {
      // TODO
    });

    // The view key for links into the document, when this gateway signs them.
    // String k
    test('to test the property `k`', () async {
      // TODO
    });

    // How many tables of the family were read.
    // int tables
    test('to test the property `tables`', () async {
      // TODO
    });

    // Only the rows the question names are given (false: every table whole).
    // bool rowsOnly
    test('to test the property `rowsOnly`', () async {
      // TODO
    });

    // BuiltList<KbResearchResponseFamilyGroupsInner> groups
    test('to test the property `groups`', () async {
      // TODO
    });

  });
}
