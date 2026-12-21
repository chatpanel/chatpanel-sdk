# AgentBrowserStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Available** | Pointer to **bool** | A Chromium-family browser is installed for tasks to use. | [optional] 
**Running** | Pointer to **bool** |  | [optional] 
**Headless** | Pointer to **bool** |  | [optional] 
**Tabs** | Pointer to **int32** |  | [optional] 
**Reason** | Pointer to **string** |  | [optional] 
**SignIn** | Pointer to **bool** | Gateway 0.229.0+: the window opened for the person to sign in is still held open. | [optional] 

## Methods

### NewAgentBrowserStatus

`func NewAgentBrowserStatus() *AgentBrowserStatus`

NewAgentBrowserStatus instantiates a new AgentBrowserStatus object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewAgentBrowserStatusWithDefaults

`func NewAgentBrowserStatusWithDefaults() *AgentBrowserStatus`

NewAgentBrowserStatusWithDefaults instantiates a new AgentBrowserStatus object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetAvailable

`func (o *AgentBrowserStatus) GetAvailable() bool`

GetAvailable returns the Available field if non-nil, zero value otherwise.

### GetAvailableOk

`func (o *AgentBrowserStatus) GetAvailableOk() (*bool, bool)`

GetAvailableOk returns a tuple with the Available field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAvailable

`func (o *AgentBrowserStatus) SetAvailable(v bool)`

SetAvailable sets Available field to given value.

### HasAvailable

`func (o *AgentBrowserStatus) HasAvailable() bool`

HasAvailable returns a boolean if a field has been set.

### GetRunning

`func (o *AgentBrowserStatus) GetRunning() bool`

GetRunning returns the Running field if non-nil, zero value otherwise.

### GetRunningOk

`func (o *AgentBrowserStatus) GetRunningOk() (*bool, bool)`

GetRunningOk returns a tuple with the Running field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRunning

`func (o *AgentBrowserStatus) SetRunning(v bool)`

SetRunning sets Running field to given value.

### HasRunning

`func (o *AgentBrowserStatus) HasRunning() bool`

HasRunning returns a boolean if a field has been set.

### GetHeadless

`func (o *AgentBrowserStatus) GetHeadless() bool`

GetHeadless returns the Headless field if non-nil, zero value otherwise.

### GetHeadlessOk

`func (o *AgentBrowserStatus) GetHeadlessOk() (*bool, bool)`

GetHeadlessOk returns a tuple with the Headless field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHeadless

`func (o *AgentBrowserStatus) SetHeadless(v bool)`

SetHeadless sets Headless field to given value.

### HasHeadless

`func (o *AgentBrowserStatus) HasHeadless() bool`

HasHeadless returns a boolean if a field has been set.

### GetTabs

`func (o *AgentBrowserStatus) GetTabs() int32`

GetTabs returns the Tabs field if non-nil, zero value otherwise.

### GetTabsOk

`func (o *AgentBrowserStatus) GetTabsOk() (*int32, bool)`

GetTabsOk returns a tuple with the Tabs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTabs

`func (o *AgentBrowserStatus) SetTabs(v int32)`

SetTabs sets Tabs field to given value.

### HasTabs

`func (o *AgentBrowserStatus) HasTabs() bool`

HasTabs returns a boolean if a field has been set.

### GetReason

`func (o *AgentBrowserStatus) GetReason() string`

GetReason returns the Reason field if non-nil, zero value otherwise.

### GetReasonOk

`func (o *AgentBrowserStatus) GetReasonOk() (*string, bool)`

GetReasonOk returns a tuple with the Reason field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReason

`func (o *AgentBrowserStatus) SetReason(v string)`

SetReason sets Reason field to given value.

### HasReason

`func (o *AgentBrowserStatus) HasReason() bool`

HasReason returns a boolean if a field has been set.

### GetSignIn

`func (o *AgentBrowserStatus) GetSignIn() bool`

GetSignIn returns the SignIn field if non-nil, zero value otherwise.

### GetSignInOk

`func (o *AgentBrowserStatus) GetSignInOk() (*bool, bool)`

GetSignInOk returns a tuple with the SignIn field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSignIn

`func (o *AgentBrowserStatus) SetSignIn(v bool)`

SetSignIn sets SignIn field to given value.

### HasSignIn

`func (o *AgentBrowserStatus) HasSignIn() bool`

HasSignIn returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


