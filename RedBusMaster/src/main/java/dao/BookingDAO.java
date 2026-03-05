package dao;

import model.Booking;
import util.DBConnection;
import java.util.*;
import java.sql.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    public static boolean saveBooking(Booking booking) {

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO bookings(user_id, bus_id, journey_date, seat_numbers, total_amount, booking_status) VALUES(?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, booking.getUserId());
            ps.setInt(2, booking.getBusId());
            ps.setString(3, booking.getJourneyDate());
            ps.setString(4, booking.getSeatNumbers());
            ps.setDouble(5, booking.getTotalAmount());
            ps.setString(6, booking.getBookingStatus());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    public static List<Booking> getUserBookings(int userId) {

        List<Booking> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM bookings WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Booking booking = new Booking(
                        rs.getInt("user_id"),
                        rs.getInt("bus_id"),
                        rs.getString("journey_date"),
                        rs.getString("seat_numbers"),
                        rs.getDouble("total_amount"),
                        rs.getString("booking_status")
                );
                booking.setId(rs.getInt("id"));
                list.add(booking);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}