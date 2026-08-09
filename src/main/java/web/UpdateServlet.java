package web;

import java.io.IOException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

@WebServlet("/update")
public class UpdateServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        User user = new User();

        user.setId(Integer.parseInt(request.getParameter("user_id")));
        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));
        user.setMobile(request.getParameter("mobile"));
        user.setAddress(request.getParameter("address"));
        user.setPassword(request.getParameter("password"));

        UserDAO dao = new UserDAO();

        boolean status = dao.updateUser(user);

        if(status) {

            response.sendRedirect("Update Profile.jsp");

        } else {

            response.getWriter().println("<h2>Profile Update Failed!</h2>");

        }

    }
}