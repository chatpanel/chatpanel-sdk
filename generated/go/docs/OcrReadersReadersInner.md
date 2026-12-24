# OcrReadersReadersInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | What &#x60;reader&#x60; takes. | 
**Label** | Pointer to **string** |  | [optional] 
**Where** | **string** |  | 
**Kind** | **string** | &#x60;ocr&#x60; (a model made to read pages), &#x60;system&#x60; or &#x60;model&#x60; (a chat model that sees). More may come. | 

## Methods

### NewOcrReadersReadersInner

`func NewOcrReadersReadersInner(id string, where string, kind string, ) *OcrReadersReadersInner`

NewOcrReadersReadersInner instantiates a new OcrReadersReadersInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewOcrReadersReadersInnerWithDefaults

`func NewOcrReadersReadersInnerWithDefaults() *OcrReadersReadersInner`

NewOcrReadersReadersInnerWithDefaults instantiates a new OcrReadersReadersInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *OcrReadersReadersInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *OcrReadersReadersInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *OcrReadersReadersInner) SetId(v string)`

SetId sets Id field to given value.


### GetLabel

`func (o *OcrReadersReadersInner) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *OcrReadersReadersInner) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *OcrReadersReadersInner) SetLabel(v string)`

SetLabel sets Label field to given value.

### HasLabel

`func (o *OcrReadersReadersInner) HasLabel() bool`

HasLabel returns a boolean if a field has been set.

### GetWhere

`func (o *OcrReadersReadersInner) GetWhere() string`

GetWhere returns the Where field if non-nil, zero value otherwise.

### GetWhereOk

`func (o *OcrReadersReadersInner) GetWhereOk() (*string, bool)`

GetWhereOk returns a tuple with the Where field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhere

`func (o *OcrReadersReadersInner) SetWhere(v string)`

SetWhere sets Where field to given value.


### GetKind

`func (o *OcrReadersReadersInner) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *OcrReadersReadersInner) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *OcrReadersReadersInner) SetKind(v string)`

SetKind sets Kind field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


