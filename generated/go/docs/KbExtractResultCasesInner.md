# KbExtractResultCasesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Case** | **string** |  | 
**State** | **string** |  | 
**Passages** | Pointer to **[]string** | With no &#x60;model&#x60;: the passages that name this case and answer the field. Empty with &#x60;general&#x60;: only rules for all cases were found. | [optional] 

## Methods

### NewKbExtractResultCasesInner

`func NewKbExtractResultCasesInner(case_ string, state string, ) *KbExtractResultCasesInner`

NewKbExtractResultCasesInner instantiates a new KbExtractResultCasesInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractResultCasesInnerWithDefaults

`func NewKbExtractResultCasesInnerWithDefaults() *KbExtractResultCasesInner`

NewKbExtractResultCasesInnerWithDefaults instantiates a new KbExtractResultCasesInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetCase

`func (o *KbExtractResultCasesInner) GetCase() string`

GetCase returns the Case field if non-nil, zero value otherwise.

### GetCaseOk

`func (o *KbExtractResultCasesInner) GetCaseOk() (*string, bool)`

GetCaseOk returns a tuple with the Case field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCase

`func (o *KbExtractResultCasesInner) SetCase(v string)`

SetCase sets Case field to given value.


### GetState

`func (o *KbExtractResultCasesInner) GetState() string`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *KbExtractResultCasesInner) GetStateOk() (*string, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *KbExtractResultCasesInner) SetState(v string)`

SetState sets State field to given value.


### GetPassages

`func (o *KbExtractResultCasesInner) GetPassages() []string`

GetPassages returns the Passages field if non-nil, zero value otherwise.

### GetPassagesOk

`func (o *KbExtractResultCasesInner) GetPassagesOk() (*[]string, bool)`

GetPassagesOk returns a tuple with the Passages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPassages

`func (o *KbExtractResultCasesInner) SetPassages(v []string)`

SetPassages sets Passages field to given value.

### HasPassages

`func (o *KbExtractResultCasesInner) HasPassages() bool`

HasPassages returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


