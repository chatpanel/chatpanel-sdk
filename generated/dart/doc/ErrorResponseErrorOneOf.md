# chatpanel.model.ErrorResponseErrorOneOf

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**message** | **String** |  | 
**type** | **String** | A stable machine word — `not_found`, `invalid_request`, `unavailable`, `auth`, `policy`, `sources_mine_only`, … | [optional] 
**code** | **String** | A finer word when there is one — `agent_lane_token_required`, `org_policy`, `name_detection_failed`, `sources-mine-only`. | [optional] 
**reason** | **String** | With `name_detection_failed`: why — `error`, `timeout`, `starting`, `not-running`. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


