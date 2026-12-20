# KbRun

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Schema** | Pointer to **map[string]interface{}** |  | [optional] 
**Fields** | Pointer to [**[]KbExtractField**](KbExtractField.md) |  | [optional] 
**Answers** | Pointer to [**[]KbExtractResult**](KbExtractResult.md) |  | [optional] 

## Methods

### NewKbRun

`func NewKbRun() *KbRun`

NewKbRun instantiates a new KbRun object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbRunWithDefaults

`func NewKbRunWithDefaults() *KbRun`

NewKbRunWithDefaults instantiates a new KbRun object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSchema

`func (o *KbRun) GetSchema() map[string]interface{}`

GetSchema returns the Schema field if non-nil, zero value otherwise.

### GetSchemaOk

`func (o *KbRun) GetSchemaOk() (*map[string]interface{}, bool)`

GetSchemaOk returns a tuple with the Schema field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSchema

`func (o *KbRun) SetSchema(v map[string]interface{})`

SetSchema sets Schema field to given value.

### HasSchema

`func (o *KbRun) HasSchema() bool`

HasSchema returns a boolean if a field has been set.

### GetFields

`func (o *KbRun) GetFields() []KbExtractField`

GetFields returns the Fields field if non-nil, zero value otherwise.

### GetFieldsOk

`func (o *KbRun) GetFieldsOk() (*[]KbExtractField, bool)`

GetFieldsOk returns a tuple with the Fields field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFields

`func (o *KbRun) SetFields(v []KbExtractField)`

SetFields sets Fields field to given value.

### HasFields

`func (o *KbRun) HasFields() bool`

HasFields returns a boolean if a field has been set.

### GetAnswers

`func (o *KbRun) GetAnswers() []KbExtractResult`

GetAnswers returns the Answers field if non-nil, zero value otherwise.

### GetAnswersOk

`func (o *KbRun) GetAnswersOk() (*[]KbExtractResult, bool)`

GetAnswersOk returns a tuple with the Answers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAnswers

`func (o *KbRun) SetAnswers(v []KbExtractResult)`

SetAnswers sets Answers field to given value.

### HasAnswers

`func (o *KbRun) HasAnswers() bool`

HasAnswers returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


