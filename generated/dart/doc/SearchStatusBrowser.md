# chatpanel.model.SearchStatusBrowser

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**setting** | **String** | What the person chose: `own` (the default) · `separate` · `off`. | [optional] 
**lane** | **String** | What reads them now: `own` (their browser, in the background) · `separate` (the gateway's own profile) · `http` (no browser). | [optional] 
**says** | **String** | The same in a sentence, for a person. | [optional] 
**own** | [**SearchStatusBrowserOwn**](SearchStatusBrowserOwn.md) |  | [optional] 
**separate** | [**SearchStatusBrowserSeparate**](SearchStatusBrowserSeparate.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


