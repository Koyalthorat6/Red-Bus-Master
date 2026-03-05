package servlet;

import dao.BookingDAO;
import model.Booking;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/BookBusServlet")
public class BookBusServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int busId = Integer.parseInt(request.getParameter("busId"));

        request.setAttribute("busId", busId);

        request.getRequestDispatcher("user/confirmBooking.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        int busId = Integer.parseInt(request.getParameter("busId"));
        String journeyDate = request.getParameter("journeyDate");
        String seats = request.getParameter("seats");
        double amount = Double.parseDouble(request.getParameter("amount"));

        Booking booking = new Booking(
                user.getId(),
                busId,
                journeyDate,
                seats,
                amount,
                "CONFIRMED"
        );

        if (BookingDAO.saveBooking(booking)) {
            response.sendRedirect("user/bookingSuccess.jsp");
        } else {
            response.getWriter().println("Booking Failed!");
        }
    }
}