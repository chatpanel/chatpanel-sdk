# chatpanel.model.KbAddResponse

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**added** | [**BuiltList&lt;KbAddResponseAddedInner&gt;**](KbAddResponseAddedInner.md) |  | 
**unchanged** | [**BuiltList&lt;KbAddResponseUnchangedInner&gt;**](KbAddResponseUnchangedInner.md) | With `files`: those whose document is already here as it is (gateway 0.203.0+). `back`: an earlier version published again. | [optional] 
**skipped** | [**BuiltList&lt;KbAddResponseSkippedInner&gt;**](KbAddResponseSkippedInner.md) |  | 
**embedded** | **int** | Passages given a vector in this call. | [optional] 
**kb** | [**KbStatus**](KbStatus.md) |  | 
**ms** | **num** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


