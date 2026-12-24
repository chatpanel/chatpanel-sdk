# KbExtractFrameField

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

### NewKbExtractFrameField

`func NewKbExtractFrameField(id string, title string, state string, values []KbExtractValue, rejected []KbExtractValue, passages []KbExtractCite, trace KbExtractResultTrace, ) *KbExtractFrameField`

NewKbExtractFrameField instantiates a new KbExtractFrameField object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractFrameFieldWithDefaults

`func NewKbExtractFrameFieldWithDefaults() *KbExtractFrameField`

NewKbExtractFrameFieldWithDefaults instantiates a new KbExtractFrameField object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbExtractFrameField) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbExtractFrameField) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbExtractFrameField) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *KbExtractFrameField) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbExtractFrameField) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbExtractFrameField) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetState

`func (o *KbExtractFrameField) GetState() string`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *KbExtractFrameField) GetStateOk() (*string, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *KbExtractFrameField) SetState(v string)`

SetState sets State field to given value.


### GetValues

`func (o *KbExtractFrameField) GetValues() []KbExtractValue`

GetValues returns the Values field if non-nil, zero value otherwise.

### GetValuesOk

`func (o *KbExtractFrameField) GetValuesOk() (*[]KbExtractValue, bool)`

GetValuesOk returns a tuple with the Values field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValues

`func (o *KbExtractFrameField) SetValues(v []KbExtractValue)`

SetValues sets Values field to given value.


### GetRules

`func (o *KbExtractFrameField) GetRules() []KbExtractValue`

GetRules returns the Rules field if non-nil, zero value otherwise.

### GetRulesOk

`func (o *KbExtractFrameField) GetRulesOk() (*[]KbExtractValue, bool)`

GetRulesOk returns a tuple with the Rules field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRules

`func (o *KbExtractFrameField) SetRules(v []KbExtractValue)`

SetRules sets Rules field to given value.

### HasRules

`func (o *KbExtractFrameField) HasRules() bool`

HasRules returns a boolean if a field has been set.

### GetRejected

`func (o *KbExtractFrameField) GetRejected() []KbExtractValue`

GetRejected returns the Rejected field if non-nil, zero value otherwise.

### GetRejectedOk

`func (o *KbExtractFrameField) GetRejectedOk() (*[]KbExtractValue, bool)`

GetRejectedOk returns a tuple with the Rejected field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRejected

`func (o *KbExtractFrameField) SetRejected(v []KbExtractValue)`

SetRejected sets Rejected field to given value.


### GetPassages

`func (o *KbExtractFrameField) GetPassages() []KbExtractCite`

GetPassages returns the Passages field if non-nil, zero value otherwise.

### GetPassagesOk

`func (o *KbExtractFrameField) GetPassagesOk() (*[]KbExtractCite, bool)`

GetPassagesOk returns a tuple with the Passages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPassages

`func (o *KbExtractFrameField) SetPassages(v []KbExtractCite)`

SetPassages sets Passages field to given value.


### GetError

`func (o *KbExtractFrameField) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *KbExtractFrameField) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *KbExtractFrameField) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *KbExtractFrameField) HasError() bool`

HasError returns a boolean if a field has been set.

### GetSameAs

`func (o *KbExtractFrameField) GetSameAs() string`

GetSameAs returns the SameAs field if non-nil, zero value otherwise.

### GetSameAsOk

`func (o *KbExtractFrameField) GetSameAsOk() (*string, bool)`

GetSameAsOk returns a tuple with the SameAs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSameAs

`func (o *KbExtractFrameField) SetSameAs(v string)`

SetSameAs sets SameAs field to given value.

### HasSameAs

`func (o *KbExtractFrameField) HasSameAs() bool`

HasSameAs returns a boolean if a field has been set.

### GetNeeds

`func (o *KbExtractFrameField) GetNeeds() []KbNeed`

GetNeeds returns the Needs field if non-nil, zero value otherwise.

### GetNeedsOk

`func (o *KbExtractFrameField) GetNeedsOk() (*[]KbNeed, bool)`

GetNeedsOk returns a tuple with the Needs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNeeds

`func (o *KbExtractFrameField) SetNeeds(v []KbNeed)`

SetNeeds sets Needs field to given value.

### HasNeeds

`func (o *KbExtractFrameField) HasNeeds() bool`

HasNeeds returns a boolean if a field has been set.

### GetCases

`func (o *KbExtractFrameField) GetCases() []KbExtractResultCasesInner`

GetCases returns the Cases field if non-nil, zero value otherwise.

### GetCasesOk

`func (o *KbExtractFrameField) GetCasesOk() (*[]KbExtractResultCasesInner, bool)`

GetCasesOk returns a tuple with the Cases field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCases

`func (o *KbExtractFrameField) SetCases(v []KbExtractResultCasesInner)`

SetCases sets Cases field to given value.

### HasCases

`func (o *KbExtractFrameField) HasCases() bool`

HasCases returns a boolean if a field has been set.

### GetMore

`func (o *KbExtractFrameField) GetMore() bool`

GetMore returns the More field if non-nil, zero value otherwise.

### GetMoreOk

`func (o *KbExtractFrameField) GetMoreOk() (*bool, bool)`

GetMoreOk returns a tuple with the More field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMore

`func (o *KbExtractFrameField) SetMore(v bool)`

SetMore sets More field to given value.

### HasMore

`func (o *KbExtractFrameField) HasMore() bool`

HasMore returns a boolean if a field has been set.

### GetTrace

`func (o *KbExtractFrameField) GetTrace() KbExtractResultTrace`

GetTrace returns the Trace field if non-nil, zero value otherwise.

### GetTraceOk

`func (o *KbExtractFrameField) GetTraceOk() (*KbExtractResultTrace, bool)`

GetTraceOk returns a tuple with the Trace field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTrace

`func (o *KbExtractFrameField) SetTrace(v KbExtractResultTrace)`

SetTrace sets Trace field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


