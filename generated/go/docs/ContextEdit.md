# ContextEdit

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | Pointer to **string** |  | [optional] 
**Color** | Pointer to **string** |  | [optional] 
**About** | Pointer to **string** |  | [optional] 
**Keywords** | Pointer to **[]string** |  | [optional] 
**Instructions** | Pointer to **string** |  | [optional] 
**McpServers** | Pointer to **[]string** |  | [optional] 
**Skills** | Pointer to **[]string** |  | [optional] 
**NoAccess** | Pointer to **string** | Needs the manage role. | [optional] 
**Agents** | Pointer to **[]string** | Needs the manage role. | [optional] 

## Methods

### NewContextEdit

`func NewContextEdit() *ContextEdit`

NewContextEdit instantiates a new ContextEdit object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextEditWithDefaults

`func NewContextEditWithDefaults() *ContextEdit`

NewContextEditWithDefaults instantiates a new ContextEdit object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *ContextEdit) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ContextEdit) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ContextEdit) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *ContextEdit) HasName() bool`

HasName returns a boolean if a field has been set.

### GetColor

`func (o *ContextEdit) GetColor() string`

GetColor returns the Color field if non-nil, zero value otherwise.

### GetColorOk

`func (o *ContextEdit) GetColorOk() (*string, bool)`

GetColorOk returns a tuple with the Color field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetColor

`func (o *ContextEdit) SetColor(v string)`

SetColor sets Color field to given value.

### HasColor

`func (o *ContextEdit) HasColor() bool`

HasColor returns a boolean if a field has been set.

### GetAbout

`func (o *ContextEdit) GetAbout() string`

GetAbout returns the About field if non-nil, zero value otherwise.

### GetAboutOk

`func (o *ContextEdit) GetAboutOk() (*string, bool)`

GetAboutOk returns a tuple with the About field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAbout

`func (o *ContextEdit) SetAbout(v string)`

SetAbout sets About field to given value.

### HasAbout

`func (o *ContextEdit) HasAbout() bool`

HasAbout returns a boolean if a field has been set.

### GetKeywords

`func (o *ContextEdit) GetKeywords() []string`

GetKeywords returns the Keywords field if non-nil, zero value otherwise.

### GetKeywordsOk

`func (o *ContextEdit) GetKeywordsOk() (*[]string, bool)`

GetKeywordsOk returns a tuple with the Keywords field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKeywords

`func (o *ContextEdit) SetKeywords(v []string)`

SetKeywords sets Keywords field to given value.

### HasKeywords

`func (o *ContextEdit) HasKeywords() bool`

HasKeywords returns a boolean if a field has been set.

### GetInstructions

`func (o *ContextEdit) GetInstructions() string`

GetInstructions returns the Instructions field if non-nil, zero value otherwise.

### GetInstructionsOk

`func (o *ContextEdit) GetInstructionsOk() (*string, bool)`

GetInstructionsOk returns a tuple with the Instructions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstructions

`func (o *ContextEdit) SetInstructions(v string)`

SetInstructions sets Instructions field to given value.

### HasInstructions

`func (o *ContextEdit) HasInstructions() bool`

HasInstructions returns a boolean if a field has been set.

### GetMcpServers

`func (o *ContextEdit) GetMcpServers() []string`

GetMcpServers returns the McpServers field if non-nil, zero value otherwise.

### GetMcpServersOk

`func (o *ContextEdit) GetMcpServersOk() (*[]string, bool)`

GetMcpServersOk returns a tuple with the McpServers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMcpServers

`func (o *ContextEdit) SetMcpServers(v []string)`

SetMcpServers sets McpServers field to given value.

### HasMcpServers

`func (o *ContextEdit) HasMcpServers() bool`

HasMcpServers returns a boolean if a field has been set.

### SetMcpServersNil

`func (o *ContextEdit) SetMcpServersNil(b bool)`

 SetMcpServersNil sets the value for McpServers to be an explicit nil

### UnsetMcpServers
`func (o *ContextEdit) UnsetMcpServers()`

UnsetMcpServers ensures that no value is present for McpServers, not even an explicit nil
### GetSkills

`func (o *ContextEdit) GetSkills() []string`

GetSkills returns the Skills field if non-nil, zero value otherwise.

### GetSkillsOk

`func (o *ContextEdit) GetSkillsOk() (*[]string, bool)`

GetSkillsOk returns a tuple with the Skills field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSkills

`func (o *ContextEdit) SetSkills(v []string)`

SetSkills sets Skills field to given value.

### HasSkills

`func (o *ContextEdit) HasSkills() bool`

HasSkills returns a boolean if a field has been set.

### SetSkillsNil

`func (o *ContextEdit) SetSkillsNil(b bool)`

 SetSkillsNil sets the value for Skills to be an explicit nil

### UnsetSkills
`func (o *ContextEdit) UnsetSkills()`

UnsetSkills ensures that no value is present for Skills, not even an explicit nil
### GetNoAccess

`func (o *ContextEdit) GetNoAccess() string`

GetNoAccess returns the NoAccess field if non-nil, zero value otherwise.

### GetNoAccessOk

`func (o *ContextEdit) GetNoAccessOk() (*string, bool)`

GetNoAccessOk returns a tuple with the NoAccess field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNoAccess

`func (o *ContextEdit) SetNoAccess(v string)`

SetNoAccess sets NoAccess field to given value.

### HasNoAccess

`func (o *ContextEdit) HasNoAccess() bool`

HasNoAccess returns a boolean if a field has been set.

### GetAgents

`func (o *ContextEdit) GetAgents() []string`

GetAgents returns the Agents field if non-nil, zero value otherwise.

### GetAgentsOk

`func (o *ContextEdit) GetAgentsOk() (*[]string, bool)`

GetAgentsOk returns a tuple with the Agents field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgents

`func (o *ContextEdit) SetAgents(v []string)`

SetAgents sets Agents field to given value.

### HasAgents

`func (o *ContextEdit) HasAgents() bool`

HasAgents returns a boolean if a field has been set.

### SetAgentsNil

`func (o *ContextEdit) SetAgentsNil(b bool)`

 SetAgentsNil sets the value for Agents to be an explicit nil

### UnsetAgents
`func (o *ContextEdit) UnsetAgents()`

UnsetAgents ensures that no value is present for Agents, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


