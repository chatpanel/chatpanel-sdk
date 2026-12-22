import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KeptAudio
void main() {
  final instance = KeptAudioBuilder();
  // TODO add properties to the builder and call build()

  group(KeptAudio, () {
    // Sessions kept.
    // int count
    test('to test the property `count`', () async {
      // TODO
    });

    // Their size on disk.
    // int bytes
    test('to test the property `bytes`', () async {
      // TODO
    });

    // Where they are, on this computer.
    // String folder
    test('to test the property `folder`', () async {
      // TODO
    });

    // Kept sessions still being recorded.
    // int open
    test('to test the property `open`', () async {
      // TODO
    });

    // This gateway can delete one meeting's audio (0.238.0+).
    // bool forgets
    test('to test the property `forgets`', () async {
      // TODO
    });

    // Newest first (at most 200).
    // BuiltList<KeptAudioSessionsInner> sessions
    test('to test the property `sessions`', () async {
      // TODO
    });

  });
}
