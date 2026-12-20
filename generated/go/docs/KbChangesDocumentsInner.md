# KbChangesDocumentsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Doc** | **string** |  | 
**Title** | **string** |  | 
**Work** | Pointer to **string** |  | [optional] 
**Is** | **string** |  | 
**Before** | Pointer to **string** | The version it is compared with. | [optional] 
**Holds** | **bool** |  | 
**Same** | **int32** | Statements in both. | 
**Changed** | [**[]KbStatement**](KbStatement.md) |  | 
**Added** | [**[]KbStatement**](KbStatement.md) |  | 
**Removed** | [**[]KbStatement**](KbStatement.md) |  | 
**More** | Pointer to **map[string]int32** |  | [optional] 

## Methods

### NewKbChangesDocumentsInner

`func NewKbChangesDocumentsInner(doc string, title string, is string, holds bool, same int32, changed []KbStatement, added []KbStatement, removed []KbStatement, ) *KbChangesDocumentsInner`

NewKbChangesDocumentsInner instantiates a new KbChangesDocumentsInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbChangesDocumentsInnerWithDefaults

`func NewKbChangesDocumentsInnerWithDefaults() *KbChangesDocumentsInner`

NewKbChangesDocumentsInnerWithDefaults instantiates a new KbChangesDocumentsInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDoc

`func (o *KbChangesDocumentsInner) GetDoc() string`

GetDoc returns the Doc field if non-nil, zero value otherwise.

### GetDocOk

`func (o *KbChangesDocumentsInner) GetDocOk() (*string, bool)`

GetDocOk returns a tuple with the Doc field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoc

`func (o *KbChangesDocumentsInner) SetDoc(v string)`

SetDoc sets Doc field to given value.


### GetTitle

`func (o *KbChangesDocumentsInner) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbChangesDocumentsInner) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbChangesDocumentsInner) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetWork

`func (o *KbChangesDocumentsInner) GetWork() string`

GetWork returns the Work field if non-nil, zero value otherwise.

### GetWorkOk

`func (o *KbChangesDocumentsInner) GetWorkOk() (*string, bool)`

GetWorkOk returns a tuple with the Work field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWork

`func (o *KbChangesDocumentsInner) SetWork(v string)`

SetWork sets Work field to given value.

### HasWork

`func (o *KbChangesDocumentsInner) HasWork() bool`

HasWork returns a boolean if a field has been set.

### GetIs

`func (o *KbChangesDocumentsInner) GetIs() string`

GetIs returns the Is field if non-nil, zero value otherwise.

### GetIsOk

`func (o *KbChangesDocumentsInner) GetIsOk() (*string, bool)`

GetIsOk returns a tuple with the Is field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIs

`func (o *KbChangesDocumentsInner) SetIs(v string)`

SetIs sets Is field to given value.


### GetBefore

`func (o *KbChangesDocumentsInner) GetBefore() string`

GetBefore returns the Before field if non-nil, zero value otherwise.

### GetBeforeOk

`func (o *KbChangesDocumentsInner) GetBeforeOk() (*string, bool)`

GetBeforeOk returns a tuple with the Before field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBefore

`func (o *KbChangesDocumentsInner) SetBefore(v string)`

SetBefore sets Before field to given value.

### HasBefore

`func (o *KbChangesDocumentsInner) HasBefore() bool`

HasBefore returns a boolean if a field has been set.

### GetHolds

`func (o *KbChangesDocumentsInner) GetHolds() bool`

GetHolds returns the Holds field if non-nil, zero value otherwise.

### GetHoldsOk

`func (o *KbChangesDocumentsInner) GetHoldsOk() (*bool, bool)`

GetHoldsOk returns a tuple with the Holds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHolds

`func (o *KbChangesDocumentsInner) SetHolds(v bool)`

SetHolds sets Holds field to given value.


### GetSame

`func (o *KbChangesDocumentsInner) GetSame() int32`

GetSame returns the Same field if non-nil, zero value otherwise.

### GetSameOk

`func (o *KbChangesDocumentsInner) GetSameOk() (*int32, bool)`

GetSameOk returns a tuple with the Same field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSame

`func (o *KbChangesDocumentsInner) SetSame(v int32)`

SetSame sets Same field to given value.


### GetChanged

`func (o *KbChangesDocumentsInner) GetChanged() []KbStatement`

GetChanged returns the Changed field if non-nil, zero value otherwise.

### GetChangedOk

`func (o *KbChangesDocumentsInner) GetChangedOk() (*[]KbStatement, bool)`

GetChangedOk returns a tuple with the Changed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChanged

`func (o *KbChangesDocumentsInner) SetChanged(v []KbStatement)`

SetChanged sets Changed field to given value.


### GetAdded

`func (o *KbChangesDocumentsInner) GetAdded() []KbStatement`

GetAdded returns the Added field if non-nil, zero value otherwise.

### GetAddedOk

`func (o *KbChangesDocumentsInner) GetAddedOk() (*[]KbStatement, bool)`

GetAddedOk returns a tuple with the Added field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAdded

`func (o *KbChangesDocumentsInner) SetAdded(v []KbStatement)`

SetAdded sets Added field to given value.


### GetRemoved

`func (o *KbChangesDocumentsInner) GetRemoved() []KbStatement`

GetRemoved returns the Removed field if non-nil, zero value otherwise.

### GetRemovedOk

`func (o *KbChangesDocumentsInner) GetRemovedOk() (*[]KbStatement, bool)`

GetRemovedOk returns a tuple with the Removed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRemoved

`func (o *KbChangesDocumentsInner) SetRemoved(v []KbStatement)`

SetRemoved sets Removed field to given value.


### GetMore

`func (o *KbChangesDocumentsInner) GetMore() map[string]int32`

GetMore returns the More field if non-nil, zero value otherwise.

### GetMoreOk

`func (o *KbChangesDocumentsInner) GetMoreOk() (*map[string]int32, bool)`

GetMoreOk returns a tuple with the More field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMore

`func (o *KbChangesDocumentsInner) SetMore(v map[string]int32)`

SetMore sets More field to given value.

### HasMore

`func (o *KbChangesDocumentsInner) HasMore() bool`

HasMore returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


