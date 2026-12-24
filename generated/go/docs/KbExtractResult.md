# KbExtractResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**State** | **string** | &#x60;rule&#x60;: no number is stated, and &#x60;rules&#x60; says how it is set (gateway 0.261.0+). | 
**Values** | [**[]KbExtractValue**](KbExtractValue.md) |  | 
**Rules** | Pointer to [**[]KbExtractValue**](KbExtractValue.md) | For a number: what the documents state in words in its place, each quoted and cited; &#x60;value&#x60; is those words. | [optional] 
**Rejected** | [**[]KbExtractValue**](KbExtractValue.md) |  | 
**Passages** | [**[]KbExtractCite**](KbExtractCite.md) |  | 
**Error** | Pointer to **string** |  | [optional] 
**SameAs** | Pointer to **string** | Answered by this field&#39;s lookup. | [optional] 
**Needs** | Pointer to [**[]KbNeed**](KbNeed.md) |  | [optional] 
**Cases** | Pointer to [**[]KbExtractResultCasesInner**](KbExtractResultCasesInner.md) | With &#x60;cases&#x60; asked: each by its state. &#x60;general&#x60;: no value of its own, and one that is limited to no case. | [optional] 
**More** | Pointer to **bool** | Its passages or its time ran out while they were still giving values: there may be more than these. | [optional] 
**Trace** | [**KbExtractResultTrace**](KbExtractResultTrace.md) |  | 

## Methods

### NewKbExtractResult

`func NewKbExtractResult(id string, title string, state string, values []KbExtractValue, rejected []KbExtractValue, passages []KbExtractCite, trace KbExtractResultTrace, ) *KbExtractResult`

NewKbExtractResult instantiates a new KbExtractResult object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractResultWithDefaults

`func NewKbExtractResultWithDefaults() *KbExtractResult`

NewKbExtractResultWithDefaults instantiates a new KbExtractResult object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbExtractResult) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbExtractResult) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbExtractResult) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *KbExtractResult) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbExtractResult) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbExtractResult) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetState

`func (o *KbExtractResult) GetState() string`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *KbExtractResult) GetStateOk() (*string, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *KbExtractResult) SetState(v string)`

SetState sets State field to given value.


### GetValues

`func (o *KbExtractResult) GetValues() []KbExtractValue`

GetValues returns the Values field if non-nil, zero value otherwise.

### GetValuesOk

`func (o *KbExtractResult) GetValuesOk() (*[]KbExtractValue, bool)`

GetValuesOk returns a tuple with the Values field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValues

`func (o *KbExtractResult) SetValues(v []KbExtractValue)`

SetValues sets Values field to given value.


### GetRules

`func (o *KbExtractResult) GetRules() []KbExtractValue`

GetRules returns the Rules field if non-nil, zero value otherwise.

### GetRulesOk

`func (o *KbExtractResult) GetRulesOk() (*[]KbExtractValue, bool)`

GetRulesOk returns a tuple with the Rules field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRules

`func (o *KbExtractResult) SetRules(v []KbExtractValue)`

SetRules sets Rules field to given value.

### HasRules

`func (o *KbExtractResult) HasRules() bool`

HasRules returns a boolean if a field has been set.

### GetRejected

`func (o *KbExtractResult) GetRejected() []KbExtractValue`

GetRejected returns the Rejected field if non-nil, zero value otherwise.

### GetRejectedOk

`func (o *KbExtractResult) GetRejectedOk() (*[]KbExtractValue, bool)`

GetRejectedOk returns a tuple with the Rejected field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRejected

`func (o *KbExtractResult) SetRejected(v []KbExtractValue)`

SetRejected sets Rejected field to given value.


### GetPassages

`func (o *KbExtractResult) GetPassages() []KbExtractCite`

GetPassages returns the Passages field if non-nil, zero value otherwise.

### GetPassagesOk

`func (o *KbExtractResult) GetPassagesOk() (*[]KbExtractCite, bool)`

GetPassagesOk returns a tuple with the Passages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPassages

`func (o *KbExtractResult) SetPassages(v []KbExtractCite)`

SetPassages sets Passages field to given value.


### GetError

`func (o *KbExtractResult) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *KbExtractResult) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *KbExtractResult) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *KbExtractResult) HasError() bool`

HasError returns a boolean if a field has been set.

### GetSameAs

`func (o *KbExtractResult) GetSameAs() string`

GetSameAs returns the SameAs field if non-nil, zero value otherwise.

### GetSameAsOk

`func (o *KbExtractResult) GetSameAsOk() (*string, bool)`

GetSameAsOk returns a tuple with the SameAs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSameAs

`func (o *KbExtractResult) SetSameAs(v string)`

SetSameAs sets SameAs field to given value.

### HasSameAs

`func (o *KbExtractResult) HasSameAs() bool`

HasSameAs returns a boolean if a field has been set.

### GetNeeds

`func (o *KbExtractResult) GetNeeds() []KbNeed`

GetNeeds returns the Needs field if non-nil, zero value otherwise.

### GetNeedsOk

`func (o *KbExtractResult) GetNeedsOk() (*[]KbNeed, bool)`

GetNeedsOk returns a tuple with the Needs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNeeds

`func (o *KbExtractResult) SetNeeds(v []KbNeed)`

SetNeeds sets Needs field to given value.

### HasNeeds

`func (o *KbExtractResult) HasNeeds() bool`

HasNeeds returns a boolean if a field has been set.

### GetCases

`func (o *KbExtractResult) GetCases() []KbExtractResultCasesInner`

GetCases returns the Cases field if non-nil, zero value otherwise.

### GetCasesOk

`func (o *KbExtractResult) GetCasesOk() (*[]KbExtractResultCasesInner, bool)`

GetCasesOk returns a tuple with the Cases field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCases

`func (o *KbExtractResult) SetCases(v []KbExtractResultCasesInner)`

SetCases sets Cases field to given value.

### HasCases

`func (o *KbExtractResult) HasCases() bool`

HasCases returns a boolean if a field has been set.

### GetMore

`func (o *KbExtractResult) GetMore() bool`

GetMore returns the More field if non-nil, zero value otherwise.

### GetMoreOk

`func (o *KbExtractResult) GetMoreOk() (*bool, bool)`

GetMoreOk returns a tuple with the More field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMore

`func (o *KbExtractResult) SetMore(v bool)`

SetMore sets More field to given value.

### HasMore

`func (o *KbExtractResult) HasMore() bool`

HasMore returns a boolean if a field has been set.

### GetTrace

`func (o *KbExtractResult) GetTrace() KbExtractResultTrace`

GetTrace returns the Trace field if non-nil, zero value otherwise.

### GetTraceOk

`func (o *KbExtractResult) GetTraceOk() (*KbExtractResultTrace, bool)`

GetTraceOk returns a tuple with the Trace field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTrace

`func (o *KbExtractResult) SetTrace(v KbExtractResultTrace)`

SetTrace sets Trace field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


