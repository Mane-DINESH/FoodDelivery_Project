package web;

import java.io.IOException;
import dao.CategoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Category;

@WebServlet("/UpdateCategoryServlet")
public class UpdateCategoryServlet extends HttpServlet{

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,IOException{

    	 // Read hidden field
        String idStr = request.getParameter("categoryId");

        System.out.println("Category ID = " + idStr);
        int id = Integer.parseInt(idStr);
        String name=request.getParameter("categoryName");

        Category c=new Category();

        c.setCategoryId(id);
        c.setCategoryName(name);

        CategoryDAO dao=new CategoryDAO();

        dao.updateCategory(c);

        response.sendRedirect("Admin/manageCategory.jsp");

    }

}