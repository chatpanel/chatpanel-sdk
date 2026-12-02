# CloudProfileListProfilesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**From** | **string** | aws: the shared credentials file (any S3-compatible store, Bedrock) · oci: an OCI config profile (OCI Object Storage, its own API). | 
**Name** | **string** |  | 
**Region** | Pointer to **string** |  | [optional] 
**Endpoint** | Pointer to **string** | The profile&#39;s endpoint_url | [optional] 
**Usable** | **bool** |  | 
**Why** | Pointer to **string** | Why a profile cannot sign here. | [optional] 

## Methods

### NewCloudProfileListProfilesInner

`func NewCloudProfileListProfilesInner(from string, name string, usable bool, ) *CloudProfileListProfilesInner`

NewCloudProfileListProfilesInner instantiates a new CloudProfileListProfilesInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewCloudProfileListProfilesInnerWithDefaults

`func NewCloudProfileListProfilesInnerWithDefaults() *CloudProfileListProfilesInner`

NewCloudProfileListProfilesInnerWithDefaults instantiates a new CloudProfileListProfilesInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetFrom

`func (o *CloudProfileListProfilesInner) GetFrom() string`

GetFrom returns the From field if non-nil, zero value otherwise.

### GetFromOk

`func (o *CloudProfileListProfilesInner) GetFromOk() (*string, bool)`

GetFromOk returns a tuple with the From field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFrom

`func (o *CloudProfileListProfilesInner) SetFrom(v string)`

SetFrom sets From field to given value.


### GetName

`func (o *CloudProfileListProfilesInner) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *CloudProfileListProfilesInner) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *CloudProfileListProfilesInner) SetName(v string)`

SetName sets Name field to given value.


### GetRegion

`func (o *CloudProfileListProfilesInner) GetRegion() string`

GetRegion returns the Region field if non-nil, zero value otherwise.

### GetRegionOk

`func (o *CloudProfileListProfilesInner) GetRegionOk() (*string, bool)`

GetRegionOk returns a tuple with the Region field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRegion

`func (o *CloudProfileListProfilesInner) SetRegion(v string)`

SetRegion sets Region field to given value.

### HasRegion

`func (o *CloudProfileListProfilesInner) HasRegion() bool`

HasRegion returns a boolean if a field has been set.

### GetEndpoint

`func (o *CloudProfileListProfilesInner) GetEndpoint() string`

GetEndpoint returns the Endpoint field if non-nil, zero value otherwise.

### GetEndpointOk

`func (o *CloudProfileListProfilesInner) GetEndpointOk() (*string, bool)`

GetEndpointOk returns a tuple with the Endpoint field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEndpoint

`func (o *CloudProfileListProfilesInner) SetEndpoint(v string)`

SetEndpoint sets Endpoint field to given value.

### HasEndpoint

`func (o *CloudProfileListProfilesInner) HasEndpoint() bool`

HasEndpoint returns a boolean if a field has been set.

### GetUsable

`func (o *CloudProfileListProfilesInner) GetUsable() bool`

GetUsable returns the Usable field if non-nil, zero value otherwise.

### GetUsableOk

`func (o *CloudProfileListProfilesInner) GetUsableOk() (*bool, bool)`

GetUsableOk returns a tuple with the Usable field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUsable

`func (o *CloudProfileListProfilesInner) SetUsable(v bool)`

SetUsable sets Usable field to given value.


### GetWhy

`func (o *CloudProfileListProfilesInner) GetWhy() string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *CloudProfileListProfilesInner) GetWhyOk() (*string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *CloudProfileListProfilesInner) SetWhy(v string)`

SetWhy sets Why field to given value.

### HasWhy

`func (o *CloudProfileListProfilesInner) HasWhy() bool`

HasWhy returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


