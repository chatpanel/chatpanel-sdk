# SettingsImport

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Settings** | Pointer to **map[string]interface{}** | A domain object whose shape is owned by &#x60;@chatpanel/events&#x60;; the SDK carries it as-is. | [optional] 
**Gateway** | Pointer to [**GatewaySettings**](GatewaySettings.md) |  | [optional] 

## Methods

### NewSettingsImport

`func NewSettingsImport() *SettingsImport`

NewSettingsImport instantiates a new SettingsImport object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSettingsImportWithDefaults

`func NewSettingsImportWithDefaults() *SettingsImport`

NewSettingsImportWithDefaults instantiates a new SettingsImport object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSettings

`func (o *SettingsImport) GetSettings() map[string]interface{}`

GetSettings returns the Settings field if non-nil, zero value otherwise.

### GetSettingsOk

`func (o *SettingsImport) GetSettingsOk() (*map[string]interface{}, bool)`

GetSettingsOk returns a tuple with the Settings field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSettings

`func (o *SettingsImport) SetSettings(v map[string]interface{})`

SetSettings sets Settings field to given value.

### HasSettings

`func (o *SettingsImport) HasSettings() bool`

HasSettings returns a boolean if a field has been set.

### GetGateway

`func (o *SettingsImport) GetGateway() GatewaySettings`

GetGateway returns the Gateway field if non-nil, zero value otherwise.

### GetGatewayOk

`func (o *SettingsImport) GetGatewayOk() (*GatewaySettings, bool)`

GetGatewayOk returns a tuple with the Gateway field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGateway

`func (o *SettingsImport) SetGateway(v GatewaySettings)`

SetGateway sets Gateway field to given value.

### HasGateway

`func (o *SettingsImport) HasGateway() bool`

HasGateway returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


