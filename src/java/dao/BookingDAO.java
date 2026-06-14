package dao;

import model.Booking;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    public boolean bookTicket(Booking booking) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO booking(user_id,bus_id,seat_count,travel_date,booked_seats) VALUES(?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, booking.getUserId());
            ps.setInt(2, booking.getBusId());
            ps.setInt(3, booking.getSeatCount());
            ps.setString(4, booking.getTravelDate());
            ps.setString(5, booking.getBookedSeats());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public ResultSet getBookingsByUser(int userId) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT booking.id, bus.bus_name, bus.source, bus.destination, "
                    + "booking.seat_count, booking.travel_date, booking.booked_seats, booking.booking_date "
                    + "FROM booking JOIN bus ON booking.bus_id=bus.id "
                    + "WHERE booking.user_id=? ORDER BY booking.booking_date DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            return ps.executeQuery();
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean cancelBooking(int bookingId) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM booking WHERE id=?");
            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // Returns already-booked seat numbers for a bus on a given travel date
    public List<Integer> getBookedSeats(int busId, String travelDate) {
        List<Integer> seats = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "SELECT booked_seats FROM booking WHERE bus_id=? AND travel_date=?");
            ps.setInt(1, busId);
            ps.setString(2, travelDate);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String s = rs.getString("booked_seats");
                if (s != null && !s.trim().isEmpty()) {
                    for (String n : s.split(",")) {
                        try { seats.add(Integer.parseInt(n.trim())); }
                        catch (NumberFormatException ignored) {}
                    }
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return seats;
    }

    public int getTotalBookings() {
        try {
            ResultSet rs = DBConnection.getConnection()
                    .createStatement().executeQuery("SELECT COUNT(*) FROM booking");
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    public ResultSet getRecentBookings() {
        try {
            String sql = "SELECT booking.id, users.name AS user_name, bus.bus_name, "
                    + "bus.source, bus.destination, booking.seat_count, "
                    + "booking.travel_date, booking.booking_date "
                    + "FROM booking "
                    + "JOIN bus ON booking.bus_id=bus.id "
                    + "JOIN users ON booking.user_id=users.id "
                    + "ORDER BY booking.booking_date DESC LIMIT 15";
            return DBConnection.getConnection().createStatement().executeQuery(sql);
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}