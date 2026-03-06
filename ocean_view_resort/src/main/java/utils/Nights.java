package utils;

import java.sql.Date;

public final class Nights {

    private Nights() {}

    public static long calculateNights(Date checkIn, Date checkOut) {
        long nights = 1;
        if (checkIn != null && checkOut != null) {
            long diffMs = checkOut.getTime() - checkIn.getTime();
            if (diffMs > 0) {
                nights = diffMs / (24L * 60L * 60L * 1000L);
                if (nights == 0) nights = 1;
            }
        }
        return nights;
    }
}
