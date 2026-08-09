package web;

import java.io.IOException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/updateUser")
public class UpdateUserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
    

    	int id = Integer.parseInt(request.getParameter("userId"));
    	System.out.println("User Id ===" +id);

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");

        User user = new User();

        user.setId(id);
        user.setName(name);
        user.setEmail(email);
        user.setMobile(mobile);
        user.setAddress(address);

        UserDAO dao = new UserDAO();

        boolean status = dao.updateUser(user);

        if(status){

            HttpSession session = request.getSession();

            User updatedUser = dao.getUserById(id);

            session.setAttribute("user", updatedUser);
            session.setAttribute("userName", updatedUser.getName());
            session.setAttribute("userEmail", updatedUser.getEmail());
            session.setAttribute("userId", updatedUser.getId());

            response.sendRedirect("checkout.jsp?success=1");

        }else{

            response.sendRedirect("checkout.jsp?error=1");

        }

    }

}