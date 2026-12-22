

# FacetConstraints

Who, what was done, about what — matched against the facets stored with each meeting, chat and note (who spoke which line; whether a line decides, takes something on, asks, is left unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern; the record's topics; what a line carries). They re-rank the keyword results (`boost`, the default) or keep only exact matches (`filter`); records the facets alone find join within the same filters. Never the only signal: a question with none is ranked as before. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**people** | **List&lt;String&gt;** | Names as spoken (first or full). |  [optional] |
|**self** | **Boolean** | The person asking (\&quot;what did I promise\&quot;). |  [optional] |
|**says** | [**List&lt;SaysEnum&gt;**](#List&lt;SaysEnum&gt;) |  |  [optional] |
|**owes** | **Boolean** | The people named owe something (an action item assigned to them). |  [optional] |
|**topics** | **List&lt;String&gt;** |  |  [optional] |
|**contains** | [**List&lt;ContainsEnum&gt;**](#List&lt;ContainsEnum&gt;) |  |  [optional] |
|**kind** | [**KindEnum**](#KindEnum) |  |  [optional] |
|**terms** | **List&lt;String&gt;** | Words the matching line should carry. |  [optional] |
|**mode** | [**ModeEnum**](#ModeEnum) |  |  [optional] |



## Enum: List&lt;SaysEnum&gt;

| Name | Value |
|---- | -----|
| DECISION | &quot;decision&quot; |
| COMMITMENT | &quot;commitment&quot; |
| ACTION | &quot;action&quot; |
| QUESTION | &quot;question&quot; |
| UNANSWERED | &quot;unanswered&quot; |
| DISAGREEMENT | &quot;disagreement&quot; |
| AGREEMENT | &quot;agreement&quot; |
| RECOMMENDATION | &quot;recommendation&quot; |
| EXPERIENCE | &quot;experience&quot; |
| CONCERN | &quot;concern&quot; |



## Enum: List&lt;ContainsEnum&gt;

| Name | Value |
|---- | -----|
| LINK | &quot;link&quot; |
| FIGURE | &quot;figure&quot; |
| DATE | &quot;date&quot; |
| CODE | &quot;code&quot; |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| MEETING | &quot;meeting&quot; |
| CHAT | &quot;chat&quot; |
| NOTE | &quot;note&quot; |



## Enum: ModeEnum

| Name | Value |
|---- | -----|
| BOOST | &quot;boost&quot; |
| FILTER | &quot;filter&quot; |



