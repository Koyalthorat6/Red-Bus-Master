package dao;

import model.Bus;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BusDAO {

    public static List<Bus> searchBuses(String source, String destination) {

        List<Bus> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM buses WHERE source=? AND destination=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, source);
            ps.setString(2, destination);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Bus bus = new Bus(
                        rs.getInt("id"),
                        rs.getString("bus_name"),
                        rs.getString("bus_number"),
                        rs.getString("source"),
                        rs.getString("destination"),
                        rs.getString("departure_time"),
                        rs.getString("arrival_time"),
                        rs.getDouble("price")
                );

                list.add(bus);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}