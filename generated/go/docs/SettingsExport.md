# SettingsExport

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Settings** | **map[string]interface{}** | A domain object whose shape is owned by &#x60;@chatpanel/events&#x60;; the SDK carries it as-is. | 
**Gateway** | [**GatewaySettings**](GatewaySettings.md) |  | 

## Methods

### NewSettingsExport

`func NewSettingsExport(ok bool, settings map[string]interface{}, gateway GatewaySettings, ) *SettingsExport`

NewSettingsExport instantiates a new SettingsExport object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSettingsExportWithDefaults

`func NewSettingsExportWithDefaults() *SettingsExport`

NewSettingsExportWithDefaults instantiates a new SettingsExport object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *SettingsExport) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *SettingsExport) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *SettingsExport) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetSettings

`func (o *SettingsExport) GetSettings() map[string]interface{}`

GetSettings returns the Settings field if non-nil, zero value otherwise.

### GetSettingsOk

`func (o *SettingsExport) GetSettingsOk() (*map[string]interface{}, bool)`

GetSettingsOk returns a tuple with the Settings field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSettings

`func (o *SettingsExport) SetSettings(v map[string]interface{})`

SetSettings sets Settings field to given value.


### GetGateway

`func (o *SettingsExport) GetGateway() GatewaySettings`

GetGateway returns the Gateway field if non-nil, zero value otherwise.

### GetGatewayOk

`func (o *SettingsExport) GetGatewayOk() (*GatewaySettings, bool)`

GetGatewayOk returns a tuple with the Gateway field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGateway

`func (o *SettingsExport) SetGateway(v GatewaySettings)`

SetGateway sets Gateway field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


