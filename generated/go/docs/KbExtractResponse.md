# KbExtractResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Fields** | [**[]KbExtractResult**](KbExtractResult.md) |  | 
**Report** | **map[string]interface{}** | Counts only, no content: fields by state, values refused by reason, calls and time. With &#x60;filters.asOf&#x60;, &#x60;undated&#x60; names the documents relied on whose first day nobody stated. With &#x60;cases&#x60;, &#x60;casesLeft&#x60; names those time ran out on, field by field. &#x60;alike&#x60; pairs fields defined in the same words that are not declared &#x60;sameAs&#x60;. | 
**Reach** | Pointer to [**KbReach**](KbReach.md) |  | [optional] 
**Next** | **[]string** | The fields not reached, for the next call&#39;s &#x60;only&#x60;. | 
**Model** | Pointer to **string** |  | [optional] 

## Methods

### NewKbExtractResponse

`func NewKbExtractResponse(fields []KbExtractResult, report map[string]interface{}, next []string, ) *KbExtractResponse`

NewKbExtractResponse instantiates a new KbExtractResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractResponseWithDefaults

`func NewKbExtractResponseWithDefaults() *KbExtractResponse`

NewKbExtractResponseWithDefaults instantiates a new KbExtractResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetFields

`func (o *KbExtractResponse) GetFields() []KbExtractResult`

GetFields returns the Fields field if non-nil, zero value otherwise.

### GetFieldsOk

`func (o *KbExtractResponse) GetFieldsOk() (*[]KbExtractResult, bool)`

GetFieldsOk returns a tuple with the Fields field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFields

`func (o *KbExtractResponse) SetFields(v []KbExtractResult)`

SetFields sets Fields field to given value.


### GetReport

`func (o *KbExtractResponse) GetReport() map[string]interface{}`

GetReport returns the Report field if non-nil, zero value otherwise.

### GetReportOk

`func (o *KbExtractResponse) GetReportOk() (*map[string]interface{}, bool)`

GetReportOk returns a tuple with the Report field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReport

`func (o *KbExtractResponse) SetReport(v map[string]interface{})`

SetReport sets Report field to given value.


### GetReach

`func (o *KbExtractResponse) GetReach() KbReach`

GetReach returns the Reach field if non-nil, zero value otherwise.

### GetReachOk

`func (o *KbExtractResponse) GetReachOk() (*KbReach, bool)`

GetReachOk returns a tuple with the Reach field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReach

`func (o *KbExtractResponse) SetReach(v KbReach)`

SetReach sets Reach field to given value.

### HasReach

`func (o *KbExtractResponse) HasReach() bool`

HasReach returns a boolean if a field has been set.

### GetNext

`func (o *KbExtractResponse) GetNext() []string`

GetNext returns the Next field if non-nil, zero value otherwise.

### GetNextOk

`func (o *KbExtractResponse) GetNextOk() (*[]string, bool)`

GetNextOk returns a tuple with the Next field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNext

`func (o *KbExtractResponse) SetNext(v []string)`

SetNext sets Next field to given value.


### GetModel

`func (o *KbExtractResponse) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *KbExtractResponse) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *KbExtractResponse) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *KbExtractResponse) HasModel() bool`

HasModel returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


