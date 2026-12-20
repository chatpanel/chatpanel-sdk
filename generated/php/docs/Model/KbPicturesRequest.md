# KbPicturesRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**model** | **string** | A model that can look at a picture (from &#x60;GET /v1/models&#x60;). |
**docs** | **string[]** | Only these documents. | [optional]
**limit** | **int** | At most this many pictures in this call. | [optional]
**parallel** | **int** |  | [optional] [default to 1]
**again** | **bool** | Look at every picture afresh. | [optional] [default to false]
**cloud** | **bool** | The pictures may leave this machine. | [optional] [default to false]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
