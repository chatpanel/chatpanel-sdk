# chatpanel.model.KbExtractFrameField

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**state** | **String** | `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+). | 
**values** | [**BuiltList&lt;KbExtractValue&gt;**](KbExtractValue.md) |  | 
**rules** | [**BuiltList&lt;KbExtractValue&gt;**](KbExtractValue.md) | For a number: what the documents state in words in its place, each quoted and cited; `value` is those words. | [optional] 
**rejected** | [**BuiltList&lt;KbExtractValue&gt;**](KbExtractValue.md) |  | 
**passages** | [**BuiltList&lt;KbExtractCite&gt;**](KbExtractCite.md) |  | 
**error** | **String** |  | [optional] 
**sameAs** | **String** | Answered by this field's lookup. | [optional] 
**needs** | [**BuiltList&lt;KbNeed&gt;**](KbNeed.md) |  | [optional] 
**cases** | [**BuiltList&lt;KbExtractResultCasesInner&gt;**](KbExtractResultCasesInner.md) | With `cases` asked: each by its state. `general`: no value of its own, and one that is limited to no case. | [optional] 
**more** | **bool** | Its passages or its time ran out while they were still giving values: there may be more than these. | [optional] 
**trace** | [**KbExtractResultTrace**](KbExtractResultTrace.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


