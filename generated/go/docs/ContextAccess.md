# ContextAccess

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Agents** | Pointer to **[]string** | Agents that may find and use it, by name; null &#x3D; none. | [optional] 
**People** | Pointer to **map[string]string** | A person&#39;s id or &#x60;group:&lt;id&gt;&#x60; → role. | [optional] 
**NoAccess** | Pointer to **string** | What a viewer sees of a ref they cannot open in its own system. | [optional] 

## Methods

### NewContextAccess

`func NewContextAccess() *ContextAccess`

NewContextAccess instantiates a new ContextAccess object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextAccessWithDefaults

`func NewContextAccessWithDefaults() *ContextAccess`

NewContextAccessWithDefaults instantiates a new ContextAccess object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetAgents

`func (o *ContextAccess) GetAgents() []string`

GetAgents returns the Agents field if non-nil, zero value otherwise.

### GetAgentsOk

`func (o *ContextAccess) GetAgentsOk() (*[]string, bool)`

GetAgentsOk returns a tuple with the Agents field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgents

`func (o *ContextAccess) SetAgents(v []string)`

SetAgents sets Agents field to given value.

### HasAgents

`func (o *ContextAccess) HasAgents() bool`

HasAgents returns a boolean if a field has been set.

### SetAgentsNil

`func (o *ContextAccess) SetAgentsNil(b bool)`

 SetAgentsNil sets the value for Agents to be an explicit nil

### UnsetAgents
`func (o *ContextAccess) UnsetAgents()`

UnsetAgents ensures that no value is present for Agents, not even an explicit nil
### GetPeople

`func (o *ContextAccess) GetPeople() map[string]string`

GetPeople returns the People field if non-nil, zero value otherwise.

### GetPeopleOk

`func (o *ContextAccess) GetPeopleOk() (*map[string]string, bool)`

GetPeopleOk returns a tuple with the People field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPeople

`func (o *ContextAccess) SetPeople(v map[string]string)`

SetPeople sets People field to given value.

### HasPeople

`func (o *ContextAccess) HasPeople() bool`

HasPeople returns a boolean if a field has been set.

### GetNoAccess

`func (o *ContextAccess) GetNoAccess() string`

GetNoAccess returns the NoAccess field if non-nil, zero value otherwise.

### GetNoAccessOk

`func (o *ContextAccess) GetNoAccessOk() (*string, bool)`

GetNoAccessOk returns a tuple with the NoAccess field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNoAccess

`func (o *ContextAccess) SetNoAccess(v string)`

SetNoAccess sets NoAccess field to given value.

### HasNoAccess

`func (o *ContextAccess) HasNoAccess() bool`

HasNoAccess returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


