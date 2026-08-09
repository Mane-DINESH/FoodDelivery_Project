package web;

import java.io.IOException;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/VerifyDeliveryOTPServlet")
public class VerifyDeliveryOTPServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        int deliveryBoyId = Integer.parseInt(request.getParameter("deliveryBoyId"));
        String enteredOtp = request.getParameter("otp");

        OrderDAO dao = new OrderDAO();

        String dbOtp = dao.getDeliveryOTP(orderId);

        if (dbOtp != null && dbOtp.equals(enteredOtp)) {

            boolean result = dao.updateOrderStatus(orderId, "Delivered", deliveryBoyId);

            if (result) {
                dao.clearOTP(orderId);
                response.sendRedirect("deliveryDashboard.jsp?success=1");
            } else {
                response.sendRedirect("deliveryDashboard.jsp?error=1");
            }

        } else {

            response.sendRedirect("deliveryDashboard.jsp?invalidotp=1");
        }
    }
}