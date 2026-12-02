# KbList

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Cards** | Pointer to [**[]KbCard**](KbCard.md) | With &#x60;view&#x3D;card&#x60; (gateway 0.147.0). | [optional] 
**Remote** | Pointer to [**[]KbListRemoteInner**](KbListRemoteInner.md) | With &#x60;view&#x3D;card&#x60;, for the owner: each configured gateway&#39;s bases, or why it did not answer. | [optional] 
**Kbs** | Pointer to [**[]KbListKbsInner**](KbListKbsInner.md) |  | [optional] 

## Methods

### NewKbList

`func NewKbList() *KbList`

NewKbList instantiates a new KbList object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbListWithDefaults

`func NewKbListWithDefaults() *KbList`

NewKbListWithDefaults instantiates a new KbList object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetCards

`func (o *KbList) GetCards() []KbCard`

GetCards returns the Cards field if non-nil, zero value otherwise.

### GetCardsOk

`func (o *KbList) GetCardsOk() (*[]KbCard, bool)`

GetCardsOk returns a tuple with the Cards field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCards

`func (o *KbList) SetCards(v []KbCard)`

SetCards sets Cards field to given value.

### HasCards

`func (o *KbList) HasCards() bool`

HasCards returns a boolean if a field has been set.

### GetRemote

`func (o *KbList) GetRemote() []KbListRemoteInner`

GetRemote returns the Remote field if non-nil, zero value otherwise.

### GetRemoteOk

`func (o *KbList) GetRemoteOk() (*[]KbListRemoteInner, bool)`

GetRemoteOk returns a tuple with the Remote field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRemote

`func (o *KbList) SetRemote(v []KbListRemoteInner)`

SetRemote sets Remote field to given value.

### HasRemote

`func (o *KbList) HasRemote() bool`

HasRemote returns a boolean if a field has been set.

### GetKbs

`func (o *KbList) GetKbs() []KbListKbsInner`

GetKbs returns the Kbs field if non-nil, zero value otherwise.

### GetKbsOk

`func (o *KbList) GetKbsOk() (*[]KbListKbsInner, bool)`

GetKbsOk returns a tuple with the Kbs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKbs

`func (o *KbList) SetKbs(v []KbListKbsInner)`

SetKbs sets Kbs field to given value.

### HasKbs

`func (o *KbList) HasKbs() bool`

HasKbs returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


