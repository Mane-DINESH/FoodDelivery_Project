package web;

import java.io.IOException;

import dao.WishlistDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addWishlist")
public class AddWishlistServlet extends HttpServlet{

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,IOException{

        HttpSession session=request.getSession(false);

        if(session==null){

            response.sendRedirect("login.jsp");
            return;

        }

        Integer userId=(Integer)session.getAttribute("userId");

        if(userId==null){

            response.sendRedirect("login.jsp");
            return;

        }

        int foodId=Integer.parseInt(request.getParameter("foodId"));

        WishlistDAO dao=new WishlistDAO();

        dao.addWishlist(userId,foodId);

        response.sendRedirect("Food.jsp");

    }

}