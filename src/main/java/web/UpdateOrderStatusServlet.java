package web;

import java.io.IOException;
import java.util.Random;

import com.twilio.Twilio;
import com.twilio.rest.api.v2010.account.Message;
import com.twilio.type.PhoneNumber;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatusServlet extends HttpServlet {

    // Twilio Credentials
    public static final String ACCOUNT_SID = "ACCOUNT_SID ";
    public static final String AUTH_TOKEN = "AUTH_TOKEN";
    public static final String TWILIO_NUMBER = "TWILIO_NUMBER";

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");
        int deliveryBoyId = Integer.parseInt(request.getParameter("deliveryBoyId"));
      

        OrderDAO dao = new OrderDAO();

        // Generate OTP only when status is Out for Delivery
        if ("Out for Delivery".equalsIgnoreCase(status)) {

            Random random = new Random();
            String otp = String.valueOf(100000 + random.nextInt(900000));

            // Save OTP in database
            dao.saveDeliveryOTP(orderId, otp);

            // Get customer's mobile number
            String mobile = dao.getCustomerMobile(orderId);

            String foodName = dao.getFoodName(orderId);
            double price = dao.getPrice(orderId);
            // Send SMS
            Twilio.init(ACCOUNT_SID, AUTH_TOKEN);


            
            Message.creator(
            	    new PhoneNumber("+91 "+ mobile),   // Customer number
            	    new PhoneNumber(TWILIO_NUMBER), 
            	    // Your Twilio number
            	    "Food Name : " + foodName + "\n" +
            	    "Price     : ₹" + price + "\n" +
            	    "Your OTP is: " + otp + 
            	    "\nShare this OTP with the delivery boy after receiving your order."
            	    
            	).create();
            
            System.out.println("Customer Mobile from DB = " + mobile);
            System.out.println("To Number = " + "+91" + mobile);
            System.out.println("From Number = " + TWILIO_NUMBER);
        
        }

        boolean result = dao.updateOrderStatus(orderId, status, deliveryBoyId);

        if (result) {
            response.sendRedirect("Admin/manageOrders.jsp?success=1");
        } else {
            response.sendRedirect("Admin/manageOrders.jsp?error=1");
        }
    }
}