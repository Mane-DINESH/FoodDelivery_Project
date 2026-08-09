package web;

import java.io.IOException;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AssignDeliveryBoyServlet")
public class AssignDeliveryBoyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        int deliveryBoyId = Integer.parseInt(request.getParameter("deliveryBoyId"));
        String status = request.getParameter("status");

        OrderDAO dao = new OrderDAO();

        boolean result = dao.assignDeliveryBoy(orderId, deliveryBoyId, status);

        if(result){
            response.sendRedirect("Admin/manageOrders.jsp?success=1");
        }else{
            response.sendRedirect("Admin/manageOrders.jsp?error=1");
        }
    }
}