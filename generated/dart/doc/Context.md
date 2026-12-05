# chatpanel.model.Context

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**color** | **String** |  | 
**about** | **String** |  | 
**keywords** | **BuiltList&lt;String&gt;** |  | 
**counts** | [**ContextCounts**](ContextCounts.md) |  | [optional] 
**last** | **int** | The newest item's time (ms). | [optional] 
**updatedAt** | **int** |  | 
**instructions** | **String** | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. | [optional] 
**refs** | [**BuiltList&lt;ContextRef&gt;**](ContextRef.md) | What it points at, by reference (v2). A ref the caller cannot open in its own system is `locked` (name only) or absent (hidden), as the context's creator chose. | [optional] 
**mcpServers** | **BuiltList&lt;String&gt;** | The MCP servers a turn inside it may find; null = every one (v2). | [optional] 
**skills** | **BuiltList&lt;String&gt;** | The skills a turn inside it may find; null = every one (v2). | [optional] 
**access** | [**ContextAccess**](ContextAccess.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


