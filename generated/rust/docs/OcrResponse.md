# OcrResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**hash** | **String** | SHA-256 of the bytes. | 
**reader** | **String** | Who read. | 
**r#where** | **Where** | Where it runs. (enum: device, trusted, any) | 
**of** | **i32** | How many pages the document has. | 
**pages** | [**Vec<models::OcrPage>**](OcrPage.md) |  | 
**ms** | **f64** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


