
package web;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.razorpay.Utils;

import dao.OrderDAO;
import model.Order;

@WebServlet("/VerifyPaymentServlet")
public class VerifyPaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        try {

            // =====================================================
            // 1. GET RAZORPAY PAYMENT RESPONSE
            // =====================================================

            String paymentId =
                    request.getParameter("razorpay_payment_id");

            String razorpayOrderId =
                    request.getParameter("razorpay_order_id");

            String razorpaySignature =
                    request.getParameter("razorpay_signature");


            System.out.println("Payment ID: "
                    + paymentId);

            System.out.println("Razorpay Order ID: "
                    + razorpayOrderId);

            System.out.println("Signature: "
                    + razorpaySignature);


            // =====================================================
            // 2. CHECK PAYMENT RESPONSE
            // =====================================================

            if (paymentId == null ||
                razorpayOrderId == null ||
                razorpaySignature == null) {

                response.sendRedirect(
                        "payment-failed.jsp"
                );

                return;
            }


            // =====================================================
            // 3. VERIFY RAZORPAY PAYMENT
            // =====================================================

            String payload =
                    razorpayOrderId
                    + "|"
                    + paymentId;

            boolean isValid =
                    Utils.verifySignature(
                            payload,
                            razorpaySignature,
                            util.RazorpayConfig.KEY_SECRET
                    );


            // =====================================================
            // 4. PAYMENT VERIFICATION FAILED
            // =====================================================

            if (!isValid) {

                System.out.println(
                        "Razorpay payment verification failed"
                );

                response.sendRedirect(
                        "payment-failed.jsp"
                );

                return;
            }


            // =====================================================
            // 5. PAYMENT SUCCESS
            // =====================================================

            System.out.println(
                    "Razorpay payment verified successfully"
            );


            // =====================================================
            // 6. GET ORDER DATA FROM SESSION
            // =====================================================

            Integer userId =
                    (Integer) session.getAttribute(
                            "userId"
                    );

            String customerName =
                    (String) session.getAttribute(
                            "customer_name"
                    );

            String mobile =
                    (String) session.getAttribute(
                            "mobile"
                    );

            String address =
                    (String) session.getAttribute(
                            "address"
                    );

            Object totalObject =
                    session.getAttribute(
                            "totalAmount"
                    );


            // =====================================================
            // 7. GET CART
            // =====================================================

            Object cartObject =
                    session.getAttribute(
                            "cart"
                    );


            // =====================================================
            // 8. VALIDATE SESSION DATA
            // =====================================================

            if (userId == null ||
                customerName == null ||
                mobile == null ||
                address == null ||
                totalObject == null ||
                cartObject == null) {

                System.out.println(
                        "Required order information is missing"
                );

                response.sendRedirect(
                        "payment-failed.jsp"
                );

                return;
            }


            double totalAmount =
                    Double.parseDouble(
                            totalObject.toString()
                    );


            // =====================================================
            // 9. CREATE ORDER OBJECT
            // =====================================================

            Order order =
                    new Order();


            order.setUserId(
                    userId
            );


            order.setCustomerName(
                    customerName
            );


            order.setMobile(
                    mobile
            );


            order.setAddress(
                    address
            );


            /*
             * Payment was completed using Razorpay
             */
            order.setPaymentType(
                    "PAID"
            );


            order.setTotalAmount(
                    totalAmount
            );


            /*
             * Initial order status
             */
            order.setOrderStatus(
                    "Placed"
            );


            // =====================================================
            // 10. SAVE INTO orders TABLE
            // =====================================================

            OrderDAO orderDAO =
                    new OrderDAO();


            int orderId =
                    orderDAO.saveOrder(
                            order
                    );


            System.out.println(
                    "Generated Database Order ID: "
                    + orderId
            );


            // =====================================================
            // 11. CHECK ORDER INSERT
            // =====================================================

            if (orderId <= 0) {

                System.out.println(
                        "Failed to save order"
                );

                response.sendRedirect(
                        "payment-failed.jsp"
                );

                return;
            }


            // =====================================================
            // 12. SAVE ORDER ITEMS
            // =====================================================

            boolean itemsSaved =
                    orderDAO.saveOrderItems(
                            orderId,
                            cartObject
                    );


            // =====================================================
            // 13. CHECK ORDER ITEMS
            // =====================================================

            if (!itemsSaved) {

                System.out.println(
                        "Order saved but order items failed"
                );

                response.sendRedirect(
                        "payment-failed.jsp"
                );

                return;
            }


            // =====================================================
            // 14. PAYMENT + ORDER SUCCESS
            // =====================================================

            System.out.println(
                    "Order and order items saved successfully"
            );


            // =====================================================
            // 15. CLEAR CART
            // =====================================================

            session.removeAttribute(
                    "cart"
            );

            session.removeAttribute(
                    "totalAmount"
            );

            session.removeAttribute(
                    "razorpayOrderId"
            );


            // =====================================================
            // 16. STORE LAST ORDER ID
            // =====================================================

            session.setAttribute(
                    "lastOrderId",
                    orderId
            );


            // =====================================================
            // 17. REDIRECT TO MY ORDERS
            // =====================================================

            response.sendRedirect(
                    "myOrders.jsp?orderId="
                    + orderId
            );


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "payment-failed.jsp"
            );
        }
    }
}
