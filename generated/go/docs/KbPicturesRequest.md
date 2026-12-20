# KbPicturesRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Model** | **string** | A model that can look at a picture (from &#x60;GET /v1/models&#x60;). | 
**Docs** | Pointer to **[]string** | Only these documents. | [optional] 
**Limit** | Pointer to **int32** | At most this many pictures in this call. | [optional] 
**Parallel** | Pointer to **int32** |  | [optional] [default to 1]
**Again** | Pointer to **bool** | Look at every picture afresh. | [optional] [default to false]
**Cloud** | Pointer to **bool** | The pictures may leave this machine. | [optional] [default to false]

## Methods

### NewKbPicturesRequest

`func NewKbPicturesRequest(model string, ) *KbPicturesRequest`

NewKbPicturesRequest instantiates a new KbPicturesRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbPicturesRequestWithDefaults

`func NewKbPicturesRequestWithDefaults() *KbPicturesRequest`

NewKbPicturesRequestWithDefaults instantiates a new KbPicturesRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetModel

`func (o *KbPicturesRequest) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *KbPicturesRequest) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *KbPicturesRequest) SetModel(v string)`

SetModel sets Model field to given value.


### GetDocs

`func (o *KbPicturesRequest) GetDocs() []string`

GetDocs returns the Docs field if non-nil, zero value otherwise.

### GetDocsOk

`func (o *KbPicturesRequest) GetDocsOk() (*[]string, bool)`

GetDocsOk returns a tuple with the Docs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocs

`func (o *KbPicturesRequest) SetDocs(v []string)`

SetDocs sets Docs field to given value.

### HasDocs

`func (o *KbPicturesRequest) HasDocs() bool`

HasDocs returns a boolean if a field has been set.

### GetLimit

`func (o *KbPicturesRequest) GetLimit() int32`

GetLimit returns the Limit field if non-nil, zero value otherwise.

### GetLimitOk

`func (o *KbPicturesRequest) GetLimitOk() (*int32, bool)`

GetLimitOk returns a tuple with the Limit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLimit

`func (o *KbPicturesRequest) SetLimit(v int32)`

SetLimit sets Limit field to given value.

### HasLimit

`func (o *KbPicturesRequest) HasLimit() bool`

HasLimit returns a boolean if a field has been set.

### GetParallel

`func (o *KbPicturesRequest) GetParallel() int32`

GetParallel returns the Parallel field if non-nil, zero value otherwise.

### GetParallelOk

`func (o *KbPicturesRequest) GetParallelOk() (*int32, bool)`

GetParallelOk returns a tuple with the Parallel field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetParallel

`func (o *KbPicturesRequest) SetParallel(v int32)`

SetParallel sets Parallel field to given value.

### HasParallel

`func (o *KbPicturesRequest) HasParallel() bool`

HasParallel returns a boolean if a field has been set.

### GetAgain

`func (o *KbPicturesRequest) GetAgain() bool`

GetAgain returns the Again field if non-nil, zero value otherwise.

### GetAgainOk

`func (o *KbPicturesRequest) GetAgainOk() (*bool, bool)`

GetAgainOk returns a tuple with the Again field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgain

`func (o *KbPicturesRequest) SetAgain(v bool)`

SetAgain sets Again field to given value.

### HasAgain

`func (o *KbPicturesRequest) HasAgain() bool`

HasAgain returns a boolean if a field has been set.

### GetCloud

`func (o *KbPicturesRequest) GetCloud() bool`

GetCloud returns the Cloud field if non-nil, zero value otherwise.

### GetCloudOk

`func (o *KbPicturesRequest) GetCloudOk() (*bool, bool)`

GetCloudOk returns a tuple with the Cloud field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCloud

`func (o *KbPicturesRequest) SetCloud(v bool)`

SetCloud sets Cloud field to given value.

### HasCloud

`func (o *KbPicturesRequest) HasCloud() bool`

HasCloud returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


