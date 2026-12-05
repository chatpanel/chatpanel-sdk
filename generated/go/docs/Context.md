# Context

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**Color** | **string** |  | 
**About** | **string** |  | 
**Keywords** | **[]string** |  | 
**Counts** | Pointer to [**ContextCounts**](ContextCounts.md) |  | [optional] 
**Last** | Pointer to **int64** | The newest item&#39;s time (ms). | [optional] 
**UpdatedAt** | **int64** |  | 
**Instructions** | Pointer to **string** | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. | [optional] 
**Refs** | Pointer to [**[]ContextRef**](ContextRef.md) | What it points at, by reference (v2). A ref the caller cannot open in its own system is &#x60;locked&#x60; (name only) or absent (hidden), as the context&#39;s creator chose. | [optional] 
**McpServers** | Pointer to **[]string** | The MCP servers a turn inside it may find; null &#x3D; every one (v2). | [optional] 
**Skills** | Pointer to **[]string** | The skills a turn inside it may find; null &#x3D; every one (v2). | [optional] 
**Access** | Pointer to [**ContextAccess**](ContextAccess.md) |  | [optional] 

## Methods

### NewContext

`func NewContext(id string, title string, color string, about string, keywords []string, updatedAt int64, ) *Context`

NewContext instantiates a new Context object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextWithDefaults

`func NewContextWithDefaults() *Context`

NewContextWithDefaults instantiates a new Context object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Context) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Context) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Context) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *Context) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *Context) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *Context) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetColor

`func (o *Context) GetColor() string`

GetColor returns the Color field if non-nil, zero value otherwise.

### GetColorOk

`func (o *Context) GetColorOk() (*string, bool)`

GetColorOk returns a tuple with the Color field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetColor

`func (o *Context) SetColor(v string)`

SetColor sets Color field to given value.


### GetAbout

`func (o *Context) GetAbout() string`

GetAbout returns the About field if non-nil, zero value otherwise.

### GetAboutOk

`func (o *Context) GetAboutOk() (*string, bool)`

GetAboutOk returns a tuple with the About field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAbout

`func (o *Context) SetAbout(v string)`

SetAbout sets About field to given value.


### GetKeywords

`func (o *Context) GetKeywords() []string`

GetKeywords returns the Keywords field if non-nil, zero value otherwise.

### GetKeywordsOk

`func (o *Context) GetKeywordsOk() (*[]string, bool)`

GetKeywordsOk returns a tuple with the Keywords field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKeywords

`func (o *Context) SetKeywords(v []string)`

SetKeywords sets Keywords field to given value.


### GetCounts

`func (o *Context) GetCounts() ContextCounts`

GetCounts returns the Counts field if non-nil, zero value otherwise.

### GetCountsOk

`func (o *Context) GetCountsOk() (*ContextCounts, bool)`

GetCountsOk returns a tuple with the Counts field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCounts

`func (o *Context) SetCounts(v ContextCounts)`

SetCounts sets Counts field to given value.

### HasCounts

`func (o *Context) HasCounts() bool`

HasCounts returns a boolean if a field has been set.

### GetLast

`func (o *Context) GetLast() int64`

GetLast returns the Last field if non-nil, zero value otherwise.

### GetLastOk

`func (o *Context) GetLastOk() (*int64, bool)`

GetLastOk returns a tuple with the Last field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLast

`func (o *Context) SetLast(v int64)`

SetLast sets Last field to given value.

### HasLast

`func (o *Context) HasLast() bool`

HasLast returns a boolean if a field has been set.

### GetUpdatedAt

`func (o *Context) GetUpdatedAt() int64`

GetUpdatedAt returns the UpdatedAt field if non-nil, zero value otherwise.

### GetUpdatedAtOk

`func (o *Context) GetUpdatedAtOk() (*int64, bool)`

GetUpdatedAtOk returns a tuple with the UpdatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUpdatedAt

`func (o *Context) SetUpdatedAt(v int64)`

SetUpdatedAt sets UpdatedAt field to given value.


### GetInstructions

`func (o *Context) GetInstructions() string`

GetInstructions returns the Instructions field if non-nil, zero value otherwise.

### GetInstructionsOk

`func (o *Context) GetInstructionsOk() (*string, bool)`

GetInstructionsOk returns a tuple with the Instructions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstructions

`func (o *Context) SetInstructions(v string)`

SetInstructions sets Instructions field to given value.

### HasInstructions

`func (o *Context) HasInstructions() bool`

HasInstructions returns a boolean if a field has been set.

### GetRefs

`func (o *Context) GetRefs() []ContextRef`

GetRefs returns the Refs field if non-nil, zero value otherwise.

### GetRefsOk

`func (o *Context) GetRefsOk() (*[]ContextRef, bool)`

GetRefsOk returns a tuple with the Refs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRefs

`func (o *Context) SetRefs(v []ContextRef)`

SetRefs sets Refs field to given value.

### HasRefs

`func (o *Context) HasRefs() bool`

HasRefs returns a boolean if a field has been set.

### GetMcpServers

`func (o *Context) GetMcpServers() []string`

GetMcpServers returns the McpServers field if non-nil, zero value otherwise.

### GetMcpServersOk

`func (o *Context) GetMcpServersOk() (*[]string, bool)`

GetMcpServersOk returns a tuple with the McpServers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMcpServers

`func (o *Context) SetMcpServers(v []string)`

SetMcpServers sets McpServers field to given value.

### HasMcpServers

`func (o *Context) HasMcpServers() bool`

HasMcpServers returns a boolean if a field has been set.

### SetMcpServersNil

`func (o *Context) SetMcpServersNil(b bool)`

 SetMcpServersNil sets the value for McpServers to be an explicit nil

### UnsetMcpServers
`func (o *Context) UnsetMcpServers()`

UnsetMcpServers ensures that no value is present for McpServers, not even an explicit nil
### GetSkills

`func (o *Context) GetSkills() []string`

GetSkills returns the Skills field if non-nil, zero value otherwise.

### GetSkillsOk

`func (o *Context) GetSkillsOk() (*[]string, bool)`

GetSkillsOk returns a tuple with the Skills field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSkills

`func (o *Context) SetSkills(v []string)`

SetSkills sets Skills field to given value.

### HasSkills

`func (o *Context) HasSkills() bool`

HasSkills returns a boolean if a field has been set.

### SetSkillsNil

`func (o *Context) SetSkillsNil(b bool)`

 SetSkillsNil sets the value for Skills to be an explicit nil

### UnsetSkills
`func (o *Context) UnsetSkills()`

UnsetSkills ensures that no value is present for Skills, not even an explicit nil
### GetAccess

`func (o *Context) GetAccess() ContextAccess`

GetAccess returns the Access field if non-nil, zero value otherwise.

### GetAccessOk

`func (o *Context) GetAccessOk() (*ContextAccess, bool)`

GetAccessOk returns a tuple with the Access field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAccess

`func (o *Context) SetAccess(v ContextAccess)`

SetAccess sets Access field to given value.

### HasAccess

`func (o *Context) HasAccess() bool`

HasAccess returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


