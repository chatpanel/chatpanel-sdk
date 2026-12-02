# chatpanel.model.KbGraphResponse

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**node** | [**KbGraphResponseNode**](KbGraphResponseNode.md) |  | 
**neighbours** | [**BuiltList&lt;KbGraphResponseNeighboursInner&gt;**](KbGraphResponseNeighboursInner.md) |  | 
**to** | **String** |  | [optional] 
**path** | [**BuiltList&lt;KbGraphResponsePathInner&gt;**](KbGraphResponsePathInner.md) |  | [optional] 
**passages** | [**BuiltList&lt;KbGraphResponsePassagesInner&gt;**](KbGraphResponsePassagesInner.md) | Since 0.149.0 — the passages one step reaches, each with why: `defines it`, `uses it`, `mentions it`, `the section on it`, `in this section`, `refers to it`, `it refers to <Table 3>`, `this passage`. | [optional] 
**next** | [**BuiltList&lt;KbGraphResponseNextInner&gt;**](KbGraphResponseNextInner.md) | Since 0.149.0 — the names to step to next, toward the question when one was sent. | [optional] 
**message** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


