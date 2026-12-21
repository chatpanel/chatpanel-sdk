# TasksOpenBrowser200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Shown** | **bool** |  | 
**Url** | Pointer to **string** |  | [optional] 
**Browser** | Pointer to [**AgentBrowserStatus**](AgentBrowserStatus.md) |  | [optional] 

## Methods

### NewTasksOpenBrowser200Response

`func NewTasksOpenBrowser200Response(ok bool, shown bool, ) *TasksOpenBrowser200Response`

NewTasksOpenBrowser200Response instantiates a new TasksOpenBrowser200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTasksOpenBrowser200ResponseWithDefaults

`func NewTasksOpenBrowser200ResponseWithDefaults() *TasksOpenBrowser200Response`

NewTasksOpenBrowser200ResponseWithDefaults instantiates a new TasksOpenBrowser200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *TasksOpenBrowser200Response) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *TasksOpenBrowser200Response) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *TasksOpenBrowser200Response) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetShown

`func (o *TasksOpenBrowser200Response) GetShown() bool`

GetShown returns the Shown field if non-nil, zero value otherwise.

### GetShownOk

`func (o *TasksOpenBrowser200Response) GetShownOk() (*bool, bool)`

GetShownOk returns a tuple with the Shown field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetShown

`func (o *TasksOpenBrowser200Response) SetShown(v bool)`

SetShown sets Shown field to given value.


### GetUrl

`func (o *TasksOpenBrowser200Response) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *TasksOpenBrowser200Response) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *TasksOpenBrowser200Response) SetUrl(v string)`

SetUrl sets Url field to given value.

### HasUrl

`func (o *TasksOpenBrowser200Response) HasUrl() bool`

HasUrl returns a boolean if a field has been set.

### GetBrowser

`func (o *TasksOpenBrowser200Response) GetBrowser() AgentBrowserStatus`

GetBrowser returns the Browser field if non-nil, zero value otherwise.

### GetBrowserOk

`func (o *TasksOpenBrowser200Response) GetBrowserOk() (*AgentBrowserStatus, bool)`

GetBrowserOk returns a tuple with the Browser field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBrowser

`func (o *TasksOpenBrowser200Response) SetBrowser(v AgentBrowserStatus)`

SetBrowser sets Browser field to given value.

### HasBrowser

`func (o *TasksOpenBrowser200Response) HasBrowser() bool`

HasBrowser returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


