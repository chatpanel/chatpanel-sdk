import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for AudioApi
void main() {
  final instance = Chatpanel().getAudioApi();

  group(AudioApi, () {
    // Text to speech (OpenAI-compatible) — a WAV back.
    //
    // `{ input, voice?, speed?, response_format? }` → `audio/wav`, from the gateway's own voice (Kokoro / VITS in-process) or the provider its table names (an ElevenLabs or OpenAI voice — then the text leaves the machine, and the audit says so). Not redacted: synthesis is for the person who wrote the text. `/tts` is the same handler with `text`. 
    //
    //Future<Uint8List> audioSpeech(AudioSpeechRequest audioSpeechRequest) async
    test('test audioSpeech', () async {
      // TODO
    });

    // Transcribe an audio file (OpenAI-compatible).
    //
    // OpenAI's shape over the gateway's own transcriber — the in-process whisper, or the provider its capability table names (a hosted API, a container the Runtime started). A WAV is decoded by the gateway itself; mp3/m4a/webm/ogg/flac go through `ffmpeg` when it is on the gateway's PATH, else 415 says so. Beyond OpenAI: `diarize=true` puts a `speaker` on every segment of `verbose_json`. The live microphone keeps the session API (`/stt/sessions`); this is for a file. 
    //
    //Future<Transcription> audioTranscribe(MultipartFile file, { String model, String language, String responseFormat, String diarize }) async
    test('test audioTranscribe', () async {
      // TODO
    });

    // A voice clip's speaker fingerprint — for a client that enrols and matches its own voice print.
    //
    // The body is raw 32-bit float little-endian samples, 16 kHz mono, no header — the format of a transcription session's audio chunk (`audio/pcm` or `application/octet-stream`), a quarter of a second to a minute (at most 3,840,000 bytes). The answer is the L2-normalised speaker embedding from the gateway's speaker model (the one its diarizing transcription sessions use, averaged over 2 s windows), so a print enrolled from these matches what those sessions report. The audio is embedded and dropped; the gateway keeps no print — the client holds it. 413 past a minute, 400 under a quarter second, 415 for any other content type, 403 when transcription or the speaker model is switched off in the gateway's config, 503 (`speaker_not_ready`, with the reason) when the speaker model cannot be loaded. 
    //
    //Future<VoiceEmbed200Response> voiceEmbed(MultipartFile body) async
    test('test voiceEmbed', () async {
      // TODO
    });

  });
}
