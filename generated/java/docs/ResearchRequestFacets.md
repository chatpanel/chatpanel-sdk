

# ResearchRequestFacets

Constraints of your own for finding and listing (who, which act, which topic), or `false` to leave them out. Omitted: the question is read for them.

## oneOf schemas
* [Boolean](Boolean.md)
* [FacetConstraints](FacetConstraints.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.ResearchRequestFacets;
import net.chatpanel.sdk.model.Boolean;
import net.chatpanel.sdk.model.FacetConstraints;

public class Example {
    public static void main(String[] args) {
        ResearchRequestFacets exampleResearchRequestFacets = new ResearchRequestFacets();

        // create a new Boolean
        Boolean exampleBoolean = new Boolean();
        // set ResearchRequestFacets to Boolean
        exampleResearchRequestFacets.setActualInstance(exampleBoolean);
        // to get back the Boolean set earlier
        Boolean testBoolean = (Boolean) exampleResearchRequestFacets.getActualInstance();

        // create a new FacetConstraints
        FacetConstraints exampleFacetConstraints = new FacetConstraints();
        // set ResearchRequestFacets to FacetConstraints
        exampleResearchRequestFacets.setActualInstance(exampleFacetConstraints);
        // to get back the FacetConstraints set earlier
        FacetConstraints testFacetConstraints = (FacetConstraints) exampleResearchRequestFacets.getActualInstance();
    }
}
```


