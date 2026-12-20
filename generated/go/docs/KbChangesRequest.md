# KbChangesRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Since** | Pointer to [**KbChangesRequestSince**](KbChangesRequestSince.md) |  | [optional] 
**Docs** | Pointer to **[]string** | Only these documents, whenever they were added. | [optional] 
**Limit** | Pointer to **int32** | Statements listed per document and kind; &#x60;more&#x60; counts the rest. | [optional] [default to 50]
**Schema** | Pointer to **map[string]interface{}** | The schema as it is now. | [optional] 
**Fields** | Pointer to [**[]KbExtractField**](KbExtractField.md) |  | [optional] 
**Before** | Pointer to [**KbRun**](KbRun.md) |  | [optional] 
**Answers** | Pointer to [**[]KbExtractResult**](KbExtractResult.md) | A new run, to compare with &#x60;before.answers&#x60;. | [optional] 

## Methods

### NewKbChangesRequest

`func NewKbChangesRequest() *KbChangesRequest`

NewKbChangesRequest instantiates a new KbChangesRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbChangesRequestWithDefaults

`func NewKbChangesRequestWithDefaults() *KbChangesRequest`

NewKbChangesRequestWithDefaults instantiates a new KbChangesRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSince

`func (o *KbChangesRequest) GetSince() KbChangesRequestSince`

GetSince returns the Since field if non-nil, zero value otherwise.

### GetSinceOk

`func (o *KbChangesRequest) GetSinceOk() (*KbChangesRequestSince, bool)`

GetSinceOk returns a tuple with the Since field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSince

`func (o *KbChangesRequest) SetSince(v KbChangesRequestSince)`

SetSince sets Since field to given value.

### HasSince

`func (o *KbChangesRequest) HasSince() bool`

HasSince returns a boolean if a field has been set.

### GetDocs

`func (o *KbChangesRequest) GetDocs() []string`

GetDocs returns the Docs field if non-nil, zero value otherwise.

### GetDocsOk

`func (o *KbChangesRequest) GetDocsOk() (*[]string, bool)`

GetDocsOk returns a tuple with the Docs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocs

`func (o *KbChangesRequest) SetDocs(v []string)`

SetDocs sets Docs field to given value.

### HasDocs

`func (o *KbChangesRequest) HasDocs() bool`

HasDocs returns a boolean if a field has been set.

### GetLimit

`func (o *KbChangesRequest) GetLimit() int32`

GetLimit returns the Limit field if non-nil, zero value otherwise.

### GetLimitOk

`func (o *KbChangesRequest) GetLimitOk() (*int32, bool)`

GetLimitOk returns a tuple with the Limit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLimit

`func (o *KbChangesRequest) SetLimit(v int32)`

SetLimit sets Limit field to given value.

### HasLimit

`func (o *KbChangesRequest) HasLimit() bool`

HasLimit returns a boolean if a field has been set.

### GetSchema

`func (o *KbChangesRequest) GetSchema() map[string]interface{}`

GetSchema returns the Schema field if non-nil, zero value otherwise.

### GetSchemaOk

`func (o *KbChangesRequest) GetSchemaOk() (*map[string]interface{}, bool)`

GetSchemaOk returns a tuple with the Schema field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSchema

`func (o *KbChangesRequest) SetSchema(v map[string]interface{})`

SetSchema sets Schema field to given value.

### HasSchema

`func (o *KbChangesRequest) HasSchema() bool`

HasSchema returns a boolean if a field has been set.

### GetFields

`func (o *KbChangesRequest) GetFields() []KbExtractField`

GetFields returns the Fields field if non-nil, zero value otherwise.

### GetFieldsOk

`func (o *KbChangesRequest) GetFieldsOk() (*[]KbExtractField, bool)`

GetFieldsOk returns a tuple with the Fields field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFields

`func (o *KbChangesRequest) SetFields(v []KbExtractField)`

SetFields sets Fields field to given value.

### HasFields

`func (o *KbChangesRequest) HasFields() bool`

HasFields returns a boolean if a field has been set.

### GetBefore

`func (o *KbChangesRequest) GetBefore() KbRun`

GetBefore returns the Before field if non-nil, zero value otherwise.

### GetBeforeOk

`func (o *KbChangesRequest) GetBeforeOk() (*KbRun, bool)`

GetBeforeOk returns a tuple with the Before field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBefore

`func (o *KbChangesRequest) SetBefore(v KbRun)`

SetBefore sets Before field to given value.

### HasBefore

`func (o *KbChangesRequest) HasBefore() bool`

HasBefore returns a boolean if a field has been set.

### GetAnswers

`func (o *KbChangesRequest) GetAnswers() []KbExtractResult`

GetAnswers returns the Answers field if non-nil, zero value otherwise.

### GetAnswersOk

`func (o *KbChangesRequest) GetAnswersOk() (*[]KbExtractResult, bool)`

GetAnswersOk returns a tuple with the Answers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAnswers

`func (o *KbChangesRequest) SetAnswers(v []KbExtractResult)`

SetAnswers sets Answers field to given value.

### HasAnswers

`func (o *KbChangesRequest) HasAnswers() bool`

HasAnswers returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


