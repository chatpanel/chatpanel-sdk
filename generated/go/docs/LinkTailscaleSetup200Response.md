# LinkTailscaleSetup200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Enabled** | **bool** |  | 
**Route** | Pointer to **string** |  | [optional] 
**Relay** | Pointer to **string** |  | [optional] 
**Tunnel** | Pointer to **string** |  | [optional] 
**Problem** | Pointer to **string** |  | [optional] 
**Routes** | Pointer to **[]map[string]interface{}** |  | [optional] 
**Setup** | Pointer to **map[string]interface{}** |  | [optional] 
**Devices** | [**[]LinkDevice**](LinkDevice.md) |  | 
**Pairing** | Pointer to **map[string]interface{}** | A phone code waiting to be scanned. | [optional] 
**PartnerPairing** | Pointer to **map[string]interface{}** | A partner code waiting to be used. | [optional] 
**AgentSessions** | Pointer to **bool** |  | [optional] 
**Tailscale** | Pointer to [**TailscaleState**](TailscaleState.md) |  | [optional] 

## Methods

### NewLinkTailscaleSetup200Response

`func NewLinkTailscaleSetup200Response(enabled bool, devices []LinkDevice, ) *LinkTailscaleSetup200Response`

NewLinkTailscaleSetup200Response instantiates a new LinkTailscaleSetup200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewLinkTailscaleSetup200ResponseWithDefaults

`func NewLinkTailscaleSetup200ResponseWithDefaults() *LinkTailscaleSetup200Response`

NewLinkTailscaleSetup200ResponseWithDefaults instantiates a new LinkTailscaleSetup200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetEnabled

