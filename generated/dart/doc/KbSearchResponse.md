# chatpanel.model.KbSearchResponse

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**results** | [**BuiltList&lt;KbPassage&gt;**](KbPassage.md) |  | 
**instructions** | [**KbInstructions**](KbInstructions.md) |  | [optional] 
**lanes** | [**KbSearchResponseLanes**](KbSearchResponseLanes.md) |  | 
**queries** | **BuiltList&lt;String&gt;** | The query shapes searched. | 
**ms** | **num** |  | 
**unread** | [**BuiltList&lt;KbUnread&gt;**](KbUnread.md) | Pages this search could not see. Absent when there are none. | [optional] 
**count** | [**BuiltList&lt;KbWordCount&gt;**](KbWordCount.md) | One for each word of the request's `count`, in its order. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


