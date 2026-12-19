# TaskNeed

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Answer with this as needId. | 
**Kind** | **string** |  | 
**Prompt** | **string** |  | 
**Url** | Pointer to **string** |  | [optional] 
**Commit** | Pointer to **NullableString** | An approval&#39;s kind of commit (null on other asks, and on approvals from before 0.189.0). | [optional] 
**ExpiresAt** | **int64** |  | 
**Choices** | Pointer to [**[]TaskChoice**](TaskChoice.md) |  | [optional] 

## Methods

### NewTaskNeed

`func NewTaskNeed(id string, kind string, prompt string, expiresAt int64, ) *TaskNeed`

NewTaskNeed instantiates a new TaskNeed object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTaskNeedWithDefaults

`func NewTaskNeedWithDefaults() *TaskNeed`

NewTaskNeedWithDefaults instantiates a new TaskNeed object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *TaskNeed) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *TaskNeed) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *TaskNeed) SetId(v string)`

SetId sets Id field to given value.


### GetKind

`func (o *TaskNeed) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *TaskNeed) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *TaskNeed) SetKind(v string)`

SetKind sets Kind field to given value.


### GetPrompt

`func (o *TaskNeed) GetPrompt() string`

GetPrompt returns the Prompt field if non-nil, zero value otherwise.

### GetPromptOk

`func (o *TaskNeed) GetPromptOk() (*string, bool)`

GetPromptOk returns a tuple with the Prompt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPrompt

`func (o *TaskNeed) SetPrompt(v string)`

SetPrompt sets Prompt field to given value.


### GetUrl

`func (o *TaskNeed) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *TaskNeed) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *TaskNeed) SetUrl(v string)`

SetUrl sets Url field to given value.

### HasUrl

`func (o *TaskNeed) HasUrl() bool`

HasUrl returns a boolean if a field has been set.

### GetCommit

`func (o *TaskNeed) GetCommit() string`

GetCommit returns the Commit field if non-nil, zero value otherwise.

### GetCommitOk

`func (o *TaskNeed) GetCommitOk() (*string, bool)`

GetCommitOk returns a tuple with the Commit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCommit

`func (o *TaskNeed) SetCommit(v string)`

SetCommit sets Commit field to given value.

### HasCommit

`func (o *TaskNeed) HasCommit() bool`

HasCommit returns a boolean if a field has been set.

### SetCommitNil

`func (o *TaskNeed) SetCommitNil(b bool)`

 SetCommitNil sets the value for Commit to be an explicit nil

### UnsetCommit
`func (o *TaskNeed) UnsetCommit()`

UnsetCommit ensures that no value is present for Commit, not even an explicit nil
### GetExpiresAt

`func (o *TaskNeed) GetExpiresAt() int64`

GetExpiresAt returns the ExpiresAt field if non-nil, zero value otherwise.

### GetExpiresAtOk

`func (o *TaskNeed) GetExpiresAtOk() (*int64, bool)`

GetExpiresAtOk returns a tuple with the ExpiresAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExpiresAt

`func (o *TaskNeed) SetExpiresAt(v int64)`

SetExpiresAt sets ExpiresAt field to given value.


### GetChoices

`func (o *TaskNeed) GetChoices() []TaskChoice`

GetChoices returns the Choices field if non-nil, zero value otherwise.

### GetChoicesOk

`func (o *TaskNeed) GetChoicesOk() (*[]TaskChoice, bool)`

GetChoicesOk returns a tuple with the Choices field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChoices

`func (o *TaskNeed) SetChoices(v []TaskChoice)`

SetChoices sets Choices field to given value.

### HasChoices

`func (o *TaskNeed) HasChoices() bool`

HasChoices returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


