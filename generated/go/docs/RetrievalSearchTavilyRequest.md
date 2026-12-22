# RetrievalSearchTavilyRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Query** | **string** |  | 
**MaxResults** | Pointer to **int32** |  | [optional] 
**IncludeRawContent** | Pointer to [**RetrievalSearchTavilyRequestIncludeRawContent**](RetrievalSearchTavilyRequestIncludeRawContent.md) |  | [optional] 
**TimeRange** | Pointer to **string** |  | [optional] 
**Days** | Pointer to **int32** |  | [optional] 

## Methods

### NewRetrievalSearchTavilyRequest

`func NewRetrievalSearchTavilyRequest(query string, ) *RetrievalSearchTavilyRequest`

NewRetrievalSearchTavilyRequest instantiates a new RetrievalSearchTavilyRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRetrievalSearchTavilyRequestWithDefaults

`func NewRetrievalSearchTavilyRequestWithDefaults() *RetrievalSearchTavilyRequest`

NewRetrievalSearchTavilyRequestWithDefaults instantiates a new RetrievalSearchTavilyRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetQuery

`func (o *RetrievalSearchTavilyRequest) GetQuery() string`

GetQuery returns the Query field if non-nil, zero value otherwise.

### GetQueryOk

`func (o *RetrievalSearchTavilyRequest) GetQueryOk() (*string, bool)`

GetQueryOk returns a tuple with the Query field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQuery

`func (o *RetrievalSearchTavilyRequest) SetQuery(v string)`

SetQuery sets Query field to given value.


### GetMaxResults

`func (o *RetrievalSearchTavilyRequest) GetMaxResults() int32`

GetMaxResults returns the MaxResults field if non-nil, zero value otherwise.

### GetMaxResultsOk

`func (o *RetrievalSearchTavilyRequest) GetMaxResultsOk() (*int32, bool)`

GetMaxResultsOk returns a tuple with the MaxResults field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMaxResults

`func (o *RetrievalSearchTavilyRequest) SetMaxResults(v int32)`

SetMaxResults sets MaxResults field to given value.

### HasMaxResults

`func (o *RetrievalSearchTavilyRequest) HasMaxResults() bool`

HasMaxResults returns a boolean if a field has been set.

### GetIncludeRawContent

`func (o *RetrievalSearchTavilyRequest) GetIncludeRawContent() RetrievalSearchTavilyRequestIncludeRawContent`

GetIncludeRawContent returns the IncludeRawContent field if non-nil, zero value otherwise.

### GetIncludeRawContentOk

`func (o *RetrievalSearchTavilyRequest) GetIncludeRawContentOk() (*RetrievalSearchTavilyRequestIncludeRawContent, bool)`

GetIncludeRawContentOk returns a tuple with the IncludeRawContent field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIncludeRawContent

`func (o *RetrievalSearchTavilyRequest) SetIncludeRawContent(v RetrievalSearchTavilyRequestIncludeRawContent)`

SetIncludeRawContent sets IncludeRawContent field to given value.

### HasIncludeRawContent

`func (o *RetrievalSearchTavilyRequest) HasIncludeRawContent() bool`

HasIncludeRawContent returns a boolean if a field has been set.

### GetTimeRange

`func (o *RetrievalSearchTavilyRequest) GetTimeRange() string`

GetTimeRange returns the TimeRange field if non-nil, zero value otherwise.

### GetTimeRangeOk

`func (o *RetrievalSearchTavilyRequest) GetTimeRangeOk() (*string, bool)`

GetTimeRangeOk returns a tuple with the TimeRange field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTimeRange

`func (o *RetrievalSearchTavilyRequest) SetTimeRange(v string)`

SetTimeRange sets TimeRange field to given value.

### HasTimeRange

`func (o *RetrievalSearchTavilyRequest) HasTimeRange() bool`

HasTimeRange returns a boolean if a field has been set.

### GetDays

`func (o *RetrievalSearchTavilyRequest) GetDays() int32`

GetDays returns the Days field if non-nil, zero value otherwise.

### GetDaysOk

`func (o *RetrievalSearchTavilyRequest) GetDaysOk() (*int32, bool)`

GetDaysOk returns a tuple with the Days field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDays

`func (o *RetrievalSearchTavilyRequest) SetDays(v int32)`

SetDays sets Days field to given value.

### HasDays

`func (o *RetrievalSearchTavilyRequest) HasDays() bool`

HasDays returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


