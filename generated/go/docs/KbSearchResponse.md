# KbSearchResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Results** | [**[]KbPassage**](KbPassage.md) |  | 
**Instructions** | Pointer to [**KbInstructions**](KbInstructions.md) |  | [optional] 
**Lanes** | [**KbSearchResponseLanes**](KbSearchResponseLanes.md) |  | 
**Queries** | **[]string** | The query shapes searched. | 
**Ms** | **float32** |  | 
**Unread** | Pointer to [**[]KbUnread**](KbUnread.md) | Pages this search could not see. Absent when there are none. | [optional] 
**Count** | Pointer to [**[]KbWordCount**](KbWordCount.md) | One for each word of the request&#39;s &#x60;count&#x60;, in its order. | [optional] 

## Methods

### NewKbSearchResponse

`func NewKbSearchResponse(results []KbPassage, lanes KbSearchResponseLanes, queries []string, ms float32, ) *KbSearchResponse`

NewKbSearchResponse instantiates a new KbSearchResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbSearchResponseWithDefaults

`func NewKbSearchResponseWithDefaults() *KbSearchResponse`

NewKbSearchResponseWithDefaults instantiates a new KbSearchResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetResults

`func (o *KbSearchResponse) GetResults() []KbPassage`

GetResults returns the Results field if non-nil, zero value otherwise.

### GetResultsOk

`func (o *KbSearchResponse) GetResultsOk() (*[]KbPassage, bool)`

GetResultsOk returns a tuple with the Results field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResults

`func (o *KbSearchResponse) SetResults(v []KbPassage)`

SetResults sets Results field to given value.


### GetInstructions

`func (o *KbSearchResponse) GetInstructions() KbInstructions`

GetInstructions returns the Instructions field if non-nil, zero value otherwise.

### GetInstructionsOk

`func (o *KbSearchResponse) GetInstructionsOk() (*KbInstructions, bool)`

GetInstructionsOk returns a tuple with the Instructions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstructions

`func (o *KbSearchResponse) SetInstructions(v KbInstructions)`

SetInstructions sets Instructions field to given value.

### HasInstructions

`func (o *KbSearchResponse) HasInstructions() bool`

HasInstructions returns a boolean if a field has been set.

### GetLanes

`func (o *KbSearchResponse) GetLanes() KbSearchResponseLanes`

GetLanes returns the Lanes field if non-nil, zero value otherwise.

### GetLanesOk

`func (o *KbSearchResponse) GetLanesOk() (*KbSearchResponseLanes, bool)`

GetLanesOk returns a tuple with the Lanes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLanes

`func (o *KbSearchResponse) SetLanes(v KbSearchResponseLanes)`

SetLanes sets Lanes field to given value.


### GetQueries

`func (o *KbSearchResponse) GetQueries() []string`

GetQueries returns the Queries field if non-nil, zero value otherwise.

### GetQueriesOk

`func (o *KbSearchResponse) GetQueriesOk() (*[]string, bool)`

GetQueriesOk returns a tuple with the Queries field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQueries

`func (o *KbSearchResponse) SetQueries(v []string)`

SetQueries sets Queries field to given value.


### GetMs

`func (o *KbSearchResponse) GetMs() float32`

GetMs returns the Ms field if non-nil, zero value otherwise.

### GetMsOk

`func (o *KbSearchResponse) GetMsOk() (*float32, bool)`

GetMsOk returns a tuple with the Ms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMs

`func (o *KbSearchResponse) SetMs(v float32)`

SetMs sets Ms field to given value.


### GetUnread

`func (o *KbSearchResponse) GetUnread() []KbUnread`

GetUnread returns the Unread field if non-nil, zero value otherwise.

### GetUnreadOk

`func (o *KbSearchResponse) GetUnreadOk() (*[]KbUnread, bool)`

GetUnreadOk returns a tuple with the Unread field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnread

`func (o *KbSearchResponse) SetUnread(v []KbUnread)`

SetUnread sets Unread field to given value.

### HasUnread

`func (o *KbSearchResponse) HasUnread() bool`

HasUnread returns a boolean if a field has been set.

### GetCount

`func (o *KbSearchResponse) GetCount() []KbWordCount`

GetCount returns the Count field if non-nil, zero value otherwise.

### GetCountOk

`func (o *KbSearchResponse) GetCountOk() (*[]KbWordCount, bool)`

GetCountOk returns a tuple with the Count field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCount

`func (o *KbSearchResponse) SetCount(v []KbWordCount)`

SetCount sets Count field to given value.

### HasCount

`func (o *KbSearchResponse) HasCount() bool`

HasCount returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


