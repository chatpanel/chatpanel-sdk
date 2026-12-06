# TailscaleState

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**state** | **State** |  (enum: missing, stopped, no-https, ready, serving) | 
**address** | Option<**String**> | This computer's https://…ts.net origin. | [optional]
**tailnet** | Option<**String**> | The tailnet's DNS name (never its owner's email). | [optional]
**serving** | Option<**bool**> |  | [optional]
**serving_other** | Option<**String**> | Another target already on the Link path — setting up replaces it. | [optional]
**why** | Option<**String**> | What the person does about a state that is not ready. | [optional]
**row** | Option<[**models::TailscaleStateRow**](TailscaleStateRow.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


