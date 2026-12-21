# chatpanel.model.DictationEditRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**utterance** | **String** | One finished utterance from speech-to-text, as heard (up to 2,000 characters). | 
**text** | **String** | What this dictation wrote so far; only its last 4,000 characters are read. | [optional] 
**session** | **String** | The speech session the utterance was heard on. When that session is kept (opened with `keep: true`), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept. | [optional] 
**capture** | **String** | Where the utterance was said, for the kept record's typed text (events dictation-edit.js). Absent: dictation. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


