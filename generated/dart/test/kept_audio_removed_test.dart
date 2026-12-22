import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KeptAudioRemoved
void main() {
  final instance = KeptAudioRemovedBuilder();
  // TODO add properties to the builder and call build()

  group(KeptAudioRemoved, () {
    // bool ok
    test('to test the property `ok`', () async {
      // TODO
    });

    // Sessions deleted.
    // int removed
    test('to test the property `removed`', () async {
      // TODO
    });

    // Sessions that could not be deleted; tried again at the next deletion or sweep.
    // int failed
    test('to test the property `failed`', () async {
      // TODO
    });

    // Sessions still recording; deleted when they end.
    // int recording
    test('to test the property `recording`', () async {
      // TODO
    });

  });
}
