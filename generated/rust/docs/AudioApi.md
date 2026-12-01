# \AudioApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**audio_speech**](AudioApi.md#audio_speech) | **POST** /v1/audio/speech | Text to speech (OpenAI-compatible) — a WAV back.
[**audio_transcribe**](AudioApi.md#audio_transcribe) | **POST** /v1/audio/transcriptions | Transcribe an audio file (OpenAI-compatible).
[**voice_embed**](AudioApi.md#voice_embed) | **POST** /v1/voice/embed | A voice clip's speaker fingerprint — for a client that enrols and matches its own voice print.



## audio_speech

> std::path::PathBuf audio_speech(audio_speech_request)
Text to speech (OpenAI-compatible) — a WAV back.

`{ input, voice?, speed?, response_format? }` → `audio/wav`, from the gateway's own voice (Kokoro / VITS in-process) or the provider its table names (an ElevenLabs or OpenAI voice — then the text leaves the machine, and the audit says so). Not redacted: synthesis is for the person who wrote the text. `/tts` is the same handler with `text`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**audio_speech_request** | [**AudioSpeechRequest**](AudioSpeechRequest.md) |  | [required] |

### Return type

[**std::path::PathBuf**](std::path::PathBuf.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: audio/wav, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## audio_transcribe

> models::Transcription audio_transcribe(file, model, language, response_format, diarize)
Transcribe an audio file (OpenAI-compatible).

OpenAI's shape over the gateway's own transcriber — the in-process whisper, or the provider its capability table names (a hosted API, a container the Runtime started). A WAV is decoded by the gateway itself; mp3/m4a/webm/ogg/flac go through `ffmpeg` when it is on the gateway's PATH, else 415 says so. Beyond OpenAI: `diarize=true` puts a `speaker` on every segment of `verbose_json`. The live microphone keeps the session API (`/stt/sessions`); this is for a file. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**file** | **std::path::PathBuf** | WAV (any rate, channels, 8/16/24/32-bit or float), or any format ffmpeg reads. | [required] |
**model** | Option<**String**> | Ignored — the gateway transcribes with what its table says; kept for OpenAI clients. |  |
**language** | Option<**String**> | ISO code; auto-detected when absent. |  |
**response_format** | Option<**String**> |  |  |[default to json]
**diarize** | Option<**String**> | A speaker per segment (verbose_json). |  |

### Return type

[**models::Transcription**](Transcription.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## voice_embed

> models::VoiceEmbed200Response voice_embed(body)
A voice clip's speaker fingerprint — for a client that enrols and matches its own voice print.

The body is raw 32-bit float little-endian samples, 16 kHz mono, no header — the format of a transcription session's audio chunk (`audio/pcm` or `application/octet-stream`), a quarter of a second to a minute (at most 3,840,000 bytes). The answer is the L2-normalised speaker embedding from the gateway's speaker model (the one its diarizing transcription sessions use, averaged over 2 s windows), so a print enrolled from these matches what those sessions report. The audio is embedded and dropped; the gateway keeps no print — the client holds it. 413 past a minute, 400 under a quarter second, 415 for any other content type, 403 when transcription or the speaker model is switched off in the gateway's config, 503 (`speaker_not_ready`, with the reason) when the speaker model cannot be loaded. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**body** | **std::path::PathBuf** |  | [required] |

### Return type

[**models::VoiceEmbed200Response**](voice_embed_200_response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: audio/pcm, application/octet-stream
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

