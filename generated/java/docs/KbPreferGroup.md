

# KbPreferGroup

A step in the order of authority: a tag, several tags of equal standing, or `{ tags, always }`.

## oneOf schemas
* [KbPreferGroupOneOf](KbPreferGroupOneOf.md)
* [List<String>](List<String>.md)
* [String](String.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.KbPreferGroup;
import net.chatpanel.sdk.model.KbPreferGroupOneOf;
import net.chatpanel.sdk.model.List<String>;
import net.chatpanel.sdk.model.String;

public class Example {
    public static void main(String[] args) {
        KbPreferGroup exampleKbPreferGroup = new KbPreferGroup();

        // create a new KbPreferGroupOneOf
        KbPreferGroupOneOf exampleKbPreferGroupOneOf = new KbPreferGroupOneOf();
        // set KbPreferGroup to KbPreferGroupOneOf
        exampleKbPreferGroup.setActualInstance(exampleKbPreferGroupOneOf);
        // to get back the KbPreferGroupOneOf set earlier
        KbPreferGroupOneOf testKbPreferGroupOneOf = (KbPreferGroupOneOf) exampleKbPreferGroup.getActualInstance();

        // create a new List<String>
        List<String> exampleList<String> = new List<String>();
        // set KbPreferGroup to List<String>
        exampleKbPreferGroup.setActualInstance(exampleList<String>);
        // to get back the List<String> set earlier
        List<String> testList<String> = (List<String>) exampleKbPreferGroup.getActualInstance();

        // create a new String
        String exampleString = new String();
        // set KbPreferGroup to String
        exampleKbPreferGroup.setActualInstance(exampleString);
        // to get back the String set earlier
        String testString = (String) exampleKbPreferGroup.getActualInstance();
    }
}
```


