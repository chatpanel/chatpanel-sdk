# KbStanding

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**State** | **string** | Only &#x60;in_force&#x60; is read by a search that asks for nothing else. | 
**From** | Pointer to **string** |  | [optional] 
**To** | Pointer to **string** | The first day it no longer holds. | [optional] 
**Dated** | **bool** | False: nobody stated its first day. It is read, and it is not proof. | 
**Basis** | Pointer to **string** |  | [optional] 
**By** | Pointer to **string** | The document that replaced it. | [optional] 
**Why** | Pointer to **string** |  | [optional] 

## Methods

### NewKbStanding

`func NewKbStanding(state string, dated bool, ) *KbStanding`

NewKbStanding instantiates a new KbStanding object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbStandingWithDefaults

`func NewKbStandingWithDefaults() *KbStanding`

NewKbStandingWithDefaults instantiates a new KbStanding object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetState

`func (o *KbStanding) GetState() string`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *KbStanding) GetStateOk() (*string, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *KbStanding) SetState(v string)`

SetState sets State field to given value.


### GetFrom

`func (o *KbStanding) GetFrom() string`

GetFrom returns the From field if non-nil, zero value otherwise.

### GetFromOk

`func (o *KbStanding) GetFromOk() (*string, bool)`

GetFromOk returns a tuple with the From field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFrom

`func (o *KbStanding) SetFrom(v string)`

SetFrom sets From field to given value.

### HasFrom

`func (o *KbStanding) HasFrom() bool`

HasFrom returns a boolean if a field has been set.

### GetTo

`func (o *KbStanding) GetTo() string`

GetTo returns the To field if non-nil, zero value otherwise.

### GetToOk

`func (o *KbStanding) GetToOk() (*string, bool)`

GetToOk returns a tuple with the To field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTo

`func (o *KbStanding) SetTo(v string)`

SetTo sets To field to given value.

### HasTo

`func (o *KbStanding) HasTo() bool`

HasTo returns a boolean if a field has been set.

### GetDated

`func (o *KbStanding) GetDated() bool`

GetDated returns the Dated field if non-nil, zero value otherwise.

### GetDatedOk

`func (o *KbStanding) GetDatedOk() (*bool, bool)`

GetDatedOk returns a tuple with the Dated field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDated

`func (o *KbStanding) SetDated(v bool)`

SetDated sets Dated field to given value.


### GetBasis

`func (o *KbStanding) GetBasis() string`

GetBasis returns the Basis field if non-nil, zero value otherwise.

### GetBasisOk

`func (o *KbStanding) GetBasisOk() (*string, bool)`

GetBasisOk returns a tuple with the Basis field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBasis

`func (o *KbStanding) SetBasis(v string)`

SetBasis sets Basis field to given value.

### HasBasis

`func (o *KbStanding) HasBasis() bool`

HasBasis returns a boolean if a field has been set.

### GetBy

`func (o *KbStanding) GetBy() string`

GetBy returns the By field if non-nil, zero value otherwise.

### GetByOk

`func (o *KbStanding) GetByOk() (*string, bool)`

GetByOk returns a tuple with the By field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBy

`func (o *KbStanding) SetBy(v string)`

SetBy sets By field to given value.

### HasBy

`func (o *KbStanding) HasBy() bool`

HasBy returns a boolean if a field has been set.

### GetWhy

`func (o *KbStanding) GetWhy() string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *KbStanding) GetWhyOk() (*string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *KbStanding) SetWhy(v string)`

SetWhy sets Why field to given value.

### HasWhy

`func (o *KbStanding) HasWhy() bool`

HasWhy returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


