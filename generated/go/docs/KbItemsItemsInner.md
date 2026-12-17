# KbItemsItemsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | A document&#39;s id, or a record&#39;s (&#x60;meeting:…&#x60;, &#x60;note:…&#x60;, &#x60;chat:…&#x60;). | 
**Title** | **string** |  | 
**Type** | **string** |  | 
**Date** | Pointer to **int64** |  | [optional] 

## Methods

### NewKbItemsItemsInner

`func NewKbItemsItemsInner(id string, title string, type_ string, ) *KbItemsItemsInner`

NewKbItemsItemsInner instantiates a new KbItemsItemsInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbItemsItemsInnerWithDefaults

`func NewKbItemsItemsInnerWithDefaults() *KbItemsItemsInner`

NewKbItemsItemsInnerWithDefaults instantiates a new KbItemsItemsInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbItemsItemsInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbItemsItemsInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbItemsItemsInner) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *KbItemsItemsInner) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbItemsItemsInner) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbItemsItemsInner) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetType

`func (o *KbItemsItemsInner) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *KbItemsItemsInner) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *KbItemsItemsInner) SetType(v string)`

SetType sets Type field to given value.


### GetDate

`func (o *KbItemsItemsInner) GetDate() int64`

GetDate returns the Date field if non-nil, zero value otherwise.

### GetDateOk

`func (o *KbItemsItemsInner) GetDateOk() (*int64, bool)`

GetDateOk returns a tuple with the Date field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDate

`func (o *KbItemsItemsInner) SetDate(v int64)`

SetDate sets Date field to given value.

### HasDate

`func (o *KbItemsItemsInner) HasDate() bool`

HasDate returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


