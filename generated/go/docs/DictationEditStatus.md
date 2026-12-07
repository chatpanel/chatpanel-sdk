# DictationEditStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**State** | **string** | ready, loading, downloading, error or off (not started yet). | 
**Ok** | Pointer to **bool** |  | [optional] 
**Model** | **string** |  | 
**Error** | Pointer to **NullableString** |  | [optional] 
**Available** | Pointer to **bool** | false on the standalone binary, which cannot run the model. | [optional] 
**ApproxMB** | Pointer to **float32** |  | [optional] 
**Enabled** | **bool** |  | 
**OnDisk** | **bool** |  | 
**Configured** | Pointer to **bool** |  | [optional] 

## Methods

### NewDictationEditStatus

`func NewDictationEditStatus(state string, model string, enabled bool, onDisk bool, ) *DictationEditStatus`

NewDictationEditStatus instantiates a new DictationEditStatus object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDictationEditStatusWithDefaults

`func NewDictationEditStatusWithDefaults() *DictationEditStatus`

NewDictationEditStatusWithDefaults instantiates a new DictationEditStatus object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetState

`func (o *DictationEditStatus) GetState() string`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *DictationEditStatus) GetStateOk() (*string, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *DictationEditStatus) SetState(v string)`

SetState sets State field to given value.


### GetOk

`func (o *DictationEditStatus) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *DictationEditStatus) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *DictationEditStatus) SetOk(v bool)`

SetOk sets Ok field to given value.

### HasOk

`func (o *DictationEditStatus) HasOk() bool`

HasOk returns a boolean if a field has been set.

### GetModel

`func (o *DictationEditStatus) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *DictationEditStatus) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *DictationEditStatus) SetModel(v string)`

SetModel sets Model field to given value.


### GetError

`func (o *DictationEditStatus) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *DictationEditStatus) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *DictationEditStatus) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *DictationEditStatus) HasError() bool`

HasError returns a boolean if a field has been set.

### SetErrorNil

`func (o *DictationEditStatus) SetErrorNil(b bool)`

 SetErrorNil sets the value for Error to be an explicit nil

### UnsetError
`func (o *DictationEditStatus) UnsetError()`

UnsetError ensures that no value is present for Error, not even an explicit nil
### GetAvailable

`func (o *DictationEditStatus) GetAvailable() bool`

GetAvailable returns the Available field if non-nil, zero value otherwise.

### GetAvailableOk

`func (o *DictationEditStatus) GetAvailableOk() (*bool, bool)`

GetAvailableOk returns a tuple with the Available field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAvailable

`func (o *DictationEditStatus) SetAvailable(v bool)`

SetAvailable sets Available field to given value.

### HasAvailable

`func (o *DictationEditStatus) HasAvailable() bool`

HasAvailable returns a boolean if a field has been set.

### GetApproxMB

`func (o *DictationEditStatus) GetApproxMB() float32`

GetApproxMB returns the ApproxMB field if non-nil, zero value otherwise.

### GetApproxMBOk

`func (o *DictationEditStatus) GetApproxMBOk() (*float32, bool)`

GetApproxMBOk returns a tuple with the ApproxMB field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApproxMB

`func (o *DictationEditStatus) SetApproxMB(v float32)`

SetApproxMB sets ApproxMB field to given value.

### HasApproxMB

`func (o *DictationEditStatus) HasApproxMB() bool`

HasApproxMB returns a boolean if a field has been set.

### GetEnabled

`func (o *DictationEditStatus) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *DictationEditStatus) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *DictationEditStatus) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.


### GetOnDisk

`func (o *DictationEditStatus) GetOnDisk() bool`

GetOnDisk returns the OnDisk field if non-nil, zero value otherwise.

### GetOnDiskOk

`func (o *DictationEditStatus) GetOnDiskOk() (*bool, bool)`

GetOnDiskOk returns a tuple with the OnDisk field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOnDisk

`func (o *DictationEditStatus) SetOnDisk(v bool)`

SetOnDisk sets OnDisk field to given value.


### GetConfigured

`func (o *DictationEditStatus) GetConfigured() bool`

GetConfigured returns the Configured field if non-nil, zero value otherwise.

### GetConfiguredOk

`func (o *DictationEditStatus) GetConfiguredOk() (*bool, bool)`

GetConfiguredOk returns a tuple with the Configured field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConfigured

`func (o *DictationEditStatus) SetConfigured(v bool)`

SetConfigured sets Configured field to given value.

### HasConfigured

`func (o *DictationEditStatus) HasConfigured() bool`

HasConfigured returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


