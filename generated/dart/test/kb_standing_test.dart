import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbStanding
void main() {
  final instance = KbStandingBuilder();
  // TODO add properties to the builder and call build()

  group(KbStanding, () {
    // Only `in_force` is read by a search that asks for nothing else.
    // String state
    test('to test the property `state`', () async {
      // TODO
    });

    // Date from
    test('to test the property `from`', () async {
      // TODO
    });

    // The first day it no longer holds.
    // Date to
    test('to test the property `to`', () async {
      // TODO
    });

    // False: nobody stated its first day. It is read, and it is not proof.
    // bool dated
    test('to test the property `dated`', () async {
      // TODO
    });

    // String basis
    test('to test the property `basis`', () async {
      // TODO
    });

    // The document that replaced it.
    // String by
    test('to test the property `by`', () async {
      // TODO
    });

    // String why
    test('to test the property `why`', () async {
      // TODO
    });

  });
}
