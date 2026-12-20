# KbChanges

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Documents** | [**[]KbChangesDocumentsInner**](KbChangesDocumentsInner.md) |  | 
**Gone** | **[]string** | Documents that do not hold now, or were taken out of the base. | 
**Plan** | Pointer to [**KbChangesPlan**](KbChangesPlan.md) |  | [optional] 
**Schema** | Pointer to [**KbChangesSchema**](KbChangesSchema.md) |  | [optional] 
**Answers** | Pointer to [**KbChangesAnswers**](KbChangesAnswers.md) |  | [optional] 

## Methods

### NewKbChanges

`func NewKbChanges(documents []KbChangesDocumentsInner, gone []string, ) *KbChanges`

NewKbChanges instantiates a new KbChanges object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbChangesWithDefaults

`func NewKbChangesWithDefaults() *KbChanges`

NewKbChangesWithDefaults instantiates a new KbChanges object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDocuments

`func (o *KbChanges) GetDocuments() []KbChangesDocumentsInner`

GetDocuments returns the Documents field if non-nil, zero value otherwise.

### GetDocumentsOk

`func (o *KbChanges) GetDocumentsOk() (*[]KbChangesDocumentsInner, bool)`

GetDocumentsOk returns a tuple with the Documents field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocuments

`func (o *KbChanges) SetDocuments(v []KbChangesDocumentsInner)`

SetDocuments sets Documents field to given value.


### GetGone

`func (o *KbChanges) GetGone() []string`

GetGone returns the Gone field if non-nil, zero value otherwise.

### GetGoneOk

`func (o *KbChanges) GetGoneOk() (*[]string, bool)`

GetGoneOk returns a tuple with the Gone field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGone

`func (o *KbChanges) SetGone(v []string)`

SetGone sets Gone field to given value.


### GetPlan

`func (o *KbChanges) GetPlan() KbChangesPlan`

GetPlan returns the Plan field if non-nil, zero value otherwise.

### GetPlanOk

`func (o *KbChanges) GetPlanOk() (*KbChangesPlan, bool)`

GetPlanOk returns a tuple with the Plan field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPlan

`func (o *KbChanges) SetPlan(v KbChangesPlan)`

SetPlan sets Plan field to given value.

### HasPlan

`func (o *KbChanges) HasPlan() bool`

HasPlan returns a boolean if a field has been set.

### GetSchema

`func (o *KbChanges) GetSchema() KbChangesSchema`

GetSchema returns the Schema field if non-nil, zero value otherwise.

### GetSchemaOk

`func (o *KbChanges) GetSchemaOk() (*KbChangesSchema, bool)`

GetSchemaOk returns a tuple with the Schema field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSchema

`func (o *KbChanges) SetSchema(v KbChangesSchema)`

SetSchema sets Schema field to given value.

### HasSchema

`func (o *KbChanges) HasSchema() bool`

HasSchema returns a boolean if a field has been set.

### GetAnswers

`func (o *KbChanges) GetAnswers() KbChangesAnswers`

GetAnswers returns the Answers field if non-nil, zero value otherwise.

### GetAnswersOk

`func (o *KbChanges) GetAnswersOk() (*KbChangesAnswers, bool)`

GetAnswersOk returns a tuple with the Answers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAnswers

`func (o *KbChanges) SetAnswers(v KbChangesAnswers)`

SetAnswers sets Answers field to given value.

### HasAnswers

`func (o *KbChanges) HasAnswers() bool`

HasAnswers returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


