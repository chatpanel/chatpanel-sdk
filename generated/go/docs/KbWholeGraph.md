# KbWholeGraph

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Nodes** | [**[]KbWholeGraphNodesInner**](KbWholeGraphNodesInner.md) |  | 
**Edges** | [**[]KbWholeGraphEdgesInner**](KbWholeGraphEdgesInner.md) |  | 
**Communities** | [**[]KbWholeGraphCommunitiesInner**](KbWholeGraphCommunitiesInner.md) |  | 
**Total** | Pointer to [**KbWholeGraphTotal**](KbWholeGraphTotal.md) |  | [optional] 
**Items** | Pointer to [**[]KbWholeGraphItemsInner**](KbWholeGraphItemsInner.md) | The Library only: every thing it holds, each beside the names it says. | [optional] 

## Methods

### NewKbWholeGraph

`func NewKbWholeGraph(nodes []KbWholeGraphNodesInner, edges []KbWholeGraphEdgesInner, communities []KbWholeGraphCommunitiesInner, ) *KbWholeGraph`

NewKbWholeGraph instantiates a new KbWholeGraph object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbWholeGraphWithDefaults

`func NewKbWholeGraphWithDefaults() *KbWholeGraph`

NewKbWholeGraphWithDefaults instantiates a new KbWholeGraph object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetNodes

`func (o *KbWholeGraph) GetNodes() []KbWholeGraphNodesInner`

GetNodes returns the Nodes field if non-nil, zero value otherwise.

### GetNodesOk

`func (o *KbWholeGraph) GetNodesOk() (*[]KbWholeGraphNodesInner, bool)`

GetNodesOk returns a tuple with the Nodes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNodes

`func (o *KbWholeGraph) SetNodes(v []KbWholeGraphNodesInner)`

SetNodes sets Nodes field to given value.


### GetEdges

`func (o *KbWholeGraph) GetEdges() []KbWholeGraphEdgesInner`

GetEdges returns the Edges field if non-nil, zero value otherwise.

### GetEdgesOk

`func (o *KbWholeGraph) GetEdgesOk() (*[]KbWholeGraphEdgesInner, bool)`

GetEdgesOk returns a tuple with the Edges field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEdges

`func (o *KbWholeGraph) SetEdges(v []KbWholeGraphEdgesInner)`

SetEdges sets Edges field to given value.


### GetCommunities

`func (o *KbWholeGraph) GetCommunities() []KbWholeGraphCommunitiesInner`

GetCommunities returns the Communities field if non-nil, zero value otherwise.

### GetCommunitiesOk

`func (o *KbWholeGraph) GetCommunitiesOk() (*[]KbWholeGraphCommunitiesInner, bool)`

GetCommunitiesOk returns a tuple with the Communities field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCommunities

`func (o *KbWholeGraph) SetCommunities(v []KbWholeGraphCommunitiesInner)`

SetCommunities sets Communities field to given value.


### GetTotal

`func (o *KbWholeGraph) GetTotal() KbWholeGraphTotal`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *KbWholeGraph) GetTotalOk() (*KbWholeGraphTotal, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *KbWholeGraph) SetTotal(v KbWholeGraphTotal)`

SetTotal sets Total field to given value.

### HasTotal

`func (o *KbWholeGraph) HasTotal() bool`

HasTotal returns a boolean if a field has been set.

### GetItems

`func (o *KbWholeGraph) GetItems() []KbWholeGraphItemsInner`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *KbWholeGraph) GetItemsOk() (*[]KbWholeGraphItemsInner, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *KbWholeGraph) SetItems(v []KbWholeGraphItemsInner)`

SetItems sets Items field to given value.

### HasItems

`func (o *KbWholeGraph) HasItems() bool`

HasItems returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


