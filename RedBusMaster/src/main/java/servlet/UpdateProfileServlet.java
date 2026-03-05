package servlet;

import dao.UserDAO;
import model.User;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        user.setName(name);
        user.setPhone(phone);
        user.setPassword(password);

        if (UserDAO.updateUser(user)) {
            session.setAttribute("user", user);
            response.sendRedirect("user/profile.jsp?success=1");
        } else {
            response.getWriter().println("Update Failed!");
        }
    }
}