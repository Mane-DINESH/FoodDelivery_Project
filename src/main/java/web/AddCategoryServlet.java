package web;

import java.io.IOException;

import dao.CategoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import model.Category;

@WebServlet("/addCategory")
public class AddCategoryServlet extends HttpServlet{

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,IOException{

        String name = request.getParameter("categoryName");

        String description = request.getParameter("categoryDescription");

        Category category = new Category();

        category.setCategoryName(name);

        category.setCategoryDescription(description);

        CategoryDAO dao = new CategoryDAO();

        if(dao.saveCategory(category)){

            response.sendRedirect("Admin/addCategory.jsp?success=1");

        }else{

            response.sendRedirect("addCategory.jsp?error=1");

        }

    }

}