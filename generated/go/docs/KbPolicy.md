# KbPolicy

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Tags** | Pointer to **[]string** |  | [optional] 
**NotTags** | Pointer to **[]string** |  | [optional] 
**Docs** | Pointer to **[]string** |  | [optional] 
**NotDocs** | Pointer to **[]string** |  | [optional] 
**Prefer** | Pointer to [**[]KbPreferGroup**](KbPreferGroup.md) | The order of authority, the first step the most authoritative. | [optional] 

## Methods

### NewKbPolicy

`func NewKbPolicy() *KbPolicy`

NewKbPolicy instantiates a new KbPolicy object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbPolicyWithDefaults

`func NewKbPolicyWithDefaults() *KbPolicy`

NewKbPolicyWithDefaults instantiates a new KbPolicy object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTags

`func (o *KbPolicy) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *KbPolicy) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *KbPolicy) SetTags(v []string)`

SetTags sets Tags field to given value.

### HasTags

`func (o *KbPolicy) HasTags() bool`

HasTags returns a boolean if a field has been set.

### GetNotTags

`func (o *KbPolicy) GetNotTags() []string`

GetNotTags returns the NotTags field if non-nil, zero value otherwise.

### GetNotTagsOk

`func (o *KbPolicy) GetNotTagsOk() (*[]string, bool)`

GetNotTagsOk returns a tuple with the NotTags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNotTags

`func (o *KbPolicy) SetNotTags(v []string)`

SetNotTags sets NotTags field to given value.

### HasNotTags

`func (o *KbPolicy) HasNotTags() bool`

HasNotTags returns a boolean if a field has been set.

### GetDocs

`func (o *KbPolicy) GetDocs() []string`

GetDocs returns the Docs field if non-nil, zero value otherwise.

### GetDocsOk

`func (o *KbPolicy) GetDocsOk() (*[]string, bool)`

GetDocsOk returns a tuple with the Docs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocs

`func (o *KbPolicy) SetDocs(v []string)`

SetDocs sets Docs field to given value.

### HasDocs

`func (o *KbPolicy) HasDocs() bool`

HasDocs returns a boolean if a field has been set.

### GetNotDocs

`func (o *KbPolicy) GetNotDocs() []string`

GetNotDocs returns the NotDocs field if non-nil, zero value otherwise.

### GetNotDocsOk

`func (o *KbPolicy) GetNotDocsOk() (*[]string, bool)`

GetNotDocsOk returns a tuple with the NotDocs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNotDocs

`func (o *KbPolicy) SetNotDocs(v []string)`

SetNotDocs sets NotDocs field to given value.

### HasNotDocs

`func (o *KbPolicy) HasNotDocs() bool`

HasNotDocs returns a boolean if a field has been set.

### GetPrefer

`func (o *KbPolicy) GetPrefer() []KbPreferGroup`

GetPrefer returns the Prefer field if non-nil, zero value otherwise.

### GetPreferOk

`func (o *KbPolicy) GetPreferOk() (*[]KbPreferGroup, bool)`

GetPreferOk returns a tuple with the Prefer field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPrefer

`func (o *KbPolicy) SetPrefer(v []KbPreferGroup)`

SetPrefer sets Prefer field to given value.

### HasPrefer

`func (o *KbPolicy) HasPrefer() bool`

HasPrefer returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


