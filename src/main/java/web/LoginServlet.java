package web;

import java.io.IOException;

import dao.DeliveryBoyDAO;
import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.DeliveryBoy;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

    	String email = request.getParameter("email");
    	String password = request.getParameter("password");

    	// ======================
    	// Admin Login
    	// ======================
    	if (email.equals("admin@gmail.com") &&
    	    password.equals("admin@123")) {

    	    HttpSession session = request.getSession();

    	    session.setAttribute("adminName", "Administrator");
    	    session.setAttribute("adminEmail", email);
    	    response.sendRedirect("Admin/Dashboard.jsp");
    	    return;
    	}

    	// ======================
    	// Delivery Boy Login
    	// ======================
    	DeliveryBoyDAO deliveryDao = new DeliveryBoyDAO();

    	DeliveryBoy deliveryBoy = deliveryDao.login(email, password);
    	
    	System.out.println(deliveryBoy);

    	if (deliveryBoy != null) {

    	    HttpSession session = request.getSession();

    	    session.setAttribute("deliveryBoy", deliveryBoy);
    	    session.setAttribute("deliveryBoyId", deliveryBoy.getDeliveryBoyId());
    	    session.setAttribute("deliveryBoyName", deliveryBoy.getFullName());

    	    response.sendRedirect("deliveryDashboard.jsp");
    	    return;
    	}

    	// ======================
    	// Customer Login
    	// ======================
    	UserDAO userDao = new UserDAO();

    	User user = userDao.login(email, password);

    	if (user != null) {

    	    HttpSession session = request.getSession();

    	    session.setAttribute("user", user);
    	    session.setAttribute("userId", user.getId());
    	    session.setAttribute("userName", user.getName());
    	    session.setAttribute("userEmail", user.getEmail());

    	    response.sendRedirect("home.jsp");

    	} else {

    	    response.sendRedirect("login.jsp?error=1");
    	}
    }
}