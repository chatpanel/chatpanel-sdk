# TailscaleState

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**State** | **string** |  | 
**Address** | Pointer to **NullableString** | This computer&#39;s https://…ts.net origin. | [optional] 
**Tailnet** | Pointer to **string** | The tailnet&#39;s DNS name (never its owner&#39;s email). | [optional] 
**Serving** | Pointer to **bool** |  | [optional] 
**ServingOther** | Pointer to **string** | Another target already on the Link path — setting up replaces it. | [optional] 
**Why** | Pointer to **string** | What the person does about a state that is not ready. | [optional] 
**Row** | Pointer to [**TailscaleStateRow**](TailscaleStateRow.md) |  | [optional] 

## Methods

### NewTailscaleState

`func NewTailscaleState(state string, ) *TailscaleState`

NewTailscaleState instantiates a new TailscaleState object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTailscaleStateWithDefaults

`func NewTailscaleStateWithDefaults() *TailscaleState`

NewTailscaleStateWithDefaults instantiates a new TailscaleState object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetState

`func (o *TailscaleState) GetState() string`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *TailscaleState) GetStateOk() (*string, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *TailscaleState) SetState(v string)`

SetState sets State field to given value.


### GetAddress

`func (o *TailscaleState) GetAddress() string`

GetAddress returns the Address field if non-nil, zero value otherwise.

### GetAddressOk

`func (o *TailscaleState) GetAddressOk() (*string, bool)`

GetAddressOk returns a tuple with the Address field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAddress

`func (o *TailscaleState) SetAddress(v string)`

SetAddress sets Address field to given value.

### HasAddress

`func (o *TailscaleState) HasAddress() bool`

HasAddress returns a boolean if a field has been set.

### SetAddressNil

`func (o *TailscaleState) SetAddressNil(b bool)`

 SetAddressNil sets the value for Address to be an explicit nil

### UnsetAddress
`func (o *TailscaleState) UnsetAddress()`

UnsetAddress ensures that no value is present for Address, not even an explicit nil
### GetTailnet

`func (o *TailscaleState) GetTailnet() string`

GetTailnet returns the Tailnet field if non-nil, zero value otherwise.

### GetTailnetOk

`func (o *TailscaleState) GetTailnetOk() (*string, bool)`

GetTailnetOk returns a tuple with the Tailnet field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTailnet

`func (o *TailscaleState) SetTailnet(v string)`

SetTailnet sets Tailnet field to given value.

### HasTailnet

`func (o *TailscaleState) HasTailnet() bool`

HasTailnet returns a boolean if a field has been set.

### GetServing

`func (o *TailscaleState) GetServing() bool`

GetServing returns the Serving field if non-nil, zero value otherwise.

### GetServingOk

`func (o *TailscaleState) GetServingOk() (*bool, bool)`

GetServingOk returns a tuple with the Serving field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetServing

`func (o *TailscaleState) SetServing(v bool)`

SetServing sets Serving field to given value.

### HasServing

`func (o *TailscaleState) HasServing() bool`

HasServing returns a boolean if a field has been set.

### GetServingOther

`func (o *TailscaleState) GetServingOther() string`

GetServingOther returns the ServingOther field if non-nil, zero value otherwise.

### GetServingOtherOk

`func (o *TailscaleState) GetServingOtherOk() (*string, bool)`

GetServingOtherOk returns a tuple with the ServingOther field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetServingOther

`func (o *TailscaleState) SetServingOther(v string)`

SetServingOther sets ServingOther field to given value.

### HasServingOther

`func (o *TailscaleState) HasServingOther() bool`

HasServingOther returns a boolean if a field has been set.

### GetWhy

`func (o *TailscaleState) GetWhy() string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *TailscaleState) GetWhyOk() (*string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *TailscaleState) SetWhy(v string)`

SetWhy sets Why field to given value.

### HasWhy

`func (o *TailscaleState) HasWhy() bool`

HasWhy returns a boolean if a field has been set.

### GetRow

`func (o *TailscaleState) GetRow() TailscaleStateRow`

GetRow returns the Row field if non-nil, zero value otherwise.

### GetRowOk

`func (o *TailscaleState) GetRowOk() (*TailscaleStateRow, bool)`

GetRowOk returns a tuple with the Row field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRow

`func (o *TailscaleState) SetRow(v TailscaleStateRow)`

SetRow sets Row field to given value.

### HasRow

`func (o *TailscaleState) HasRow() bool`

HasRow returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


