# RetrievalSearchTavily200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Query** | **string** |  | 
**Answer** | Pointer to **string** |  | [optional] 
**Images** | Pointer to **[]string** |  | [optional] 
**FollowUpQuestions** | Pointer to **[]string** |  | [optional] 
**ResponseTime** | **float32** |  | 
**Results** | [**[]RetrievalSearchTavily200ResponseResultsInner**](RetrievalSearchTavily200ResponseResultsInner.md) |  | 

## Methods

### NewRetrievalSearchTavily200Response

`func NewRetrievalSearchTavily200Response(query string, responseTime float32, results []RetrievalSearchTavily200ResponseResultsInner, ) *RetrievalSearchTavily200Response`

NewRetrievalSearchTavily200Response instantiates a new RetrievalSearchTavily200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRetrievalSearchTavily200ResponseWithDefaults

`func NewRetrievalSearchTavily200ResponseWithDefaults() *RetrievalSearchTavily200Response`

NewRetrievalSearchTavily200ResponseWithDefaults instantiates a new RetrievalSearchTavily200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetQuery

`func (o *RetrievalSearchTavily200Response) GetQuery() string`

GetQuery returns the Query field if non-nil, zero value otherwise.

### GetQueryOk

`func (o *RetrievalSearchTavily200Response) GetQueryOk() (*string, bool)`

GetQueryOk returns a tuple with the Query field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQuery

`func (o *RetrievalSearchTavily200Response) SetQuery(v string)`

SetQuery sets Query field to given value.


### GetAnswer

`func (o *RetrievalSearchTavily200Response) GetAnswer() string`

GetAnswer returns the Answer field if non-nil, zero value otherwise.

### GetAnswerOk

`func (o *RetrievalSearchTavily200Response) GetAnswerOk() (*string, bool)`

GetAnswerOk returns a tuple with the Answer field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAnswer

`func (o *RetrievalSearchTavily200Response) SetAnswer(v string)`

SetAnswer sets Answer field to given value.

### HasAnswer

`func (o *RetrievalSearchTavily200Response) HasAnswer() bool`

HasAnswer returns a boolean if a field has been set.

### GetImages

`func (o *RetrievalSearchTavily200Response) GetImages() []string`

GetImages returns the Images field if non-nil, zero value otherwise.

### GetImagesOk

`func (o *RetrievalSearchTavily200Response) GetImagesOk() (*[]string, bool)`

GetImagesOk returns a tuple with the Images field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetImages

`func (o *RetrievalSearchTavily200Response) SetImages(v []string)`

SetImages sets Images field to given value.

### HasImages

`func (o *RetrievalSearchTavily200Response) HasImages() bool`

HasImages returns a boolean if a field has been set.

### GetFollowUpQuestions

`func (o *RetrievalSearchTavily200Response) GetFollowUpQuestions() []string`

GetFollowUpQuestions returns the FollowUpQuestions field if non-nil, zero value otherwise.

### GetFollowUpQuestionsOk

`func (o *RetrievalSearchTavily200Response) GetFollowUpQuestionsOk() (*[]string, bool)`

GetFollowUpQuestionsOk returns a tuple with the FollowUpQuestions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFollowUpQuestions

`func (o *RetrievalSearchTavily200Response) SetFollowUpQuestions(v []string)`

SetFollowUpQuestions sets FollowUpQuestions field to given value.

### HasFollowUpQuestions

`func (o *RetrievalSearchTavily200Response) HasFollowUpQuestions() bool`

HasFollowUpQuestions returns a boolean if a field has been set.

### GetResponseTime

`func (o *RetrievalSearchTavily200Response) GetResponseTime() float32`

GetResponseTime returns the ResponseTime field if non-nil, zero value otherwise.

### GetResponseTimeOk

`func (o *RetrievalSearchTavily200Response) GetResponseTimeOk() (*float32, bool)`

GetResponseTimeOk returns a tuple with the ResponseTime field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResponseTime

`func (o *RetrievalSearchTavily200Response) SetResponseTime(v float32)`

SetResponseTime sets ResponseTime field to given value.


### GetResults

`func (o *RetrievalSearchTavily200Response) GetResults() []RetrievalSearchTavily200ResponseResultsInner`

GetResults returns the Results field if non-nil, zero value otherwise.

### GetResultsOk

`func (o *RetrievalSearchTavily200Response) GetResultsOk() (*[]RetrievalSearchTavily200ResponseResultsInner, bool)`

GetResultsOk returns a tuple with the Results field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResults

`func (o *RetrievalSearchTavily200Response) SetResults(v []RetrievalSearchTavily200ResponseResultsInner)`

SetResults sets Results field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


