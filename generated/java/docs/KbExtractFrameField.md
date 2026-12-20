

# KbExtractFrameField

On a `step`, the field's id; on a `field`, the field as `fields` would hold it.

## oneOf schemas
* [KbExtractResult](KbExtractResult.md)
* [String](String.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.KbExtractFrameField;
import net.chatpanel.sdk.model.KbExtractResult;
import net.chatpanel.sdk.model.String;

public class Example {
    public static void main(String[] args) {
        KbExtractFrameField exampleKbExtractFrameField = new KbExtractFrameField();

        // create a new KbExtractResult
        KbExtractResult exampleKbExtractResult = new KbExtractResult();
        // set KbExtractFrameField to KbExtractResult
        exampleKbExtractFrameField.setActualInstance(exampleKbExtractResult);
        // to get back the KbExtractResult set earlier
        KbExtractResult testKbExtractResult = (KbExtractResult) exampleKbExtractFrameField.getActualInstance();

        // create a new String
        String exampleString = new String();
        // set KbExtractFrameField to String
        exampleKbExtractFrameField.setActualInstance(exampleString);
        // to get back the String set earlier
        String testString = (String) exampleKbExtractFrameField.getActualInstance();
    }
}
```


