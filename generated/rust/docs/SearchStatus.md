# SearchStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**engines** | [**Vec<models::SearchStatusEnginesInner>**](SearchStatusEnginesInner.md) |  | 
**order** | **Vec<String>** | The person's pins, first to last. | 
**spread** | Option<**bool**> |  | [optional]
**fanout** | **Fanout** |  (enum: auto, always, never) | 
**resting** | Option<[**Vec<models::SearchTrailResting>**](SearchTrailResting.md)> |  | [optional]
**searxng** | Option<**String**> | `off` · `unknown` · `ready` · `down`. | [optional]
**browser** | Option<[**models::SearchStatusBrowser**](SearchStatusBrowser.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


