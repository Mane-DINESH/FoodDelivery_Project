package web;

import java.io.IOException;

import dao.CartDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/removeCart")
public class RemoveCartServlet extends HttpServlet{

    protected void doGet(HttpServletRequest request,HttpServletResponse response)
            throws java.io.IOException{

        int cartId=Integer.parseInt(request.getParameter("id"));

        CartDAO dao=new CartDAO();

        dao.removeCart(cartId);

        response.sendRedirect("cart.jsp");

    }

}