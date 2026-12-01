# chatpanel.api.AudioApi

## Load the API package
```dart
import 'package:chatpanel/api.dart';
```

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**audioSpeech**](AudioApi.md#audiospeech) | **POST** /v1/audio/speech | Text to speech (OpenAI-compatible) — a WAV back.
[**audioTranscribe**](AudioApi.md#audiotranscribe) | **POST** /v1/audio/transcriptions | Transcribe an audio file (OpenAI-compatible).
[**voiceEmbed**](AudioApi.md#voiceembed) | **POST** /v1/voice/embed | A voice clip&#39;s speaker fingerprint — for a client that enrols and matches its own voice print.


# **audioSpeech**
> Uint8List audioSpeech(audioSpeechRequest)

Text to speech (OpenAI-compatible) — a WAV back.

`{ input, voice?, speed?, response_format? }` → `audio/wav`, from the gateway's own voice (Kokoro / VITS in-process) or the provider its table names (an ElevenLabs or OpenAI voice — then the text leaves the machine, and the audit says so). Not redacted: synthesis is for the person who wrote the text. `/tts` is the same handler with `text`. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getAudioApi();
final AudioSpeechRequest audioSpeechRequest = ; // AudioSpeechRequest | 

try {
    final response = api.audioSpeech(audioSpeechRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AudioApi->audioSpeech: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **audioSpeechRequest** | [**AudioSpeechRequest**](AudioSpeechRequest.md)|  | 

### Return type

[**Uint8List**](Uint8List.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: audio/wav, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **audioTranscribe**
> Transcription audioTranscribe(file, model, language, responseFormat, diarize)

Transcribe an audio file (OpenAI-compatible).

OpenAI's shape over the gateway's own transcriber — the in-process whisper, or the provider its capability table names (a hosted API, a container the Runtime started). A WAV is decoded by the gateway itself; mp3/m4a/webm/ogg/flac go through `ffmpeg` when it is on the gateway's PATH, else 415 says so. Beyond OpenAI: `diarize=true` puts a `speaker` on every segment of `verbose_json`. The live microphone keeps the session API (`/stt/sessions`); this is for a file. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getAudioApi();
final MultipartFile file = BINARY_DATA_HERE; // MultipartFile | WAV (any rate, channels, 8/16/24/32-bit or float), or any format ffmpeg reads.
final String model = model_example; // String | Ignored — the gateway transcribes with what its table says; kept for OpenAI clients.
final String language = language_example; // String | ISO code; auto-detected when absent.
final String responseFormat = responseFormat_example; // String | 
final String diarize = diarize_example; // String | A speaker per segment (verbose_json).

try {
    final response = api.audioTranscribe(file, model, language, responseFormat, diarize);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AudioApi->audioTranscribe: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **file** | **MultipartFile**| WAV (any rate, channels, 8/16/24/32-bit or float), or any format ffmpeg reads. | 
 **model** | **String**| Ignored — the gateway transcribes with what its table says; kept for OpenAI clients. | [optional] 
 **language** | **String**| ISO code; auto-detected when absent. | [optional] 
 **responseFormat** | **String**|  | [optional] [default to 'json']
 **diarize** | **String**| A speaker per segment (verbose_json). | [optional] 

### Return type

[**Transcription**](Transcription.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **voiceEmbed**
> VoiceEmbed200Response voiceEmbed(body)

A voice clip's speaker fingerprint — for a client that enrols and matches its own voice print.

The body is raw 32-bit float little-endian samples, 16 kHz mono, no header — the format of a transcription session's audio chunk (`audio/pcm` or `application/octet-stream`), a quarter of a second to a minute (at most 3,840,000 bytes). The answer is the L2-normalised speaker embedding from the gateway's speaker model (the one its diarizing transcription sessions use, averaged over 2 s windows), so a print enrolled from these matches what those sessions report. The audio is embedded and dropped; the gateway keeps no print — the client holds it. 413 past a minute, 400 under a quarter second, 415 for any other content type, 403 when transcription or the speaker model is switched off in the gateway's config, 503 (`speaker_not_ready`, with the reason) when the speaker model cannot be loaded. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getAudioApi();
final MultipartFile body = BINARY_DATA_HERE; // MultipartFile | 

try {
    final response = api.voiceEmbed(body);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AudioApi->voiceEmbed: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **MultipartFile**|  | 

### Return type

[**VoiceEmbed200Response**](VoiceEmbed200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: audio/pcm, application/octet-stream
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

