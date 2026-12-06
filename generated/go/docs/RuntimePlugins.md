# RuntimePlugins

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | Pointer to **bool** |  | [optional] 
**Engines** | Pointer to [**[]RuntimePluginsEnginesInner**](RuntimePluginsEnginesInner.md) |  | [optional] 
**Refused** | Pointer to [**[]RuntimePluginsRefusedInner**](RuntimePluginsRefusedInner.md) |  | [optional] 

## Methods

### NewRuntimePlugins

`func NewRuntimePlugins() *RuntimePlugins`

NewRuntimePlugins instantiates a new RuntimePlugins object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRuntimePluginsWithDefaults

`func NewRuntimePluginsWithDefaults() *RuntimePlugins`

NewRuntimePluginsWithDefaults instantiates a new RuntimePlugins object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *RuntimePlugins) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *RuntimePlugins) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *RuntimePlugins) SetOk(v bool)`

SetOk sets Ok field to given value.

### HasOk

`func (o *RuntimePlugins) HasOk() bool`

HasOk returns a boolean if a field has been set.

### GetEngines

`func (o *RuntimePlugins) GetEngines() []RuntimePluginsEnginesInner`

GetEngines returns the Engines field if non-nil, zero value otherwise.

### GetEnginesOk

`func (o *RuntimePlugins) GetEnginesOk() (*[]RuntimePluginsEnginesInner, bool)`

GetEnginesOk returns a tuple with the Engines field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEngines

`func (o *RuntimePlugins) SetEngines(v []RuntimePluginsEnginesInner)`

SetEngines sets Engines field to given value.

### HasEngines

`func (o *RuntimePlugins) HasEngines() bool`

HasEngines returns a boolean if a field has been set.

### GetRefused

`func (o *RuntimePlugins) GetRefused() []RuntimePluginsRefusedInner`

GetRefused returns the Refused field if non-nil, zero value otherwise.

### GetRefusedOk

`func (o *RuntimePlugins) GetRefusedOk() (*[]RuntimePluginsRefusedInner, bool)`

GetRefusedOk returns a tuple with the Refused field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRefused

`func (o *RuntimePlugins) SetRefused(v []RuntimePluginsRefusedInner)`

SetRefused sets Refused field to given value.

### HasRefused

`func (o *RuntimePlugins) HasRefused() bool`

HasRefused returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


