package web;

import java.io.IOException;

import dao.DeliveryBoyDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteDeliveryBoyServlet")
public class DeleteDeliveryBoyServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        DeliveryBoyDAO dao = new DeliveryBoyDAO();

        if(dao.deleteDeliveryBoy(id)){
            response.sendRedirect("Admin/manageDeliveryBoy.jsp?success=1");
        }else{
            response.sendRedirect("Admin/manageDeliveryBoy.jsp?error=1");
        }

    }

}