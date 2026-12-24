# OcrPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Page** | **int32** |  | 
**Text** | **string** | Markdown, each table where it stood. | 
**Tables** | Pointer to **[]map[string]interface{}** | The page&#39;s tables as data: &#x60;rows&#x60; and &#x60;cols&#x60; (how many), &#x60;head&#x60; (how many rows are the heading) and &#x60;cells&#x60;, each &#x60;{ r, c, rs?, cs?, text }&#x60;. | [optional] 
**Error** | Pointer to **string** | Why this page has no text. | [optional] 

## Methods

### NewOcrPage

`func NewOcrPage(page int32, text string, ) *OcrPage`

NewOcrPage instantiates a new OcrPage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewOcrPageWithDefaults

`func NewOcrPageWithDefaults() *OcrPage`

NewOcrPageWithDefaults instantiates a new OcrPage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPage

`func (o *OcrPage) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *OcrPage) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *OcrPage) SetPage(v int32)`

SetPage sets Page field to given value.


### GetText

`func (o *OcrPage) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *OcrPage) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *OcrPage) SetText(v string)`

SetText sets Text field to given value.


### GetTables

`func (o *OcrPage) GetTables() []map[string]interface{}`

GetTables returns the Tables field if non-nil, zero value otherwise.

### GetTablesOk

`func (o *OcrPage) GetTablesOk() (*[]map[string]interface{}, bool)`

GetTablesOk returns a tuple with the Tables field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTables

`func (o *OcrPage) SetTables(v []map[string]interface{})`

SetTables sets Tables field to given value.

### HasTables

`func (o *OcrPage) HasTables() bool`

HasTables returns a boolean if a field has been set.

### GetError

`func (o *OcrPage) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *OcrPage) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *OcrPage) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *OcrPage) HasError() bool`

HasError returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


