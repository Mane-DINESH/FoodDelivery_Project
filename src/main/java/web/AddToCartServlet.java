package web;

import java.io.IOException;

import dao.CartDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/addCart")
public class AddToCartServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

		HttpSession session = request.getSession();
		User user = (User) session.getAttribute("user");
        
      

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int foodId = Integer.parseInt(request.getParameter("foodId"));

        CartDAO dao = new CartDAO();

        dao.addToCart(user.getId(), foodId);

        response.sendRedirect("cart.jsp");
    }
}