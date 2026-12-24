# KbExtractFrame

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Type** | **string** |  | 
**At** | Pointer to **string** | On a &#x60;step&#x60;: it begins, or it is over. | [optional] 
**Title** | Pointer to **string** | On a &#x60;step&#x60;: the field&#39;s name. | [optional] 
**Field** | Pointer to [**KbExtractFrameField**](KbExtractFrameField.md) |  | [optional] 
**Step** | Pointer to **map[string]interface{}** | &#x60;stage&#x60; (search, read, propose, confirm, seek) and what it was given and passed on; with &#x60;steps: text&#x60;, the &#x60;prompt&#x60; too. | [optional] 
**Report** | Pointer to **map[string]interface{}** | On &#x60;done&#x60;. | [optional] 
**Reach** | Pointer to [**KbReach**](KbReach.md) |  | [optional] 
**Next** | Pointer to **[]string** | On &#x60;done&#x60;: the fields not reached. | [optional] 
**Model** | Pointer to **string** |  | [optional] 
**Error** | Pointer to **map[string]interface{}** | On &#x60;error&#x60;: &#x60;message&#x60;. | [optional] 

## Methods

### NewKbExtractFrame

`func NewKbExtractFrame(type_ string, ) *KbExtractFrame`

NewKbExtractFrame instantiates a new KbExtractFrame object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractFrameWithDefaults

`func NewKbExtractFrameWithDefaults() *KbExtractFrame`

NewKbExtractFrameWithDefaults instantiates a new KbExtractFrame object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetType

`func (o *KbExtractFrame) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *KbExtractFrame) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *KbExtractFrame) SetType(v string)`

SetType sets Type field to given value.


### GetAt

`func (o *KbExtractFrame) GetAt() string`

GetAt returns the At field if non-nil, zero value otherwise.

### GetAtOk

`func (o *KbExtractFrame) GetAtOk() (*string, bool)`

GetAtOk returns a tuple with the At field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAt

`func (o *KbExtractFrame) SetAt(v string)`

SetAt sets At field to given value.

### HasAt

`func (o *KbExtractFrame) HasAt() bool`

HasAt returns a boolean if a field has been set.

### GetTitle

`func (o *KbExtractFrame) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbExtractFrame) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbExtractFrame) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbExtractFrame) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetField

`func (o *KbExtractFrame) GetField() KbExtractFrameField`

GetField returns the Field field if non-nil, zero value otherwise.

### GetFieldOk

`func (o *KbExtractFrame) GetFieldOk() (*KbExtractFrameField, bool)`

GetFieldOk returns a tuple with the Field field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetField

`func (o *KbExtractFrame) SetField(v KbExtractFrameField)`

SetField sets Field field to given value.

### HasField

`func (o *KbExtractFrame) HasField() bool`

HasField returns a boolean if a field has been set.

### GetStep

`func (o *KbExtractFrame) GetStep() map[string]*interface{}`

GetStep returns the Step field if non-nil, zero value otherwise.

### GetStepOk

`func (o *KbExtractFrame) GetStepOk() (*map[string]*interface{}, bool)`

GetStepOk returns a tuple with the Step field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStep

`func (o *KbExtractFrame) SetStep(v map[string]*interface{})`

SetStep sets Step field to given value.

### HasStep

`func (o *KbExtractFrame) HasStep() bool`

HasStep returns a boolean if a field has been set.

### GetReport

`func (o *KbExtractFrame) GetReport() map[string]*interface{}`

GetReport returns the Report field if non-nil, zero value otherwise.

### GetReportOk

`func (o *KbExtractFrame) GetReportOk() (*map[string]*interface{}, bool)`

GetReportOk returns a tuple with the Report field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReport

`func (o *KbExtractFrame) SetReport(v map[string]*interface{})`

SetReport sets Report field to given value.

### HasReport

`func (o *KbExtractFrame) HasReport() bool`

HasReport returns a boolean if a field has been set.

### GetReach

`func (o *KbExtractFrame) GetReach() KbReach`

GetReach returns the Reach field if non-nil, zero value otherwise.

### GetReachOk

`func (o *KbExtractFrame) GetReachOk() (*KbReach, bool)`

GetReachOk returns a tuple with the Reach field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReach

`func (o *KbExtractFrame) SetReach(v KbReach)`

SetReach sets Reach field to given value.

### HasReach

`func (o *KbExtractFrame) HasReach() bool`

HasReach returns a boolean if a field has been set.

### GetNext

`func (o *KbExtractFrame) GetNext() []string`

GetNext returns the Next field if non-nil, zero value otherwise.

### GetNextOk

`func (o *KbExtractFrame) GetNextOk() (*[]string, bool)`

GetNextOk returns a tuple with the Next field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNext

`func (o *KbExtractFrame) SetNext(v []string)`

SetNext sets Next field to given value.

### HasNext

`func (o *KbExtractFrame) HasNext() bool`

HasNext returns a boolean if a field has been set.

### GetModel

`func (o *KbExtractFrame) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *KbExtractFrame) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *KbExtractFrame) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *KbExtractFrame) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetError

`func (o *KbExtractFrame) GetError() map[string]*interface{}`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *KbExtractFrame) GetErrorOk() (*map[string]*interface{}, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *KbExtractFrame) SetError(v map[string]*interface{})`

SetError sets Error field to given value.

### HasError

`func (o *KbExtractFrame) HasError() bool`

HasError returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


