package controller;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

public class PaymentServletJsonTest {

    @Test
    void escapesSpecialCharacters() {
        PaymentServlet servlet = new PaymentServlet();
        String input = "a\"b\\c\nd\re\tf\bg\fh";
        String escaped = servlet.escapeJson(input);
        assertEquals("a\\\"b\\\\c\\nd\\re\\tf\\bg\\fh", escaped);
    }
}
