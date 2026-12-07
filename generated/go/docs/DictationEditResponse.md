# DictationEditResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Decision** | [**DictationEditDecision**](DictationEditDecision.md) |  | 
**Confidence** | **float32** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. | 
**Heard** | Pointer to **string** | When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6. | [optional] 
**HeardConfidence** | Pointer to **float32** | How likely &#x60;heard&#x60; was. Since gateway 0.173.6. | [optional] 
**Ms** | Pointer to **float32** |  | [optional] 
**Model** | Pointer to **NullableString** |  | [optional] 
**State** | **string** | The engine&#39;s state: ready, loading, downloading, error or off. | 

## Methods

### NewDictationEditResponse

`func NewDictationEditResponse(decision DictationEditDecision, confidence float32, state string, ) *DictationEditResponse`

NewDictationEditResponse instantiates a new DictationEditResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDictationEditResponseWithDefaults

`func NewDictationEditResponseWithDefaults() *DictationEditResponse`

NewDictationEditResponseWithDefaults instantiates a new DictationEditResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDecision

`func (o *DictationEditResponse) GetDecision() DictationEditDecision`

GetDecision returns the Decision field if non-nil, zero value otherwise.

### GetDecisionOk

`func (o *DictationEditResponse) GetDecisionOk() (*DictationEditDecision, bool)`

GetDecisionOk returns a tuple with the Decision field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDecision

`func (o *DictationEditResponse) SetDecision(v DictationEditDecision)`

SetDecision sets Decision field to given value.


### GetConfidence

`func (o *DictationEditResponse) GetConfidence() float32`

GetConfidence returns the Confidence field if non-nil, zero value otherwise.

### GetConfidenceOk

`func (o *DictationEditResponse) GetConfidenceOk() (*float32, bool)`

GetConfidenceOk returns a tuple with the Confidence field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConfidence

`func (o *DictationEditResponse) SetConfidence(v float32)`

SetConfidence sets Confidence field to given value.


### GetHeard

`func (o *DictationEditResponse) GetHeard() string`

GetHeard returns the Heard field if non-nil, zero value otherwise.

### GetHeardOk

`func (o *DictationEditResponse) GetHeardOk() (*string, bool)`

GetHeardOk returns a tuple with the Heard field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHeard

`func (o *DictationEditResponse) SetHeard(v string)`

SetHeard sets Heard field to given value.

### HasHeard

`func (o *DictationEditResponse) HasHeard() bool`

HasHeard returns a boolean if a field has been set.

### GetHeardConfidence

`func (o *DictationEditResponse) GetHeardConfidence() float32`

GetHeardConfidence returns the HeardConfidence field if non-nil, zero value otherwise.

### GetHeardConfidenceOk

`func (o *DictationEditResponse) GetHeardConfidenceOk() (*float32, bool)`

GetHeardConfidenceOk returns a tuple with the HeardConfidence field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHeardConfidence

`func (o *DictationEditResponse) SetHeardConfidence(v float32)`

SetHeardConfidence sets HeardConfidence field to given value.

### HasHeardConfidence

`func (o *DictationEditResponse) HasHeardConfidence() bool`

HasHeardConfidence returns a boolean if a field has been set.

### GetMs

`func (o *DictationEditResponse) GetMs() float32`

GetMs returns the Ms field if non-nil, zero value otherwise.

### GetMsOk

`func (o *DictationEditResponse) GetMsOk() (*float32, bool)`

GetMsOk returns a tuple with the Ms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMs

`func (o *DictationEditResponse) SetMs(v float32)`

SetMs sets Ms field to given value.

### HasMs

`func (o *DictationEditResponse) HasMs() bool`

HasMs returns a boolean if a field has been set.

### GetModel

`func (o *DictationEditResponse) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *DictationEditResponse) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *DictationEditResponse) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *DictationEditResponse) HasModel() bool`

HasModel returns a boolean if a field has been set.

### SetModelNil

`func (o *DictationEditResponse) SetModelNil(b bool)`

 SetModelNil sets the value for Model to be an explicit nil

### UnsetModel
`func (o *DictationEditResponse) UnsetModel()`

UnsetModel ensures that no value is present for Model, not even an explicit nil
### GetState

`func (o *DictationEditResponse) GetState() string`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *DictationEditResponse) GetStateOk() (*string, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *DictationEditResponse) SetState(v string)`

SetState sets State field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


