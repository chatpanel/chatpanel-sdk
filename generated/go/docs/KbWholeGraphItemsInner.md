# KbWholeGraphItemsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Label** | **string** | Its title. | 
**Type** | Pointer to **string** |  | [optional] 
**Kind** | **string** |  | 
**Date** | Pointer to **int64** |  | [optional] 
**Near** | Pointer to **[]string** | Ids of &#x60;nodes&#x60;, the ones it is most about first. | [optional] 

## Methods

### NewKbWholeGraphItemsInner

`func NewKbWholeGraphItemsInner(id string, label string, kind string, ) *KbWholeGraphItemsInner`

NewKbWholeGraphItemsInner instantiates a new KbWholeGraphItemsInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbWholeGraphItemsInnerWithDefaults

`func NewKbWholeGraphItemsInnerWithDefaults() *KbWholeGraphItemsInner`

NewKbWholeGraphItemsInnerWithDefaults instantiates a new KbWholeGraphItemsInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbWholeGraphItemsInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbWholeGraphItemsInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbWholeGraphItemsInner) SetId(v string)`

SetId sets Id field to given value.


### GetLabel

`func (o *KbWholeGraphItemsInner) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *KbWholeGraphItemsInner) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *KbWholeGraphItemsInner) SetLabel(v string)`

SetLabel sets Label field to given value.


### GetType

`func (o *KbWholeGraphItemsInner) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *KbWholeGraphItemsInner) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *KbWholeGraphItemsInner) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *KbWholeGraphItemsInner) HasType() bool`

HasType returns a boolean if a field has been set.

### GetKind

`func (o *KbWholeGraphItemsInner) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *KbWholeGraphItemsInner) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *KbWholeGraphItemsInner) SetKind(v string)`

SetKind sets Kind field to given value.


### GetDate

`func (o *KbWholeGraphItemsInner) GetDate() int64`

GetDate returns the Date field if non-nil, zero value otherwise.

### GetDateOk

`func (o *KbWholeGraphItemsInner) GetDateOk() (*int64, bool)`

GetDateOk returns a tuple with the Date field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDate

`func (o *KbWholeGraphItemsInner) SetDate(v int64)`

SetDate sets Date field to given value.

### HasDate

`func (o *KbWholeGraphItemsInner) HasDate() bool`

HasDate returns a boolean if a field has been set.

### GetNear

`func (o *KbWholeGraphItemsInner) GetNear() []string`

GetNear returns the Near field if non-nil, zero value otherwise.

### GetNearOk

`func (o *KbWholeGraphItemsInner) GetNearOk() (*[]string, bool)`

GetNearOk returns a tuple with the Near field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNear

`func (o *KbWholeGraphItemsInner) SetNear(v []string)`

SetNear sets Near field to given value.

### HasNear

`func (o *KbWholeGraphItemsInner) HasNear() bool`

HasNear returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


