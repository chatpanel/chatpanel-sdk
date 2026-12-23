# chatpanel.model.TasksList200Response

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**tasks** | [**BuiltList&lt;TaskSummary&gt;**](TaskSummary.md) |  | 
**browser** | [**AgentBrowserStatus**](AgentBrowserStatus.md) |  | [optional] 
**takes** | **BuiltList&lt;String&gt;** | What a task started here can be given besides its goal: `pages` · `earlier` · `bases` · `agent` (the caller may have the person's coding agent run it) · `sources` (since gateway 0.247.0). Read it before sending one of these — a gateway that does not name it drops the field. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


