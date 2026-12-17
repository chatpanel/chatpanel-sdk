# chatpanel.model.VideoTranscript

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**title** | **String** |  | 
**url** | **String** |  | [optional] 
**path** | **String** |  | [optional] 
**language** | **String** |  | [optional] 
**source_** | **String** | `captions`, or `speech`: a speech model's words, where a name may be misspelt. | [optional] 
**heard** | **bool** | Transcribed from its sound. | [optional] 
**durationSec** | **int** |  | [optional] 
**text** | **String** | Markdown: what it is, then `## Transcript` with a `[m:ss]` moment on each paragraph. | 
**chars** | **int** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


