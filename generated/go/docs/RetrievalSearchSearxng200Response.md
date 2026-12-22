# RetrievalSearchSearxng200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Query** | **string** |  | 
**NumberOfResults** | **int32** |  | 
**Results** | [**[]RetrievalSearchSearxng200ResponseResultsInner**](RetrievalSearchSearxng200ResponseResultsInner.md) |  | 
**Answers** | Pointer to **[]string** |  | [optional] 
**Corrections** | Pointer to **[]string** |  | [optional] 
**Infoboxes** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Suggestions** | Pointer to **[]string** |  | [optional] 
**UnresponsiveEngines** | Pointer to **[][]string** |  | [optional] 

## Methods

### NewRetrievalSearchSearxng200Response

`func NewRetrievalSearchSearxng200Response(query string, numberOfResults int32, results []RetrievalSearchSearxng200ResponseResultsInner, ) *RetrievalSearchSearxng200Response`

NewRetrievalSearchSearxng200Response instantiates a new RetrievalSearchSearxng200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRetrievalSearchSearxng200ResponseWithDefaults

`func NewRetrievalSearchSearxng200ResponseWithDefaults() *RetrievalSearchSearxng200Response`

NewRetrievalSearchSearxng200ResponseWithDefaults instantiates a new RetrievalSearchSearxng200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetQuery

`func (o *RetrievalSearchSearxng200Response) GetQuery() string`

GetQuery returns the Query field if non-nil, zero value otherwise.

### GetQueryOk

`func (o *RetrievalSearchSearxng200Response) GetQueryOk() (*string, bool)`

GetQueryOk returns a tuple with the Query field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQuery

`func (o *RetrievalSearchSearxng200Response) SetQuery(v string)`

SetQuery sets Query field to given value.


### GetNumberOfResults

`func (o *RetrievalSearchSearxng200Response) GetNumberOfResults() int32`

GetNumberOfResults returns the NumberOfResults field if non-nil, zero value otherwise.

### GetNumberOfResultsOk

`func (o *RetrievalSearchSearxng200Response) GetNumberOfResultsOk() (*int32, bool)`

GetNumberOfResultsOk returns a tuple with the NumberOfResults field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNumberOfResults

`func (o *RetrievalSearchSearxng200Response) SetNumberOfResults(v int32)`

SetNumberOfResults sets NumberOfResults field to given value.


### GetResults

`func (o *RetrievalSearchSearxng200Response) GetResults() []RetrievalSearchSearxng200ResponseResultsInner`

GetResults returns the Results field if non-nil, zero value otherwise.

### GetResultsOk

`func (o *RetrievalSearchSearxng200Response) GetResultsOk() (*[]RetrievalSearchSearxng200ResponseResultsInner, bool)`

GetResultsOk returns a tuple with the Results field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResults

`func (o *RetrievalSearchSearxng200Response) SetResults(v []RetrievalSearchSearxng200ResponseResultsInner)`

SetResults sets Results field to given value.


### GetAnswers

`func (o *RetrievalSearchSearxng200Response) GetAnswers() []string`

GetAnswers returns the Answers field if non-nil, zero value otherwise.

### GetAnswersOk

`func (o *RetrievalSearchSearxng200Response) GetAnswersOk() (*[]string, bool)`

GetAnswersOk returns a tuple with the Answers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAnswers

`func (o *RetrievalSearchSearxng200Response) SetAnswers(v []string)`

SetAnswers sets Answers field to given value.

### HasAnswers

`func (o *RetrievalSearchSearxng200Response) HasAnswers() bool`

HasAnswers returns a boolean if a field has been set.

### GetCorrections

`func (o *RetrievalSearchSearxng200Response) GetCorrections() []string`

GetCorrections returns the Corrections field if non-nil, zero value otherwise.

### GetCorrectionsOk

`func (o *RetrievalSearchSearxng200Response) GetCorrectionsOk() (*[]string, bool)`

GetCorrectionsOk returns a tuple with the Corrections field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCorrections

`func (o *RetrievalSearchSearxng200Response) SetCorrections(v []string)`

SetCorrections sets Corrections field to given value.

### HasCorrections

`func (o *RetrievalSearchSearxng200Response) HasCorrections() bool`

HasCorrections returns a boolean if a field has been set.

### GetInfoboxes

`func (o *RetrievalSearchSearxng200Response) GetInfoboxes() []map[string]interface{}`

GetInfoboxes returns the Infoboxes field if non-nil, zero value otherwise.

### GetInfoboxesOk

`func (o *RetrievalSearchSearxng200Response) GetInfoboxesOk() (*[]map[string]interface{}, bool)`

GetInfoboxesOk returns a tuple with the Infoboxes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInfoboxes

`func (o *RetrievalSearchSearxng200Response) SetInfoboxes(v []map[string]interface{})`

SetInfoboxes sets Infoboxes field to given value.

### HasInfoboxes

`func (o *RetrievalSearchSearxng200Response) HasInfoboxes() bool`

HasInfoboxes returns a boolean if a field has been set.

### GetSuggestions

`func (o *RetrievalSearchSearxng200Response) GetSuggestions() []string`

GetSuggestions returns the Suggestions field if non-nil, zero value otherwise.

### GetSuggestionsOk

`func (o *RetrievalSearchSearxng200Response) GetSuggestionsOk() (*[]string, bool)`

GetSuggestionsOk returns a tuple with the Suggestions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSuggestions

`func (o *RetrievalSearchSearxng200Response) SetSuggestions(v []string)`

SetSuggestions sets Suggestions field to given value.

### HasSuggestions

`func (o *RetrievalSearchSearxng200Response) HasSuggestions() bool`

HasSuggestions returns a boolean if a field has been set.

### GetUnresponsiveEngines

`func (o *RetrievalSearchSearxng200Response) GetUnresponsiveEngines() [][]string`

GetUnresponsiveEngines returns the UnresponsiveEngines field if non-nil, zero value otherwise.

### GetUnresponsiveEnginesOk

`func (o *RetrievalSearchSearxng200Response) GetUnresponsiveEnginesOk() (*[][]string, bool)`

GetUnresponsiveEnginesOk returns a tuple with the UnresponsiveEngines field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnresponsiveEngines

`func (o *RetrievalSearchSearxng200Response) SetUnresponsiveEngines(v [][]string)`

SetUnresponsiveEngines sets UnresponsiveEngines field to given value.

### HasUnresponsiveEngines

`func (o *RetrievalSearchSearxng200Response) HasUnresponsiveEngines() bool`

HasUnresponsiveEngines returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


