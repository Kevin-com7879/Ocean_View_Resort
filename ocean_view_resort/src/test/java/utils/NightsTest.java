package utils;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.sql.Date;

import org.junit.jupiter.api.Test;

public class NightsTest {

    @Test
    void calculatesOneNightForSameDay() {
        Date in = Date.valueOf("2024-01-10");
        Date out = Date.valueOf("2024-01-10");
        assertEquals(1L, Nights.calculateNights(in, out));
    }

    @Test
    void calculatesMultipleNightsForDifferentDays() {
        Date in = Date.valueOf("2024-01-10");
        Date out = Date.valueOf("2024-01-13");
        assertEquals(3L, Nights.calculateNights(in, out));
    }

    @Test
    void defaultsToOneNightForInvalidRange() {
        Date in = Date.valueOf("2024-01-13");
        Date out = Date.valueOf("2024-01-10");
        assertEquals(1L, Nights.calculateNights(in, out));
    }
}
