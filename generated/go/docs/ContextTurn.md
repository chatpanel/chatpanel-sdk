# ContextTurn

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ids** | Pointer to **[]string** | The binders&#39; members — searched first and only. | [optional] 
**Line** | Pointer to **string** | One line for the hint on the last user message. | [optional] 
**Instructions** | Pointer to **string** | The binders&#39; instructions | [optional] 
**Bases** | Pointer to [**[]ContextTurnBasesInner**](ContextTurnBasesInner.md) |  | [optional] 
**Folders** | Pointer to [**[]ContextTurnFoldersInner**](ContextTurnFoldersInner.md) | Folders on the caller&#39;s computer its refs point at — browsed by the turn&#39;s read-only file tools, never indexed. | [optional] 
**Closed** | Pointer to [**ContextTurnClosed**](ContextTurnClosed.md) |  | [optional] 
**Tools** | Pointer to [**ContextTurnTools**](ContextTurnTools.md) |  | [optional] 
**Names** | Pointer to **[]string** |  | [optional] 
**ContextIds** | Pointer to **[]string** |  | [optional] 

## Methods

### NewContextTurn

`func NewContextTurn() *ContextTurn`

NewContextTurn instantiates a new ContextTurn object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextTurnWithDefaults

`func NewContextTurnWithDefaults() *ContextTurn`

NewContextTurnWithDefaults instantiates a new ContextTurn object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetIds

`func (o *ContextTurn) GetIds() []string`

GetIds returns the Ids field if non-nil, zero value otherwise.

### GetIdsOk

`func (o *ContextTurn) GetIdsOk() (*[]string, bool)`

GetIdsOk returns a tuple with the Ids field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIds

`func (o *ContextTurn) SetIds(v []string)`

SetIds sets Ids field to given value.

### HasIds

`func (o *ContextTurn) HasIds() bool`

HasIds returns a boolean if a field has been set.

### GetLine

`func (o *ContextTurn) GetLine() string`

GetLine returns the Line field if non-nil, zero value otherwise.

### GetLineOk

`func (o *ContextTurn) GetLineOk() (*string, bool)`

GetLineOk returns a tuple with the Line field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLine

`func (o *ContextTurn) SetLine(v string)`

SetLine sets Line field to given value.

### HasLine

`func (o *ContextTurn) HasLine() bool`

HasLine returns a boolean if a field has been set.

### GetInstructions

`func (o *ContextTurn) GetInstructions() string`

GetInstructions returns the Instructions field if non-nil, zero value otherwise.

### GetInstructionsOk

`func (o *ContextTurn) GetInstructionsOk() (*string, bool)`

GetInstructionsOk returns a tuple with the Instructions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstructions

`func (o *ContextTurn) SetInstructions(v string)`

SetInstructions sets Instructions field to given value.

### HasInstructions

`func (o *ContextTurn) HasInstructions() bool`

HasInstructions returns a boolean if a field has been set.

### GetBases

`func (o *ContextTurn) GetBases() []ContextTurnBasesInner`

GetBases returns the Bases field if non-nil, zero value otherwise.

### GetBasesOk

`func (o *ContextTurn) GetBasesOk() (*[]ContextTurnBasesInner, bool)`

GetBasesOk returns a tuple with the Bases field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBases

`func (o *ContextTurn) SetBases(v []ContextTurnBasesInner)`

SetBases sets Bases field to given value.

### HasBases

`func (o *ContextTurn) HasBases() bool`

HasBases returns a boolean if a field has been set.

### GetFolders

`func (o *ContextTurn) GetFolders() []ContextTurnFoldersInner`

GetFolders returns the Folders field if non-nil, zero value otherwise.

### GetFoldersOk

`func (o *ContextTurn) GetFoldersOk() (*[]ContextTurnFoldersInner, bool)`

GetFoldersOk returns a tuple with the Folders field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFolders

`func (o *ContextTurn) SetFolders(v []ContextTurnFoldersInner)`

SetFolders sets Folders field to given value.

### HasFolders

`func (o *ContextTurn) HasFolders() bool`

HasFolders returns a boolean if a field has been set.

### GetClosed

`func (o *ContextTurn) GetClosed() ContextTurnClosed`

GetClosed returns the Closed field if non-nil, zero value otherwise.

### GetClosedOk

`func (o *ContextTurn) GetClosedOk() (*ContextTurnClosed, bool)`

GetClosedOk returns a tuple with the Closed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetClosed

`func (o *ContextTurn) SetClosed(v ContextTurnClosed)`

SetClosed sets Closed field to given value.

### HasClosed

`func (o *ContextTurn) HasClosed() bool`

HasClosed returns a boolean if a field has been set.

### GetTools

`func (o *ContextTurn) GetTools() ContextTurnTools`

GetTools returns the Tools field if non-nil, zero value otherwise.

### GetToolsOk

`func (o *ContextTurn) GetToolsOk() (*ContextTurnTools, bool)`

GetToolsOk returns a tuple with the Tools field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTools

`func (o *ContextTurn) SetTools(v ContextTurnTools)`

SetTools sets Tools field to given value.

### HasTools

`func (o *ContextTurn) HasTools() bool`

HasTools returns a boolean if a field has been set.

### GetNames

`func (o *ContextTurn) GetNames() []string`

GetNames returns the Names field if non-nil, zero value otherwise.

### GetNamesOk

`func (o *ContextTurn) GetNamesOk() (*[]string, bool)`

GetNamesOk returns a tuple with the Names field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNames

`func (o *ContextTurn) SetNames(v []string)`

SetNames sets Names field to given value.

### HasNames

`func (o *ContextTurn) HasNames() bool`

HasNames returns a boolean if a field has been set.

### GetContextIds

`func (o *ContextTurn) GetContextIds() []string`

GetContextIds returns the ContextIds field if non-nil, zero value otherwise.

### GetContextIdsOk

`func (o *ContextTurn) GetContextIdsOk() (*[]string, bool)`

GetContextIdsOk returns a tuple with the ContextIds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetContextIds

`func (o *ContextTurn) SetContextIds(v []string)`

SetContextIds sets ContextIds field to given value.

### HasContextIds

`func (o *ContextTurn) HasContextIds() bool`

HasContextIds returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


