# ChatPanel::CloudProfileListProfilesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** | aws: the shared credentials file (any S3-compatible store, Bedrock) · oci: an OCI config profile (OCI Object Storage, its own API). |  |
| **name** | **String** |  |  |
| **region** | **String** |  | [optional] |
| **endpoint** | **String** | The profile&#39;s endpoint_url | [optional] |
| **usable** | **Boolean** |  |  |
| **why** | **String** | Why a profile cannot sign here. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::CloudProfileListProfilesInner.new(
  from: null,
  name: null,
  region: null,
  endpoint: null,
  usable: null,
  why: null
)
```

