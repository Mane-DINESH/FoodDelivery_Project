package web;

import java.io.File;
import java.io.IOException;

import dao.FoodDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import model.Food;

@WebServlet("/updateFood")
@MultipartConfig
public class UpdateFoodServlet extends HttpServlet{

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException{

        int foodId = Integer.parseInt(request.getParameter("foodId"));
        int categoryId = Integer.parseInt(request.getParameter("categoryId"));

        String foodName = request.getParameter("foodName");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String availability = request.getParameter("availability");

        Part part = request.getPart("image");

        String fileName = part.getSubmittedFileName();

        FoodDAO dao = new FoodDAO();

        Food oldFood = dao.getFoodById(foodId);

        if(fileName == null || fileName.equals("")){

            fileName = oldFood.getImage();

        }else{

            String uploadPath = getServletContext().getRealPath("") + "images";

            File folder = new File(uploadPath);

            if(!folder.exists()){

                folder.mkdir();

            }

            part.write(uploadPath + File.separator + fileName);

        }

        Food food = new Food();

        food.setFoodId(foodId);
        food.setCategoryId(categoryId);
        food.setFoodName(foodName);
        food.setDescription(description);
        food.setPrice(price);
        food.setImage(fileName);
        food.setAvailability(availability);

        if(dao.updateFood(food)){

            response.sendRedirect("Admin/manageFood.jsp?update=1");

        }else{

            response.sendRedirect("Admin/editFood.jsp?id=" + foodId + "&error=1");

        }

    }

}