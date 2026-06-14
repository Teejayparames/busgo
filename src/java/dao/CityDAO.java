package dao;

import util.DBConnection;
import java.sql.*;
import java.util.*;

public class CityDAO {

    public List<String> getAllCities() {
        List<String> list = new ArrayList<>();
        try {
            ResultSet rs = DBConnection.getConnection()
                    .createStatement()
                    .executeQuery("SELECT name FROM city ORDER BY name");
            while (rs.next()) list.add(rs.getString("name"));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public ResultSet getAllCitiesWithId() {
        try {
            return DBConnection.getConnection()
                    .createStatement()
                    .executeQuery("SELECT id, name FROM city ORDER BY name");
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean addCity(String name) {
        try {
            PreparedStatement ps = DBConnection.getConnection()
                    .prepareStatement("INSERT INTO city(name) VALUES(?)");
            ps.setString(1, name.trim());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteCity(int id) {
        try {
            PreparedStatement ps = DBConnection.getConnection()
                    .prepareStatement("DELETE FROM city WHERE id=?");
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public int getCityCount() {
        try {
            ResultSet rs = DBConnection.getConnection()
                    .createStatement().executeQuery("SELECT COUNT(*) FROM city");
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }
    // In UserDAO.java — add this method
    public int countAll() {
        try {
            ResultSet rs = DBConnection.getConnection()
                    .createStatement().executeQuery("SELECT COUNT(*) FROM users");
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}