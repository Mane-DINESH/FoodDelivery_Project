package web;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.WishlistDAO;

@WebServlet("/DeleteWishlistServlet")
public class DeleteWishlistServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");
        int wishlistId = Integer.parseInt(request.getParameter("id"));

        WishlistDAO dao = new WishlistDAO();

        dao.deleteWishlist(wishlistId, userId);

        response.sendRedirect("wishlist.jsp");
    }
}