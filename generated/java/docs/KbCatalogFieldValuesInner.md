

# KbCatalogFieldValuesInner

## oneOf schemas
* [KbCatalogChoice](KbCatalogChoice.md)
* [String](String.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.KbCatalogFieldValuesInner;
import net.chatpanel.sdk.model.KbCatalogChoice;
import net.chatpanel.sdk.model.String;

public class Example {
    public static void main(String[] args) {
        KbCatalogFieldValuesInner exampleKbCatalogFieldValuesInner = new KbCatalogFieldValuesInner();

        // create a new KbCatalogChoice
        KbCatalogChoice exampleKbCatalogChoice = new KbCatalogChoice();
        // set KbCatalogFieldValuesInner to KbCatalogChoice
        exampleKbCatalogFieldValuesInner.setActualInstance(exampleKbCatalogChoice);
        // to get back the KbCatalogChoice set earlier
        KbCatalogChoice testKbCatalogChoice = (KbCatalogChoice) exampleKbCatalogFieldValuesInner.getActualInstance();

        // create a new String
        String exampleString = new String();
        // set KbCatalogFieldValuesInner to String
        exampleKbCatalogFieldValuesInner.setActualInstance(exampleString);
        // to get back the String set earlier
        String testString = (String) exampleKbCatalogFieldValuesInner.getActualInstance();
    }
}
```


