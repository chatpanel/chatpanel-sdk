# KbItems

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Total** | **int32** | How many match, over every page. | 
**Items** | [**[]KbItemsItemsInner**](KbItemsItemsInner.md) |  | 

## Methods

### NewKbItems

`func NewKbItems(total int32, items []KbItemsItemsInner, ) *KbItems`

NewKbItems instantiates a new KbItems object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbItemsWithDefaults

`func NewKbItemsWithDefaults() *KbItems`

NewKbItemsWithDefaults instantiates a new KbItems object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTotal

`func (o *KbItems) GetTotal() int32`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *KbItems) GetTotalOk() (*int32, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *KbItems) SetTotal(v int32)`

SetTotal sets Total field to given value.


### GetItems

`func (o *KbItems) GetItems() []KbItemsItemsInner`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *KbItems) GetItemsOk() (*[]KbItemsItemsInner, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *KbItems) SetItems(v []KbItemsItemsInner)`

SetItems sets Items field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


