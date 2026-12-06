# TailscaleStateRow

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Text** | Pointer to **string** |  | [optional] 
**Action** | Pointer to **NullableString** |  | [optional] 

## Methods

### NewTailscaleStateRow

`func NewTailscaleStateRow() *TailscaleStateRow`

NewTailscaleStateRow instantiates a new TailscaleStateRow object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTailscaleStateRowWithDefaults

`func NewTailscaleStateRowWithDefaults() *TailscaleStateRow`

NewTailscaleStateRowWithDefaults instantiates a new TailscaleStateRow object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetText

`func (o *TailscaleStateRow) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *TailscaleStateRow) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *TailscaleStateRow) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *TailscaleStateRow) HasText() bool`

HasText returns a boolean if a field has been set.

### GetAction

`func (o *TailscaleStateRow) GetAction() string`

GetAction returns the Action field if non-nil, zero value otherwise.

### GetActionOk

`func (o *TailscaleStateRow) GetActionOk() (*string, bool)`

GetActionOk returns a tuple with the Action field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAction

`func (o *TailscaleStateRow) SetAction(v string)`

SetAction sets Action field to given value.

### HasAction

`func (o *TailscaleStateRow) HasAction() bool`

HasAction returns a boolean if a field has been set.

### SetActionNil

`func (o *TailscaleStateRow) SetActionNil(b bool)`

 SetActionNil sets the value for Action to be an explicit nil

### UnsetAction
`func (o *TailscaleStateRow) UnsetAction()`

UnsetAction ensures that no value is present for Action, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


