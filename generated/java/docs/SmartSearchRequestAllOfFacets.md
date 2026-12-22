

# SmartSearchRequestAllOfFacets

Constraints of your own (they win over what the question states), or `false` to rank by the words alone. Omitted: the question is read for a person, an act, a topic and a kind.

## oneOf schemas
* [Boolean](Boolean.md)
* [FacetConstraints](FacetConstraints.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.SmartSearchRequestAllOfFacets;
import net.chatpanel.sdk.model.Boolean;
import net.chatpanel.sdk.model.FacetConstraints;

public class Example {
    public static void main(String[] args) {
        SmartSearchRequestAllOfFacets exampleSmartSearchRequestAllOfFacets = new SmartSearchRequestAllOfFacets();

        // create a new Boolean
        Boolean exampleBoolean = new Boolean();
        // set SmartSearchRequestAllOfFacets to Boolean
        exampleSmartSearchRequestAllOfFacets.setActualInstance(exampleBoolean);
        // to get back the Boolean set earlier
        Boolean testBoolean = (Boolean) exampleSmartSearchRequestAllOfFacets.getActualInstance();

        // create a new FacetConstraints
        FacetConstraints exampleFacetConstraints = new FacetConstraints();
        // set SmartSearchRequestAllOfFacets to FacetConstraints
        exampleSmartSearchRequestAllOfFacets.setActualInstance(exampleFacetConstraints);
        // to get back the FacetConstraints set earlier
        FacetConstraints testFacetConstraints = (FacetConstraints) exampleSmartSearchRequestAllOfFacets.getActualInstance();
    }
}
```


