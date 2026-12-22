# GatewaySettings

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Type** | **string** |  | 
**V** | Pointer to **int32** |  | [optional] 
**Version** | Pointer to **string** | The gateway that wrote it. | [optional] 
**Config** | **map[string]interface{}** | A domain object whose shape is owned by &#x60;@chatpanel/events&#x60;; the SDK carries it as-is. | 
**NotCarried** | Pointer to [**[]RestoreItem**](RestoreItem.md) |  | [optional] 

## Methods

### NewGatewaySettings

`func NewGatewaySettings(type_ string, config map[string]interface{}, ) *GatewaySettings`

NewGatewaySettings instantiates a new GatewaySettings object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewGatewaySettingsWithDefaults

`func NewGatewaySettingsWithDefaults() *GatewaySettings`

NewGatewaySettingsWithDefaults instantiates a new GatewaySettings object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetType

`func (o *GatewaySettings) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *GatewaySettings) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *GatewaySettings) SetType(v string)`

SetType sets Type field to given value.


### GetV

`func (o *GatewaySettings) GetV() int32`

GetV returns the V field if non-nil, zero value otherwise.

### GetVOk

`func (o *GatewaySettings) GetVOk() (*int32, bool)`

GetVOk returns a tuple with the V field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetV

`func (o *GatewaySettings) SetV(v int32)`

SetV sets V field to given value.

### HasV

`func (o *GatewaySettings) HasV() bool`

HasV returns a boolean if a field has been set.

### GetVersion

`func (o *GatewaySettings) GetVersion() string`

GetVersion returns the Version field if non-nil, zero value otherwise.

### GetVersionOk

`func (o *GatewaySettings) GetVersionOk() (*string, bool)`

GetVersionOk returns a tuple with the Version field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVersion

`func (o *GatewaySettings) SetVersion(v string)`

SetVersion sets Version field to given value.

### HasVersion

`func (o *GatewaySettings) HasVersion() bool`

HasVersion returns a boolean if a field has been set.

### GetConfig

`func (o *GatewaySettings) GetConfig() map[string]interface{}`

GetConfig returns the Config field if non-nil, zero value otherwise.

### GetConfigOk

`func (o *GatewaySettings) GetConfigOk() (*map[string]interface{}, bool)`

GetConfigOk returns a tuple with the Config field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConfig

`func (o *GatewaySettings) SetConfig(v map[string]interface{})`

SetConfig sets Config field to given value.


### GetNotCarried

`func (o *GatewaySettings) GetNotCarried() []RestoreItem`

GetNotCarried returns the NotCarried field if non-nil, zero value otherwise.

### GetNotCarriedOk

`func (o *GatewaySettings) GetNotCarriedOk() (*[]RestoreItem, bool)`

GetNotCarriedOk returns a tuple with the NotCarried field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNotCarried

`func (o *GatewaySettings) SetNotCarried(v []RestoreItem)`

SetNotCarried sets NotCarried field to given value.

### HasNotCarried

`func (o *GatewaySettings) HasNotCarried() bool`

HasNotCarried returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


