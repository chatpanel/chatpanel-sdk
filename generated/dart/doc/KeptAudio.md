# chatpanel.model.KeptAudio

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**count** | **int** | Sessions kept. | 
**bytes** | **int** | Their size on disk. | 
**folder** | **String** | Where they are, on this computer. | 
**open** | **int** | Kept sessions still being recorded. | 
**forgets** | **bool** | This gateway can delete one meeting's audio (0.238.0+). | [optional] 
**sessions** | [**BuiltList&lt;KeptAudioSessionsInner&gt;**](KeptAudioSessionsInner.md) | Newest first (at most 200). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


