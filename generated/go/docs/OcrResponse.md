# OcrResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Hash** | **string** | SHA-256 of the bytes. | 
**Reader** | **string** | Who read. | 
**Where** | **string** | Where it runs. | 
**Of** | **int32** | How many pages the document has. | 
**Pages** | [**[]OcrPage**](OcrPage.md) |  | 
**Ms** | **float32** |  | 

## Methods

### NewOcrResponse

`func NewOcrResponse(hash string, reader string, where string, of int32, pages []OcrPage, ms float32, ) *OcrResponse`

NewOcrResponse instantiates a new OcrResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewOcrResponseWithDefaults

`func NewOcrResponseWithDefaults() *OcrResponse`

NewOcrResponseWithDefaults instantiates a new OcrResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetHash

`func (o *OcrResponse) GetHash() string`

GetHash returns the Hash field if non-nil, zero value otherwise.

### GetHashOk

`func (o *OcrResponse) GetHashOk() (*string, bool)`

GetHashOk returns a tuple with the Hash field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHash

`func (o *OcrResponse) SetHash(v string)`

SetHash sets Hash field to given value.


### GetReader

`func (o *OcrResponse) GetReader() string`

GetReader returns the Reader field if non-nil, zero value otherwise.

### GetReaderOk

`func (o *OcrResponse) GetReaderOk() (*string, bool)`

GetReaderOk returns a tuple with the Reader field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReader

`func (o *OcrResponse) SetReader(v string)`

SetReader sets Reader field to given value.


### GetWhere

`func (o *OcrResponse) GetWhere() string`

GetWhere returns the Where field if non-nil, zero value otherwise.

### GetWhereOk

`func (o *OcrResponse) GetWhereOk() (*string, bool)`

GetWhereOk returns a tuple with the Where field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhere

`func (o *OcrResponse) SetWhere(v string)`

SetWhere sets Where field to given value.


### GetOf

`func (o *OcrResponse) GetOf() int32`

GetOf returns the Of field if non-nil, zero value otherwise.

### GetOfOk

`func (o *OcrResponse) GetOfOk() (*int32, bool)`

GetOfOk returns a tuple with the Of field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOf

`func (o *OcrResponse) SetOf(v int32)`

SetOf sets Of field to given value.


### GetPages

`func (o *OcrResponse) GetPages() []OcrPage`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *OcrResponse) GetPagesOk() (*[]OcrPage, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *OcrResponse) SetPages(v []OcrPage)`

SetPages sets Pages field to given value.


### GetMs

`func (o *OcrResponse) GetMs() float32`

GetMs returns the Ms field if non-nil, zero value otherwise.

### GetMsOk

`func (o *OcrResponse) GetMsOk() (*float32, bool)`

GetMsOk returns a tuple with the Ms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMs

`func (o *OcrResponse) SetMs(v float32)`

SetMs sets Ms field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


