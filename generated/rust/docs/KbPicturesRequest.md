# KbPicturesRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**model** | **String** | A model that can look at a picture (from `GET /v1/models`). | 
**docs** | Option<**Vec<String>**> | Only these documents. | [optional]
**limit** | Option<**i32**> | At most this many pictures in this call. | [optional]
**parallel** | Option<**i32**> |  | [optional][default to 1]
**again** | Option<**bool**> | Look at every picture afresh. | [optional][default to false]
**cloud** | Option<**bool**> | The pictures may leave this machine. | [optional][default to false]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


