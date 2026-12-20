# KbGuide

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** |  | 
**Title** | **string** |  | 
**Pages** | **string** | &#x60;161-181&#x60;. | 
**Entries** | **int32** |  | 
**Points** | **int32** | How many of its entries are in the document. | 
**By** | **string** |  | 
**False** | Pointer to **bool** | Found, and left out by a person. | [optional] 
**Sample** | Pointer to **[]string** |  | [optional] 

## Methods

### NewKbGuide

`func NewKbGuide(kind string, title string, pages string, entries int32, points int32, by string, ) *KbGuide`

NewKbGuide instantiates a new KbGuide object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbGuideWithDefaults

`func NewKbGuideWithDefaults() *KbGuide`

NewKbGuideWithDefaults instantiates a new KbGuide object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *KbGuide) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *KbGuide) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *KbGuide) SetKind(v string)`

SetKind sets Kind field to given value.


### GetTitle

`func (o *KbGuide) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbGuide) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbGuide) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetPages

`func (o *KbGuide) GetPages() string`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *KbGuide) GetPagesOk() (*string, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *KbGuide) SetPages(v string)`

SetPages sets Pages field to given value.


### GetEntries

`func (o *KbGuide) GetEntries() int32`

GetEntries returns the Entries field if non-nil, zero value otherwise.

### GetEntriesOk

`func (o *KbGuide) GetEntriesOk() (*int32, bool)`

GetEntriesOk returns a tuple with the Entries field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEntries

`func (o *KbGuide) SetEntries(v int32)`

SetEntries sets Entries field to given value.


### GetPoints

`func (o *KbGuide) GetPoints() int32`

GetPoints returns the Points field if non-nil, zero value otherwise.

### GetPointsOk

`func (o *KbGuide) GetPointsOk() (*int32, bool)`

GetPointsOk returns a tuple with the Points field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPoints

`func (o *KbGuide) SetPoints(v int32)`

SetPoints sets Points field to given value.


### GetBy

`func (o *KbGuide) GetBy() string`

GetBy returns the By field if non-nil, zero value otherwise.

### GetByOk

`func (o *KbGuide) GetByOk() (*string, bool)`

GetByOk returns a tuple with the By field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBy

`func (o *KbGuide) SetBy(v string)`

SetBy sets By field to given value.


### GetFalse

`func (o *KbGuide) GetFalse() bool`

GetFalse returns the False field if non-nil, zero value otherwise.

### GetFalseOk

`func (o *KbGuide) GetFalseOk() (*bool, bool)`

GetFalseOk returns a tuple with the False field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFalse

`func (o *KbGuide) SetFalse(v bool)`

SetFalse sets False field to given value.

### HasFalse

`func (o *KbGuide) HasFalse() bool`

HasFalse returns a boolean if a field has been set.

### GetSample

`func (o *KbGuide) GetSample() []string`

GetSample returns the Sample field if non-nil, zero value otherwise.

### GetSampleOk

`func (o *KbGuide) GetSampleOk() (*[]string, bool)`

GetSampleOk returns a tuple with the Sample field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSample

`func (o *KbGuide) SetSample(v []string)`

SetSample sets Sample field to given value.

### HasSample

`func (o *KbGuide) HasSample() bool`

HasSample returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


