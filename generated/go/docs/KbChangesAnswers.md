# KbChangesAnswers

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Same** | Pointer to **[]string** |  | [optional] 
**Changed** | Pointer to [**[]KbChangesAnswersChangedInner**](KbChangesAnswersChangedInner.md) |  | [optional] 
**Cases** | Pointer to [**[]KbChangesAnswersChangedInner**](KbChangesAnswersChangedInner.md) | The same values, for cases worded differently. | [optional] 
**Unknown** | Pointer to **[]string** | One run did not answer for it: nothing is known of a change. | [optional] 

## Methods

### NewKbChangesAnswers

`func NewKbChangesAnswers() *KbChangesAnswers`

NewKbChangesAnswers instantiates a new KbChangesAnswers object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbChangesAnswersWithDefaults

`func NewKbChangesAnswersWithDefaults() *KbChangesAnswers`

NewKbChangesAnswersWithDefaults instantiates a new KbChangesAnswers object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSame

`func (o *KbChangesAnswers) GetSame() []string`

GetSame returns the Same field if non-nil, zero value otherwise.

### GetSameOk

`func (o *KbChangesAnswers) GetSameOk() (*[]string, bool)`

GetSameOk returns a tuple with the Same field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSame

`func (o *KbChangesAnswers) SetSame(v []string)`

SetSame sets Same field to given value.

### HasSame

`func (o *KbChangesAnswers) HasSame() bool`

HasSame returns a boolean if a field has been set.

### GetChanged

`func (o *KbChangesAnswers) GetChanged() []KbChangesAnswersChangedInner`

GetChanged returns the Changed field if non-nil, zero value otherwise.

### GetChangedOk

`func (o *KbChangesAnswers) GetChangedOk() (*[]KbChangesAnswersChangedInner, bool)`

GetChangedOk returns a tuple with the Changed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChanged

`func (o *KbChangesAnswers) SetChanged(v []KbChangesAnswersChangedInner)`

SetChanged sets Changed field to given value.

### HasChanged

`func (o *KbChangesAnswers) HasChanged() bool`

HasChanged returns a boolean if a field has been set.

### GetCases

`func (o *KbChangesAnswers) GetCases() []KbChangesAnswersChangedInner`

GetCases returns the Cases field if non-nil, zero value otherwise.

### GetCasesOk

`func (o *KbChangesAnswers) GetCasesOk() (*[]KbChangesAnswersChangedInner, bool)`

GetCasesOk returns a tuple with the Cases field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCases

`func (o *KbChangesAnswers) SetCases(v []KbChangesAnswersChangedInner)`

SetCases sets Cases field to given value.

### HasCases

`func (o *KbChangesAnswers) HasCases() bool`

HasCases returns a boolean if a field has been set.

### GetUnknown

`func (o *KbChangesAnswers) GetUnknown() []string`

GetUnknown returns the Unknown field if non-nil, zero value otherwise.

### GetUnknownOk

`func (o *KbChangesAnswers) GetUnknownOk() (*[]string, bool)`

GetUnknownOk returns a tuple with the Unknown field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnknown

`func (o *KbChangesAnswers) SetUnknown(v []string)`

SetUnknown sets Unknown field to given value.

### HasUnknown

`func (o *KbChangesAnswers) HasUnknown() bool`

HasUnknown returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


