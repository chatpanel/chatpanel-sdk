# KnowledgeSyncRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Path** | **string** | The folder (absolute | 
**Include** | Pointer to **[]string** | Only these file types, e.g. [\&quot;md\&quot;, \&quot;pdf\&quot;]. | [optional] 
**Name** | Pointer to **string** | The base&#39;s name when the sync makes it. | [optional] 

## Methods

### NewKnowledgeSyncRequest

`func NewKnowledgeSyncRequest(path string, ) *KnowledgeSyncRequest`

NewKnowledgeSyncRequest instantiates a new KnowledgeSyncRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKnowledgeSyncRequestWithDefaults

`func NewKnowledgeSyncRequestWithDefaults() *KnowledgeSyncRequest`

NewKnowledgeSyncRequestWithDefaults instantiates a new KnowledgeSyncRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPath

`func (o *KnowledgeSyncRequest) GetPath() string`

GetPath returns the Path field if non-nil, zero value otherwise.

### GetPathOk

`func (o *KnowledgeSyncRequest) GetPathOk() (*string, bool)`

GetPathOk returns a tuple with the Path field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPath

`func (o *KnowledgeSyncRequest) SetPath(v string)`

SetPath sets Path field to given value.


### GetInclude

`func (o *KnowledgeSyncRequest) GetInclude() []string`

GetInclude returns the Include field if non-nil, zero value otherwise.

### GetIncludeOk

`func (o *KnowledgeSyncRequest) GetIncludeOk() (*[]string, bool)`

GetIncludeOk returns a tuple with the Include field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInclude

`func (o *KnowledgeSyncRequest) SetInclude(v []string)`

SetInclude sets Include field to given value.

### HasInclude

`func (o *KnowledgeSyncRequest) HasInclude() bool`

HasInclude returns a boolean if a field has been set.

### GetName

`func (o *KnowledgeSyncRequest) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *KnowledgeSyncRequest) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *KnowledgeSyncRequest) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *KnowledgeSyncRequest) HasName() bool`

HasName returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


