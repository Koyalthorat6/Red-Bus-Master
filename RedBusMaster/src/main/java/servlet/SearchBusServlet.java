package servlet;

import dao.BusDAO;
import model.Bus;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/SearchBusServlet")
public class SearchBusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String source = request.getParameter("source");
        String destination = request.getParameter("destination");

        List<Bus> buses = BusDAO.searchBuses(source, destination);

        request.setAttribute("busList", buses);

        request.getRequestDispatcher("user/busResults.jsp")
               .forward(request, response);
    }
}