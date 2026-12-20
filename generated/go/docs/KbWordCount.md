# KbWordCount

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Word** | **string** |  | 
**Places** | **int32** | How often it stands in the passages. | 
**Pages** | **int32** | On how many pages. | 
**True** | Pointer to **[]int32** | The first of those pages. | [optional] 
**Forms** | [**[]KbWordCountFormsInner**](KbWordCountFormsInner.md) | The word with what is joined to it (&#x60;LR3&#x60;, &#x60;LR3-40 (M)&#x60;), the most frequent first. | 
**More** | Pointer to **int32** | Forms not listed. | [optional] 

## Methods

### NewKbWordCount

`func NewKbWordCount(word string, places int32, pages int32, forms []KbWordCountFormsInner, ) *KbWordCount`

NewKbWordCount instantiates a new KbWordCount object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbWordCountWithDefaults

`func NewKbWordCountWithDefaults() *KbWordCount`

NewKbWordCountWithDefaults instantiates a new KbWordCount object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetWord

`func (o *KbWordCount) GetWord() string`

GetWord returns the Word field if non-nil, zero value otherwise.

### GetWordOk

`func (o *KbWordCount) GetWordOk() (*string, bool)`

GetWordOk returns a tuple with the Word field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWord

`func (o *KbWordCount) SetWord(v string)`

SetWord sets Word field to given value.


### GetPlaces

`func (o *KbWordCount) GetPlaces() int32`

GetPlaces returns the Places field if non-nil, zero value otherwise.

### GetPlacesOk

`func (o *KbWordCount) GetPlacesOk() (*int32, bool)`

GetPlacesOk returns a tuple with the Places field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPlaces

`func (o *KbWordCount) SetPlaces(v int32)`

SetPlaces sets Places field to given value.


### GetPages

`func (o *KbWordCount) GetPages() int32`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *KbWordCount) GetPagesOk() (*int32, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *KbWordCount) SetPages(v int32)`

SetPages sets Pages field to given value.


### GetTrue

`func (o *KbWordCount) GetTrue() []int32`

GetTrue returns the True field if non-nil, zero value otherwise.

### GetTrueOk

`func (o *KbWordCount) GetTrueOk() (*[]int32, bool)`

GetTrueOk returns a tuple with the True field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTrue

`func (o *KbWordCount) SetTrue(v []int32)`

SetTrue sets True field to given value.

### HasTrue

`func (o *KbWordCount) HasTrue() bool`

HasTrue returns a boolean if a field has been set.

### GetForms

`func (o *KbWordCount) GetForms() []KbWordCountFormsInner`

GetForms returns the Forms field if non-nil, zero value otherwise.

### GetFormsOk

`func (o *KbWordCount) GetFormsOk() (*[]KbWordCountFormsInner, bool)`

GetFormsOk returns a tuple with the Forms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetForms

`func (o *KbWordCount) SetForms(v []KbWordCountFormsInner)`

SetForms sets Forms field to given value.


### GetMore

`func (o *KbWordCount) GetMore() int32`

GetMore returns the More field if non-nil, zero value otherwise.

### GetMoreOk

`func (o *KbWordCount) GetMoreOk() (*int32, bool)`

GetMoreOk returns a tuple with the More field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMore

`func (o *KbWordCount) SetMore(v int32)`

SetMore sets More field to given value.

### HasMore

`func (o *KbWordCount) HasMore() bool`

HasMore returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


