# OcrReaders

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Readers** | [**[]OcrReadersReadersInner**](OcrReadersReadersInner.md) |  | 
**Default** | Pointer to **NullableString** | What &#x60;auto&#x60; means now. | [optional] 
**MaxPages** | **int32** | The most pages one call reads. | 

## Methods

### NewOcrReaders

`func NewOcrReaders(readers []OcrReadersReadersInner, maxPages int32, ) *OcrReaders`

NewOcrReaders instantiates a new OcrReaders object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewOcrReadersWithDefaults

`func NewOcrReadersWithDefaults() *OcrReaders`

NewOcrReadersWithDefaults instantiates a new OcrReaders object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetReaders

`func (o *OcrReaders) GetReaders() []OcrReadersReadersInner`

GetReaders returns the Readers field if non-nil, zero value otherwise.

### GetReadersOk

`func (o *OcrReaders) GetReadersOk() (*[]OcrReadersReadersInner, bool)`

GetReadersOk returns a tuple with the Readers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReaders

`func (o *OcrReaders) SetReaders(v []OcrReadersReadersInner)`

SetReaders sets Readers field to given value.


### GetDefault

`func (o *OcrReaders) GetDefault() string`

GetDefault returns the Default field if non-nil, zero value otherwise.

### GetDefaultOk

`func (o *OcrReaders) GetDefaultOk() (*string, bool)`

GetDefaultOk returns a tuple with the Default field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDefault

`func (o *OcrReaders) SetDefault(v string)`

SetDefault sets Default field to given value.

### HasDefault

`func (o *OcrReaders) HasDefault() bool`

HasDefault returns a boolean if a field has been set.

### SetDefaultNil

`func (o *OcrReaders) SetDefaultNil(b bool)`

 SetDefaultNil sets the value for Default to be an explicit nil

### UnsetDefault
`func (o *OcrReaders) UnsetDefault()`

UnsetDefault ensures that no value is present for Default, not even an explicit nil
### GetMaxPages

`func (o *OcrReaders) GetMaxPages() int32`

GetMaxPages returns the MaxPages field if non-nil, zero value otherwise.

### GetMaxPagesOk

`func (o *OcrReaders) GetMaxPagesOk() (*int32, bool)`

GetMaxPagesOk returns a tuple with the MaxPages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMaxPages

`func (o *OcrReaders) SetMaxPages(v int32)`

SetMaxPages sets MaxPages field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


