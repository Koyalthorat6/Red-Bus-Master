package model;

public class Booking {

    private int id;
    private int userId;
    private int busId;
    private String journeyDate;
    private String seatNumbers;
    private double totalAmount;
    private String bookingStatus;

    public Booking() {}

    public Booking(int userId, int busId, String journeyDate,
                   String seatNumbers, double totalAmount, String bookingStatus) {
        this.userId = userId;
        this.busId = busId;
        this.journeyDate = journeyDate;
        this.seatNumbers = seatNumbers;
        this.totalAmount = totalAmount;
        this.bookingStatus = bookingStatus;
    }

    public int getUserId() { return userId; }
    public int getBusId() { return busId; }
    public String getJourneyDate() { return journeyDate; }
    public String getSeatNumbers() { return seatNumbers; }
    public double getTotalAmount() { return totalAmount; }
    public String getBookingStatus() { return bookingStatus; }
    public void setId(int id) {
        this.id = id;
    }

    public int getId() {
        return id;
    }
}