# HistoryIndexSweep200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Applied** | **bool** |  | 
**Orphans** | **map[string]int32** |  | 
**Ambiguous** | **map[string]int32** |  | 
**Skipped** | **[]string** |  | 

## Methods

### NewHistoryIndexSweep200Response

`func NewHistoryIndexSweep200Response(ok bool, applied bool, orphans map[string]int32, ambiguous map[string]int32, skipped []string, ) *HistoryIndexSweep200Response`

NewHistoryIndexSweep200Response instantiates a new HistoryIndexSweep200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewHistoryIndexSweep200ResponseWithDefaults

`func NewHistoryIndexSweep200ResponseWithDefaults() *HistoryIndexSweep200Response`

NewHistoryIndexSweep200ResponseWithDefaults instantiates a new HistoryIndexSweep200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *HistoryIndexSweep200Response) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *HistoryIndexSweep200Response) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *HistoryIndexSweep200Response) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetApplied

`func (o *HistoryIndexSweep200Response) GetApplied() bool`

GetApplied returns the Applied field if non-nil, zero value otherwise.

### GetAppliedOk

`func (o *HistoryIndexSweep200Response) GetAppliedOk() (*bool, bool)`

GetAppliedOk returns a tuple with the Applied field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApplied

`func (o *HistoryIndexSweep200Response) SetApplied(v bool)`

SetApplied sets Applied field to given value.


### GetOrphans

`func (o *HistoryIndexSweep200Response) GetOrphans() map[string]int32`

GetOrphans returns the Orphans field if non-nil, zero value otherwise.

### GetOrphansOk

`func (o *HistoryIndexSweep200Response) GetOrphansOk() (*map[string]int32, bool)`

GetOrphansOk returns a tuple with the Orphans field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOrphans

`func (o *HistoryIndexSweep200Response) SetOrphans(v map[string]int32)`

SetOrphans sets Orphans field to given value.


### GetAmbiguous

`func (o *HistoryIndexSweep200Response) GetAmbiguous() map[string]int32`

GetAmbiguous returns the Ambiguous field if non-nil, zero value otherwise.

### GetAmbiguousOk

`func (o *HistoryIndexSweep200Response) GetAmbiguousOk() (*map[string]int32, bool)`

GetAmbiguousOk returns a tuple with the Ambiguous field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAmbiguous

`func (o *HistoryIndexSweep200Response) SetAmbiguous(v map[string]int32)`

SetAmbiguous sets Ambiguous field to given value.


### GetSkipped

`func (o *HistoryIndexSweep200Response) GetSkipped() []string`

GetSkipped returns the Skipped field if non-nil, zero value otherwise.

### GetSkippedOk

`func (o *HistoryIndexSweep200Response) GetSkippedOk() (*[]string, bool)`

GetSkippedOk returns a tuple with the Skipped field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSkipped

`func (o *HistoryIndexSweep200Response) SetSkipped(v []string)`

SetSkipped sets Skipped field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


