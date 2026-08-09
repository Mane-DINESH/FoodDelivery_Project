package web;

import java.io.IOException;

import dao.FoodDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteFood")
public class DeleteFoodServlet extends HttpServlet{

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException{

        int id = Integer.parseInt(request.getParameter("id"));
     

        FoodDAO dao = new FoodDAO();

        if(dao.deleteFood(id)){

            response.sendRedirect("Admin/manageFood.jsp?delete=1");

        }else{

            response.sendRedirect("Admin/manageFood.jsp?error=1");

        }

    }

}