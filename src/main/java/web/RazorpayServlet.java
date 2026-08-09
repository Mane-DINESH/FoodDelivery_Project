/*
 * package web; import java.io.IOException; import org.json.JSONObject; import
 * com.razorpay.Order; import com.razorpay.RazorpayClient; import
 * jakarta.servlet.ServletException; import
 * jakarta.servlet.annotation.WebServlet; import jakarta.servlet.http.*;
 * 
 * import util.RazorpayConfig;
 * 
 * @WebServlet("/RazorpayServlet") public class RazorpayServlet extends
 * HttpServlet {
 * 
 * protected void doPost(HttpServletRequest request, HttpServletResponse
 * response) throws ServletException, IOException {
 * 
 * try {
 * 
 * int amount = Integer.parseInt(request.getParameter("amount"));
 * 
 * RazorpayClient client = new RazorpayClient( RazorpayConfig.KEY_ID,
 * RazorpayConfig.KEY_SECRET);
 * 
 * JSONObject obj = new JSONObject(); obj.put("amount", (int) (amount * 100));
 * // ₹140.00 -> 14000 paise
 * 
 * obj.put("currency", "INR");
 * 
 * obj.put("receipt", "Order001");
 * 
 * Order order = client.orders.create(obj);
 * 
 * request.setAttribute("orderId", order.get("id"));
 * 
 * request.setAttribute("amount", amount);
 * 
 * request.getRequestDispatcher("payment.jsp") .forward(request, response);
 * 
 * } catch(Exception e){ e.printStackTrace(); } }
 * 
 * @Override protected void doGet(HttpServletRequest request,
 * HttpServletResponse response) throws ServletException, IOException {
 * 
 * response.getWriter().println("Razorpay Servlet Working"); } }
 */


package web;

import java.io.IOException;
import java.util.List;

import org.json.JSONObject;

import com.razorpay.Order;
import com.razorpay.RazorpayClient;

import dao.CartDAO;
import model.Cart;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import util.RazorpayConfig;

@WebServlet("/RazorpayServlet")
public class RazorpayServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // ==========================================
            // 1. GET SESSION
            // ==========================================

            HttpSession session = request.getSession();


            // ==========================================
            // 2. GET LOGGED-IN USER
            // ==========================================

            User user =
                    (User) session.getAttribute("user");


            if (user == null) {

                System.out.println(
                        "ERROR: User not found in session"
                );

                response.sendRedirect(
                        "login.jsp"
                );

                return;
            }


            // ==========================================
            // 3. GET USER INFORMATION
            // ==========================================

            int userId =
                    user.getId();

            String customerName =
                    user.getName();

            String mobile =
                    user.getMobile();

            String address =
                    user.getAddress();


            // ==========================================
            // 4. GET CART FROM DATABASE
            // ==========================================

            CartDAO cartDAO =
                    new CartDAO();

            List<Cart> cartList =
                    cartDAO.getCartItems(userId);


            if (cartList == null ||
                cartList.isEmpty()) {

                System.out.println(
                        "ERROR: Cart is empty"
                );

                response.sendRedirect(
                        "cart.jsp"
                );

                return;
            }


            // ==========================================
            // 5. CALCULATE TOTAL
            // ==========================================

            double totalAmount = 0;

            for (Cart cart : cartList) {

                double subtotal =
                        cart.getPrice()
                        * cart.getQuantity();

                totalAmount += subtotal;
            }


            if (totalAmount <= 0) {

                System.out.println(
                        "ERROR: Invalid total amount = "
                        + totalAmount
                );

                response.sendRedirect(
                        "cart.jsp"
                );

                return;
            }


            // ==========================================
            // 6. STORE ALL ORDER DATA IN SESSION
            // ==========================================

            session.setAttribute(
                    "userId",
                    userId
            );

            session.setAttribute(
                    "customer_name",
                    customerName
            );

            session.setAttribute(
                    "mobile",
                    mobile
            );

            session.setAttribute(
                    "address",
                    address
            );

            session.setAttribute(
                    "totalAmount",
                    totalAmount
            );

            session.setAttribute(
                    "cart",
                    cartList
            );


            // ==========================================
            // 7. PRINT DATA FOR DEBUGGING
            // ==========================================

            System.out.println(
                    "===================================="
            );

            System.out.println(
                    "ORDER DATA STORED IN SESSION"
            );

            System.out.println(
                    "userId       = " + userId
            );

            System.out.println(
                    "customerName = " + customerName
            );

            System.out.println(
                    "mobile       = " + mobile
            );

            System.out.println(
                    "address      = " + address
            );

            System.out.println(
                    "totalAmount  = " + totalAmount
            );

            System.out.println(
                    "cart size    = " + cartList.size()
            );

            System.out.println(
                    "===================================="
            );


            // ==========================================
            // 8. CREATE RAZORPAY CLIENT
            // ==========================================

            RazorpayClient client =
                    new RazorpayClient(
                            RazorpayConfig.KEY_ID,
                            RazorpayConfig.KEY_SECRET
                    );


            // ==========================================
            // 9. CONVERT RUPEES TO PAISE
            // ==========================================

            int amountInPaise =
                    (int) Math.round(
                            totalAmount * 100
                    );


            // ==========================================
            // 10. CREATE RAZORPAY ORDER
            // ==========================================

            JSONObject obj =
                    new JSONObject();

            obj.put(
                    "amount",
                    amountInPaise
            );

            obj.put(
                    "currency",
                    "INR"
            );

            obj.put(
                    "receipt",
                    "FOOD_"
                    + System.currentTimeMillis()
            );


            Order razorpayOrder =
                    client.orders.create(obj);


            // ==========================================
            // 11. GET RAZORPAY ORDER ID
            // ==========================================

            String razorpayOrderId =
                    razorpayOrder.get("id");


            // ==========================================
            // 12. SAVE RAZORPAY ORDER ID
            // ==========================================

            session.setAttribute(
                    "razorpayOrderId",
                    razorpayOrderId
            );


            // ==========================================
            // 13. SEND DATA TO payment.jsp
            // ==========================================

            request.setAttribute(
                    "orderId",
                    razorpayOrderId
            );

            request.setAttribute(
                    "amount",
                    (int) totalAmount
            );


            // ==========================================
            // 14. OPEN PAYMENT PAGE
            // ==========================================

            request.getRequestDispatcher(
                    "payment.jsp"
            ).forward(
                    request,
                    response
            );


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "payment-failed.jsp"
            );
        }
    }


    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.getWriter().println(
                "Razorpay Servlet Working"
        );
    }
}