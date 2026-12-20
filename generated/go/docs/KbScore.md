# KbScore

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Rows** | [**[]KbScoreRowsInner**](KbScoreRowsInner.md) |  | 
**Report** | Pointer to **map[string]interface{}** | &#x60;results&#x60; by kind, &#x60;found&#x60; (share of the known values), &#x60;right&#x60; (share of the fields), &#x60;lost&#x60; by stage. | [optional] 
**Change** | Pointer to **map[string]interface{}** | Against &#x60;before&#x60;: &#x60;fixed&#x60;, &#x60;broken&#x60;, &#x60;same&#x60;, and &#x60;ok&#x60; — nothing that was right is lost. | [optional] 

## Methods

### NewKbScore

`func NewKbScore(rows []KbScoreRowsInner, ) *KbScore`

NewKbScore instantiates a new KbScore object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbScoreWithDefaults

`func NewKbScoreWithDefaults() *KbScore`

NewKbScoreWithDefaults instantiates a new KbScore object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetRows

`func (o *KbScore) GetRows() []KbScoreRowsInner`

GetRows returns the Rows field if non-nil, zero value otherwise.

### GetRowsOk

`func (o *KbScore) GetRowsOk() (*[]KbScoreRowsInner, bool)`

GetRowsOk returns a tuple with the Rows field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRows

`func (o *KbScore) SetRows(v []KbScoreRowsInner)`

SetRows sets Rows field to given value.


### GetReport

`func (o *KbScore) GetReport() map[string]interface{}`

GetReport returns the Report field if non-nil, zero value otherwise.

### GetReportOk

`func (o *KbScore) GetReportOk() (*map[string]interface{}, bool)`

GetReportOk returns a tuple with the Report field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReport

`func (o *KbScore) SetReport(v map[string]interface{})`

SetReport sets Report field to given value.

### HasReport

`func (o *KbScore) HasReport() bool`

HasReport returns a boolean if a field has been set.

### GetChange

`func (o *KbScore) GetChange() map[string]interface{}`

GetChange returns the Change field if non-nil, zero value otherwise.

### GetChangeOk

`func (o *KbScore) GetChangeOk() (*map[string]interface{}, bool)`

GetChangeOk returns a tuple with the Change field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChange

`func (o *KbScore) SetChange(v map[string]interface{})`

SetChange sets Change field to given value.

### HasChange

`func (o *KbScore) HasChange() bool`

HasChange returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


