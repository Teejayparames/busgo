package model;

public class Booking {
    private int id;
    private int userId;
    private int busId;
    private int seatCount;
    private String travelDate;   // "YYYY-MM-DD"
    private String bookedSeats;  // "1,3,7,12"

    public Booking() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public int getBusId() { return busId; }
    public void setBusId(int busId) { this.busId = busId; }
    public int getSeatCount() { return seatCount; }
    public void setSeatCount(int seatCount) { this.seatCount = seatCount; }
    public String getTravelDate() { return travelDate; }
    public void setTravelDate(String travelDate) { this.travelDate = travelDate; }
    public String getBookedSeats() { return bookedSeats; }
    public void setBookedSeats(String bookedSeats) { this.bookedSeats = bookedSeats; }
}