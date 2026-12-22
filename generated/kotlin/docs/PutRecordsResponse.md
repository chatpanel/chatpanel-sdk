
# PutRecordsResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **ok** | **kotlin.Boolean** |  |  |
| **written** | **kotlin.Int** |  |  |
| **ids** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **&#x60;sealed&#x60;** | **kotlin.Int** |  |  [optional] |
| **propertySize** | **kotlin.Int** |  |  [optional] |
| **revs** | **kotlin.collections.Map&lt;kotlin.String, kotlin.Long&gt;** | Each written record&#39;s new revision (gateway 0.63.0+). |  [optional] |
| **conflicts** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | The current record for each one sent with a &#x60;baseRev&#x60; that is no longer current — merge and send again. |  [optional] |
| **merged** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | Gateway 0.64.0+, with &#x60;merge: true&#x60;: each note merged from an outdated copy, as stored (with its new &#x60;rev&#x60;) — replace yours with it. |  [optional] |
| **rev** | **kotlin.Long** | The newest revision after this write. |  [optional] |
| **keptAudio** | [**KeptAudioRemoved**](KeptAudioRemoved.md) |  |  [optional] |



