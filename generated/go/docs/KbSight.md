# KbSight

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Model** | **string** | &#x60;auto&#x60;, &#x60;off&#x60;, or the id of a model that can look at a page. | 
**Cloud** | Pointer to **bool** | Allow a model that runs outside this machine and network: the page is sent to it as it is. | [optional] [default to false]

## Methods

### NewKbSight

`func NewKbSight(model string, ) *KbSight`

NewKbSight instantiates a new KbSight object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbSightWithDefaults

`func NewKbSightWithDefaults() *KbSight`

NewKbSightWithDefaults instantiates a new KbSight object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetModel

`func (o *KbSight) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *KbSight) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *KbSight) SetModel(v string)`

SetModel sets Model field to given value.


### GetCloud

`func (o *KbSight) GetCloud() bool`

GetCloud returns the Cloud field if non-nil, zero value otherwise.

### GetCloudOk

`func (o *KbSight) GetCloudOk() (*bool, bool)`

GetCloudOk returns a tuple with the Cloud field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCloud

`func (o *KbSight) SetCloud(v bool)`

SetCloud sets Cloud field to given value.

### HasCloud

`func (o *KbSight) HasCloud() bool`

HasCloud returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


