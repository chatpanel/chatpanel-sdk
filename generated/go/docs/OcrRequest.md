# OcrRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | Pointer to **string** | The file name; the bytes decide what it is. | [optional] 
**Data** | **string** | The PDF or image, base64. At most 64 MB decoded. | 
**Pages** | Pointer to **[]int32** | Which pages, 1-based. Absent: the first ones. | [optional] 
**Reader** | Pointer to **string** | &#x60;auto&#x60; (the default), &#x60;system&#x60;, or a reader&#39;s &#x60;id&#x60;. | [optional] 
**Cloud** | Pointer to **bool** | &#x60;true&#x60; allows a reader outside this machine and network to be sent the page. | [optional] 

## Methods

### NewOcrRequest

`func NewOcrRequest(data string, ) *OcrRequest`

NewOcrRequest instantiates a new OcrRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewOcrRequestWithDefaults

`func NewOcrRequestWithDefaults() *OcrRequest`

NewOcrRequestWithDefaults instantiates a new OcrRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *OcrRequest) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *OcrRequest) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *OcrRequest) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *OcrRequest) HasName() bool`

HasName returns a boolean if a field has been set.

### GetData

`func (o *OcrRequest) GetData() string`

GetData returns the Data field if non-nil, zero value otherwise.

### GetDataOk

`func (o *OcrRequest) GetDataOk() (*string, bool)`

GetDataOk returns a tuple with the Data field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetData

`func (o *OcrRequest) SetData(v string)`

SetData sets Data field to given value.


### GetPages

`func (o *OcrRequest) GetPages() []int32`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *OcrRequest) GetPagesOk() (*[]int32, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *OcrRequest) SetPages(v []int32)`

SetPages sets Pages field to given value.

### HasPages

`func (o *OcrRequest) HasPages() bool`

HasPages returns a boolean if a field has been set.

### GetReader

`func (o *OcrRequest) GetReader() string`

GetReader returns the Reader field if non-nil, zero value otherwise.

### GetReaderOk

`func (o *OcrRequest) GetReaderOk() (*string, bool)`

GetReaderOk returns a tuple with the Reader field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReader

`func (o *OcrRequest) SetReader(v string)`

SetReader sets Reader field to given value.

### HasReader

`func (o *OcrRequest) HasReader() bool`

HasReader returns a boolean if a field has been set.

### GetCloud

`func (o *OcrRequest) GetCloud() bool`

GetCloud returns the Cloud field if non-nil, zero value otherwise.

### GetCloudOk

`func (o *OcrRequest) GetCloudOk() (*bool, bool)`

GetCloudOk returns a tuple with the Cloud field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCloud

`func (o *OcrRequest) SetCloud(v bool)`

SetCloud sets Cloud field to given value.

### HasCloud

`func (o *OcrRequest) HasCloud() bool`

HasCloud returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


