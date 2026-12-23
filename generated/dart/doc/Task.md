# chatpanel.model.Task

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**goal** | **String** |  | 
**title** | **String** |  | [optional] 
**status** | [**TaskStatus**](TaskStatus.md) |  | 
**result** | **String** |  | [optional] 
**reason** | **String** |  | [optional] 
**approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional] 
**browser** | [**TaskBrowser**](TaskBrowser.md) |  | [optional] 
**sources** | **String** | Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead. | [optional] 
**log** | [**BuiltList&lt;TaskLogLine&gt;**](TaskLogLine.md) |  | 
**turns** | [**BuiltList&lt;TaskTurnsInner&gt;**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. `goal` stays the first request and `result` the latest answer. | [optional] 
**ask** | [**TaskAsk**](TaskAsk.md) |  | [optional] 
**summary** | [**TaskSummary**](TaskSummary.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


