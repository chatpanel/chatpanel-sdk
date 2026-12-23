

# TasksList200Response


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**ok** | **Boolean** |  |  |
|**tasks** | [**List&lt;TaskSummary&gt;**](TaskSummary.md) |  |  |
|**browser** | [**AgentBrowserStatus**](AgentBrowserStatus.md) |  |  [optional] |
|**takes** | **List&lt;String&gt;** | What a task started here can be given besides its goal: &#x60;pages&#x60; · &#x60;earlier&#x60; · &#x60;bases&#x60; · &#x60;agent&#x60; (the caller may have the person&#39;s coding agent run it) · &#x60;sources&#x60; (since gateway 0.247.0). Read it before sending one of these — a gateway that does not name it drops the field. |  [optional] |



