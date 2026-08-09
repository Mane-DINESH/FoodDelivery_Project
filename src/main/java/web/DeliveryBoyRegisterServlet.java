package web;

import java.io.IOException;

import dao.DeliveryBoyDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.DeliveryBoy;

@WebServlet("/DeliveryBoyRegisterServlet")
public class DeliveryBoyRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        DeliveryBoy boy = new DeliveryBoy();

        boy.setFullName(request.getParameter("name"));
        boy.setEmail(request.getParameter("email"));
        boy.setMobile(request.getParameter("mobile"));
        boy.setAddress(request.getParameter("address"));
        boy.setVehicleType(request.getParameter("vehicleType"));
        boy.setVehicleNumber(request.getParameter("vehicleNumber"));
        boy.setLicenseNumber(request.getParameter("licenseNumber"));
        boy.setPassword(request.getParameter("password"));
        

        DeliveryBoyDAO dao = new DeliveryBoyDAO();

        if(dao.registerDeliveryBoy(boy)) {

            response.sendRedirect("Admin/deliveryBoyRegister.jsp?success=1");

        } else {

            response.sendRedirect("deliveryBoyRegister.jsp?error=1");

        }

    }

}