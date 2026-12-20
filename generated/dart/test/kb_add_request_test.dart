import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbAddRequest
void main() {
  final instance = KbAddRequestBuilder();
  // TODO add properties to the builder and call build()

  group(KbAddRequest, () {
    // The file name (with `data`); the title for `text` when none is given.
    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // A type hint (`pdf`, `docx`); the bytes decide.
    // String type
    test('to test the property `type`', () async {
      // TODO
    });

    // The whole file, base64, at most 64 MB decoded.
    // String data
    test('to test the property `data`', () async {
      // TODO
    });

    // A file or folder on this machine (token-gated).
    // String path
    test('to test the property `path`', () async {
      // TODO
    });

    // Many files on this machine in one call (token-gated, gateway 0.200.0+): the base is indexed and written once for all of them. One that cannot be read, or that says the same as a document already there, is in `skipped` with why.
    // BuiltList<KbAddFile> files
    test('to test the property `files`', () async {
      // TODO
    });

    // With `files`: `false` answers once the words are indexed; vectors are made in the background (gateway 0.201.0+).
    // bool embed (default value: true)
    test('to test the property `embed`', () async {
      // TODO
    });

    // With a folder: walk subfolders.
    // bool recursive (default value: true)
    test('to test the property `recursive`', () async {
      // TODO
    });

    // With a folder: only these extensions (`*.pdf`, `.md`).
    // BuiltList<String> include
    test('to test the property `include`', () async {
      // TODO
    });

    // A public http(s) page, read as Markdown; a link to a video, as its transcript.
    // String url
    test('to test the property `url`', () async {
      // TODO
    });

    // Plain text or Markdown, up to 4 M characters.
    // String text
    test('to test the property `text`', () async {
      // TODO
    });

    // With `text`: the http(s) address it was read from (gateway 0.184.0+). The document opens there, and a transcript read from a video link is kept as that video, cited at its moments.
    // String sourceUrl
    test('to test the property `sourceUrl`', () async {
      // TODO
    });

    // With a recording: how long the answer may be held before it is 202 (gateway 0.184.0+). Default 5000.
    // int waitMs
    test('to test the property `waitMs`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // Provenance to record on the document (`internal` narrows a turn that uses it).
    // String reach
    test('to test the property `reach`', () async {
      // TODO
    });

  });
}
