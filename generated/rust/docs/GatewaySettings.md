# GatewaySettings

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**r#type** | **Type** |  (enum: chatpanel-gateway-settings) | 
**v** | Option<**i32**> |  | [optional]
**version** | Option<**String**> | The gateway that wrote it. | [optional]
**config** | **std::collections::HashMap<String, serde_json::Value>** | A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is. | 
**not_carried** | Option<[**Vec<models::RestoreItem>**](RestoreItem.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


