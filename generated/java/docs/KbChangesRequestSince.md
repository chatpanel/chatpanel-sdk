

# KbChangesRequestSince

A date, or a time in ms. Without it, everything.

## oneOf schemas
* [LocalDate](LocalDate.md)
* [Long](Long.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.KbChangesRequestSince;
import net.chatpanel.sdk.model.LocalDate;
import net.chatpanel.sdk.model.Long;

public class Example {
    public static void main(String[] args) {
        KbChangesRequestSince exampleKbChangesRequestSince = new KbChangesRequestSince();

        // create a new LocalDate
        LocalDate exampleLocalDate = new LocalDate();
        // set KbChangesRequestSince to LocalDate
        exampleKbChangesRequestSince.setActualInstance(exampleLocalDate);
        // to get back the LocalDate set earlier
        LocalDate testLocalDate = (LocalDate) exampleKbChangesRequestSince.getActualInstance();

        // create a new Long
        Long exampleLong = new Long();
        // set KbChangesRequestSince to Long
        exampleKbChangesRequestSince.setActualInstance(exampleLong);
        // to get back the Long set earlier
        Long testLong = (Long) exampleKbChangesRequestSince.getActualInstance();
    }
}
```


