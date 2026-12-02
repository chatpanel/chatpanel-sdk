# ContextUploadToBucketRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** | The object name under the prefix (no .., not hidden). | 
**Data** | **string** |  | 

## Methods

### NewContextUploadToBucketRequest

`func NewContextUploadToBucketRequest(name string, data string, ) *ContextUploadToBucketRequest`

NewContextUploadToBucketRequest instantiates a new ContextUploadToBucketRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextUploadToBucketRequestWithDefaults

`func NewContextUploadToBucketRequestWithDefaults() *ContextUploadToBucketRequest`

NewContextUploadToBucketRequestWithDefaults instantiates a new ContextUploadToBucketRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *ContextUploadToBucketRequest) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ContextUploadToBucketRequest) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ContextUploadToBucketRequest) SetName(v string)`

SetName sets Name field to given value.


### GetData

`func (o *ContextUploadToBucketRequest) GetData() string`

GetData returns the Data field if non-nil, zero value otherwise.

### GetDataOk

`func (o *ContextUploadToBucketRequest) GetDataOk() (*string, bool)`

GetDataOk returns a tuple with the Data field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetData

`func (o *ContextUploadToBucketRequest) SetData(v string)`

SetData sets Data field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


