package models;

public class Reservation {

    private int id;
    private String name;
    private String roomType;
    private String acType;
    private java.sql.Date checkIn;
    private java.sql.Date checkOut;
    private double nightPrice;
    private String status;

    public Reservation() {
    }

    public Reservation(int id, String name, String roomType, String acType, java.sql.Date checkIn, java.sql.Date checkOut, double nightPrice, String status) {
        this.id = id;
        this.name = name;
        this.roomType = roomType;
        this.acType = acType;
        this.checkIn = checkIn;
        this.checkOut = checkOut;
        this.nightPrice = nightPrice;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getRoomType() {
        return roomType;
    }

    public void setRoomType(String roomType) {
        this.roomType = roomType;
    }

    public String getAcType() {
        return acType;
    }

    public void setAcType(String acType) {
        this.acType = acType;
    }

    public java.sql.Date getCheckIn() {
        return checkIn;
    }

    public void setCheckIn(java.sql.Date checkIn) {
        this.checkIn = checkIn;
    }

    public java.sql.Date getCheckOut() {
        return checkOut;
    }

    public void setCheckOut(java.sql.Date checkOut) {
        this.checkOut = checkOut;
    }

    public double getNightPrice() {
        return nightPrice;
    }

    public void setNightPrice(double nightPrice) {
        this.nightPrice = nightPrice;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
