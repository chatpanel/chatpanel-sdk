
# SmartSearchRequestAllOfFacets

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **people** | **kotlin.collections.List&lt;kotlin.String&gt;** | Names as spoken (first or full). |  [optional] |
| **self** | **kotlin.Boolean** | The person asking (\&quot;what did I promise\&quot;). |  [optional] |
| **says** | [**inline**](#kotlin.collections.List&lt;Says&gt;) |  |  [optional] |
| **owes** | **kotlin.Boolean** | The people named owe something (an action item assigned to them). |  [optional] |
| **topics** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **contains** | [**inline**](#kotlin.collections.List&lt;Contains&gt;) |  |  [optional] |
| **kind** | [**inline**](#Kind) |  |  [optional] |
| **terms** | **kotlin.collections.List&lt;kotlin.String&gt;** | Words the matching line should carry. |  [optional] |
| **mode** | [**inline**](#Mode) |  |  [optional] |


<a id="kotlin.collections.List<Says>"></a>
## Enum: says
| Name | Value |
| ---- | ----- |
| says | decision, commitment, action, question, unanswered, disagreement, agreement, recommendation, experience, concern |


<a id="kotlin.collections.List<Contains>"></a>
## Enum: contains
| Name | Value |
| ---- | ----- |
| contains | link, figure, date, code |


<a id="Kind"></a>
## Enum: kind
| Name | Value |
| ---- | ----- |
| kind | meeting, chat, note |


<a id="Mode"></a>
## Enum: mode
| Name | Value |
| ---- | ----- |
| mode | boost, filter |



