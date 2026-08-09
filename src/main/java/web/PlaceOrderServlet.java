package web;

import java.io.IOException;
import java.util.List;

import dao.CartDAO;
import dao.OrderDAO;
import model.Cart;
import model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public PlaceOrderServlet() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String customerName = request.getParameter("customerName");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");
        String paymentType = request.getParameter("paymentType");

        CartDAO cartDao = new CartDAO();
        OrderDAO orderDao = new OrderDAO();

        try {

            // Get user's cart
            List<Cart> cartList = cartDao.getCartItems(userId);

            if (cartList == null || cartList.isEmpty()) {

                response.sendRedirect("cart.jsp");
                return;
            }

            double total = 0;

            for (Cart c : cartList) {

                total += c.getPrice() * c.getQuantity();
            }

            // Create Order Object
            Order order = new Order();

            order.setUserId(userId);
            order.setCustomerName(customerName);
            order.setMobile(mobile);
            order.setAddress(address);
            order.setPaymentType(paymentType);
            order.setTotalAmount(total);
            order.setOrderStatus("Placed");

            // Save order and get generated Order ID
            int orderId = orderDao.saveOrder(order);

            if (orderId > 0) {

                // Save Order Items
                for (Cart c : cartList) {

                    orderDao.saveOrderItem(
                            orderId,
                            c.getFoodId(),
                            c.getQuantity(),
                            c.getPrice(),
                            c.getPrice() * c.getQuantity());
                }

                // Clear Cart
                cartDao.clearCart(userId);

                response.sendRedirect("orderSuccess.jsp");

            } else {

                response.sendRedirect("payment.jsp?msg=failed");
            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("payment.jsp?msg=error");
        }

    }

}