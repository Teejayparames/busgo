package dao;

import model.Bus;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BusDAO {

    public boolean addBus(Bus bus) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql
                    = "INSERT INTO bus(bus_name,source,destination,departure_time,fare,seats) VALUES(?,?,?,?,?,?)";

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ps.setString(1, bus.getBusName());
            ps.setString(2, bus.getSourceCity());
            ps.setString(3, bus.getDestinationCity());
            ps.setString(4, bus.getDepartureTime());
            ps.setDouble(5, bus.getFare());
            ps.setInt(6, bus.getSeats());

            int row = ps.executeUpdate();

            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public List<Bus> getAllBuses() {

        List<Bus> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM bus";

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Bus bus = new Bus();

                bus.setId(rs.getInt("id"));
                bus.setBusName(rs.getString("bus_name"));
                bus.setSourceCity(rs.getString("source"));
                bus.setDestinationCity(rs.getString("destination"));
                bus.setDepartureTime(rs.getString("departure_time"));
                bus.setFare(rs.getDouble("fare"));
                bus.setSeats(rs.getInt("seats"));

                list.add(bus);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean deleteBus(int id) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM bus WHERE id=?";

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ps.setInt(1, id);

            int row = ps.executeUpdate();

            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public Bus getBusById(int id) {

        Bus bus = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql
                    = "SELECT * FROM bus WHERE id=?";

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                bus = new Bus();

                bus.setId(rs.getInt("id"));
                bus.setBusName(rs.getString("bus_name"));
                bus.setSourceCity(rs.getString("source"));
                bus.setDestinationCity(rs.getString("destination"));
                bus.setDepartureTime(rs.getString("departure_time"));
                bus.setFare(rs.getDouble("fare"));
                bus.setSeats(rs.getInt("seats"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return bus;
    }

    public boolean updateBus(Bus bus) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql
                    = "UPDATE bus SET bus_name=?,source=?,destination=?,departure_time=?,fare=?,seats=? WHERE id=?";

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ps.setString(1, bus.getBusName());
            ps.setString(2, bus.getSourceCity());
            ps.setString(3, bus.getDestinationCity());
            ps.setString(4, bus.getDepartureTime());
            ps.setDouble(5, bus.getFare());
            ps.setInt(6, bus.getSeats());
            ps.setInt(7, bus.getId());

            int row = ps.executeUpdate();

            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public List<Bus> searchBus(
            String source,
            String destination) {

        List<Bus> list
                = new ArrayList<>();

        try {

            Connection con
                    = DBConnection.getConnection();

            String sql
                    = "SELECT * FROM bus WHERE source=? AND destination=?";

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ps.setString(1, source);
            ps.setString(2, destination);

            ResultSet rs
                    = ps.executeQuery();

            while (rs.next()) {

                Bus bus = new Bus();

                bus.setId(rs.getInt("id"));
                bus.setBusName(rs.getString("bus_name"));
                bus.setSourceCity(rs.getString("source"));
                bus.setDestinationCity(rs.getString("destination"));
                bus.setDepartureTime(rs.getString("departure_time"));
                bus.setFare(rs.getDouble("fare"));
                bus.setSeats(rs.getInt("seats"));

                list.add(bus);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    // In BusDAO.java — add this method

    public int countAll() {
        try {
            ResultSet rs = DBConnection.getConnection()
                    .createStatement().executeQuery("SELECT COUNT(*) FROM bus");
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

}