`func (o *LinkTailscaleSetup200Response) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *LinkTailscaleSetup200Response) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *LinkTailscaleSetup200Response) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.


### GetRoute

`func (o *LinkTailscaleSetup200Response) GetRoute() string`

GetRoute returns the Route field if non-nil, zero value otherwise.

### GetRouteOk

`func (o *LinkTailscaleSetup200Response) GetRouteOk() (*string, bool)`

GetRouteOk returns a tuple with the Route field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoute

`func (o *LinkTailscaleSetup200Response) SetRoute(v string)`

SetRoute sets Route field to given value.

### HasRoute

`func (o *LinkTailscaleSetup200Response) HasRoute() bool`

HasRoute returns a boolean if a field has been set.

### GetRelay

`func (o *LinkTailscaleSetup200Response) GetRelay() string`

GetRelay returns the Relay field if non-nil, zero value otherwise.

### GetRelayOk

`func (o *LinkTailscaleSetup200Response) GetRelayOk() (*string, bool)`

GetRelayOk returns a tuple with the Relay field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRelay

`func (o *LinkTailscaleSetup200Response) SetRelay(v string)`

SetRelay sets Relay field to given value.

### HasRelay

`func (o *LinkTailscaleSetup200Response) HasRelay() bool`

HasRelay returns a boolean if a field has been set.

### GetTunnel

`func (o *LinkTailscaleSetup200Response) GetTunnel() string`

GetTunnel returns the Tunnel field if non-nil, zero value otherwise.

### GetTunnelOk

`func (o *LinkTailscaleSetup200Response) GetTunnelOk() (*string, bool)`

GetTunnelOk returns a tuple with the Tunnel field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTunnel

`func (o *LinkTailscaleSetup200Response) SetTunnel(v string)`

SetTunnel sets Tunnel field to given value.

### HasTunnel

`func (o *LinkTailscaleSetup200Response) HasTunnel() bool`

HasTunnel returns a boolean if a field has been set.

### GetProblem

`func (o *LinkTailscaleSetup200Response) GetProblem() string`

GetProblem returns the Problem field if non-nil, zero value otherwise.

### GetProblemOk

`func (o *LinkTailscaleSetup200Response) GetProblemOk() (*string, bool)`

GetProblemOk returns a tuple with the Problem field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProblem

`func (o *LinkTailscaleSetup200Response) SetProblem(v string)`

SetProblem sets Problem field to given value.

### HasProblem

`func (o *LinkTailscaleSetup200Response) HasProblem() bool`

HasProblem returns a boolean if a field has been set.

### GetRoutes

`func (o *LinkTailscaleSetup200Response) GetRoutes() []map[string]interface{}`

GetRoutes returns the Routes field if non-nil, zero value otherwise.

### GetRoutesOk

`func (o *LinkTailscaleSetup200Response) GetRoutesOk() (*[]map[string]interface{}, bool)`

GetRoutesOk returns a tuple with the Routes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoutes

`func (o *LinkTailscaleSetup200Response) SetRoutes(v []map[string]interface{})`

SetRoutes sets Routes field to given value.

### HasRoutes

`func (o *LinkTailscaleSetup200Response) HasRoutes() bool`

HasRoutes returns a boolean if a field has been set.

### GetSetup

`func (o *LinkTailscaleSetup200Response) GetSetup() map[string]interface{}`

GetSetup returns the Setup field if non-nil, zero value otherwise.

### GetSetupOk

`func (o *LinkTailscaleSetup200Response) GetSetupOk() (*map[string]interface{}, bool)`

GetSetupOk returns a tuple with the Setup field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSetup

`func (o *LinkTailscaleSetup200Response) SetSetup(v map[string]interface{})`

SetSetup sets Setup field to given value.

### HasSetup

`func (o *LinkTailscaleSetup200Response) HasSetup() bool`

HasSetup returns a boolean if a field has been set.

### GetDevices

`func (o *LinkTailscaleSetup200Response) GetDevices() []LinkDevice`

GetDevices returns the Devices field if non-nil, zero value otherwise.

### GetDevicesOk

`func (o *LinkTailscaleSetup200Response) GetDevicesOk() (*[]LinkDevice, bool)`

GetDevicesOk returns a tuple with the Devices field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDevices

`func (o *LinkTailscaleSetup200Response) SetDevices(v []LinkDevice)`

SetDevices sets Devices field to given value.


### GetPairing

`func (o *LinkTailscaleSetup200Response) GetPairing() map[string]interface{}`

GetPairing returns the Pairing field if non-nil, zero value otherwise.

### GetPairingOk

`func (o *LinkTailscaleSetup200Response) GetPairingOk() (*map[string]interface{}, bool)`

GetPairingOk returns a tuple with the Pairing field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPairing

`func (o *LinkTailscaleSetup200Response) SetPairing(v map[string]interface{})`

SetPairing sets Pairing field to given value.

### HasPairing

`func (o *LinkTailscaleSetup200Response) HasPairing() bool`

HasPairing returns a boolean if a field has been set.

### GetPartnerPairing

`func (o *LinkTailscaleSetup200Response) GetPartnerPairing() map[string]interface{}`

GetPartnerPairing returns the PartnerPairing field if non-nil, zero value otherwise.

### GetPartnerPairingOk

`func (o *LinkTailscaleSetup200Response) GetPartnerPairingOk() (*map[string]interface{}, bool)`

GetPartnerPairingOk returns a tuple with the PartnerPairing field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPartnerPairing

`func (o *LinkTailscaleSetup200Response) SetPartnerPairing(v map[string]interface{})`

SetPartnerPairing sets PartnerPairing field to given value.

### HasPartnerPairing

`func (o *LinkTailscaleSetup200Response) HasPartnerPairing() bool`

HasPartnerPairing returns a boolean if a field has been set.

### GetAgentSessions

`func (o *LinkTailscaleSetup200Response) GetAgentSessions() bool`

GetAgentSessions returns the AgentSessions field if non-nil, zero value otherwise.

### GetAgentSessionsOk

`func (o *LinkTailscaleSetup200Response) GetAgentSessionsOk() (*bool, bool)`

GetAgentSessionsOk returns a tuple with the AgentSessions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentSessions

`func (o *LinkTailscaleSetup200Response) SetAgentSessions(v bool)`

SetAgentSessions sets AgentSessions field to given value.

### HasAgentSessions

`func (o *LinkTailscaleSetup200Response) HasAgentSessions() bool`

HasAgentSessions returns a boolean if a field has been set.

### GetTailscale

`func (o *LinkTailscaleSetup200Response) GetTailscale() TailscaleState`

GetTailscale returns the Tailscale field if non-nil, zero value otherwise.

### GetTailscaleOk

`func (o *LinkTailscaleSetup200Response) GetTailscaleOk() (*TailscaleState, bool)`

GetTailscaleOk returns a tuple with the Tailscale field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTailscale

`func (o *LinkTailscaleSetup200Response) SetTailscale(v TailscaleState)`

SetTailscale sets Tailscale field to given value.

### HasTailscale

`func (o *LinkTailscaleSetup200Response) HasTailscale() bool`

HasTailscale returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


