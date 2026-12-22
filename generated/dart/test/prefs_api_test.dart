import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for PrefsApi
void main() {
  final instance = Chatpanel().getPrefsApi();

  group(PrefsApi, () {
    // Remove one section.
    //
    //Future<PrefsDelete200Response> prefsDelete(String section) async
    test('test prefsDelete', () async {
      // TODO
    });

    // Live — which sections another client wrote.
    //
    //Future<String> prefsEvents() async
    test('test prefsEvents', () async {
      // TODO
    });

    // Every setting and key, to move to a new machine.
    //
    // The shared settings tree (the prefs document's sections) and the gateway's own config — destinations with their keys, search APIs with theirs, redaction, tools, sandbox hosts. What belongs to this machine (its address, tokens, Pro, the Link route, the engines the Runtime installed, paths) is left out and named in `gateway.notCarried`. The answer carries secrets: seal it (an encrypted ChatPanel backup) before it leaves the loopback.
    //
    //Future<SettingsExport> prefsExportSettings() async
    test('test prefsExportSettings', () async {
      // TODO
    });

    // The shared sections, or only their stamps.
    //
    //Future<Prefs> prefsGet({ String section, bool stamps }) async
    test('test prefsGet', () async {
      // TODO
    });

    // Put an export from another machine back.
    //
    // `settings` goes to the prefs document stamped now, so every client takes it; `gateway` is merged into the config and validated as a settings save is — a refused part refuses the whole import. This machine's own address, tokens and paths are never taken from the file.
    //
    //Future<SettingsImportResult> prefsImportSettings(SettingsImport settingsImport) async
    test('test prefsImportSettings', () async {
      // TODO
    });

    // Write sections; per-section last-writer-wins by stamp.
    //
    //Future<PrefsWriteResult> prefsPut(PrefsWrite prefsWrite) async
    test('test prefsPut', () async {
      // TODO
    });

  });
}
