import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;

class StringMethodsTest {

    @Nested
    class Exercise1Artist {

        @Test
        void returnsTheTextBeforeTheSeparator() {
            assertEquals("Miles Davis", StringMethods.artist("Miles Davis - So What"));
        }

        @Test
        void keepsAHyphenInsideTheName() {
            assertEquals("Jay-Z", StringMethods.artist("Jay-Z - Encore"),
                    "The separator is a hyphen with a space on each side");
        }
    }
}
