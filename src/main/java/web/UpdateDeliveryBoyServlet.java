package web;

import java.io.IOException;

import dao.DeliveryBoyDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.DeliveryBoy;

@WebServlet("/UpdateDeliveryBoyServlet")
public class UpdateDeliveryBoyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        DeliveryBoy d = new DeliveryBoy();

        d.setDeliveryBoyId(Integer.parseInt(request.getParameter("deliveryBoyId")));
        d.setFullName(request.getParameter("fullName"));
        d.setEmail(request.getParameter("email"));
        d.setMobile(request.getParameter("mobile"));
        d.setAddress(request.getParameter("address"));
        d.setVehicleType(request.getParameter("vehicleType"));
        d.setVehicleNumber(request.getParameter("vehicleNumber"));
        d.setLicenseNumber(request.getParameter("licenseNumber"));
        d.setStatus(request.getParameter("status"));

        DeliveryBoyDAO dao = new DeliveryBoyDAO();

        if(dao.updateDeliveryBoy(d)){
            response.sendRedirect("Admin/manageDeliveryBoy.jsp?success=1");
        }else{
            response.sendRedirect("Admin/manageDeliveryBoy.jsp?error=1");
        }

    }

}