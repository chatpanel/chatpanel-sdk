# KbPreferGroup

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Tags** | **[]string** |  | 
**Always** | Pointer to **bool** | An extraction reads this step even when an earlier one answered — for what amends it. | [optional] 

## Methods

### NewKbPreferGroup

`func NewKbPreferGroup(tags []string, ) *KbPreferGroup`

NewKbPreferGroup instantiates a new KbPreferGroup object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbPreferGroupWithDefaults

`func NewKbPreferGroupWithDefaults() *KbPreferGroup`

NewKbPreferGroupWithDefaults instantiates a new KbPreferGroup object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTags

`func (o *KbPreferGroup) GetTags() []string`

GetTags returns the Tags field if non-nil, zero value otherwise.

### GetTagsOk

`func (o *KbPreferGroup) GetTagsOk() (*[]string, bool)`

GetTagsOk returns a tuple with the Tags field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTags

`func (o *KbPreferGroup) SetTags(v []string)`

SetTags sets Tags field to given value.


### GetAlways

`func (o *KbPreferGroup) GetAlways() bool`

GetAlways returns the Always field if non-nil, zero value otherwise.

### GetAlwaysOk

`func (o *KbPreferGroup) GetAlwaysOk() (*bool, bool)`

GetAlwaysOk returns a tuple with the Always field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAlways

`func (o *KbPreferGroup) SetAlways(v bool)`

SetAlways sets Always field to given value.

### HasAlways

`func (o *KbPreferGroup) HasAlways() bool`

HasAlways returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


