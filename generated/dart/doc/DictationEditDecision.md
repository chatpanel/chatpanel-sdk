# chatpanel.model.DictationEditDecision

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **String** |  | 
**scope** | **String** | scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode. | [optional] 
**text** | **String** | replace: the new words, as the utterance spells them. | [optional] 
**find** | **String** | change: the written words to swap. | [optional] 
**to** | **String** | change: what they become. | [optional] 
**speaker** | **String** | rename_speaker: the label, e.g. 'Speaker 3'. | [optional] 
**name** | **String** | rename_speaker: who that speaker is. | [optional] 
**language** | **String** | language: an ISO 639-1 code. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


