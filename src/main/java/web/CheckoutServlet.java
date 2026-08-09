package web;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public CheckoutServlet() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Check Login
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get Customer Details
        String customerName = request.getParameter("customerName");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");

        // Validation
        if (customerName == null || customerName.trim().isEmpty()
                || mobile == null || mobile.trim().isEmpty()
                || address == null || address.trim().isEmpty()) {

            request.setAttribute("error", "Please fill all required fields.");
            request.getRequestDispatcher("checkout.jsp")
                   .forward(request, response);
            return;
        }

        // Store Address Details in Session
        session.setAttribute("customerName", customerName);
        session.setAttribute("mobile", mobile);
        session.setAttribute("address", address);

        // Redirect to Payment Page
        response.sendRedirect("payment.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("checkout.jsp");
    }
}