# ChatPanel.Sdk.Model.KbPicturesRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Model** | **string** | A model that can look at a picture (from &#x60;GET /v1/models&#x60;). | 
**Docs** | **List&lt;string&gt;** | Only these documents. | [optional] 
**Limit** | **int** | At most this many pictures in this call. | [optional] 
**Parallel** | **int** |  | [optional] [default to 1]
**Again** | **bool** | Look at every picture afresh. | [optional] [default to false]
**Cloud** | **bool** | The pictures may leave this machine. | [optional] [default to false]

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

