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

@WebServlet("/addFood")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)

public class AddFoodServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

        	int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            String foodName = request.getParameter("foodName");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            String availability = request.getParameter("availability");
            
            // Get Uploaded Image
            Part imagePart = request.getPart("image");

            String fileName = imagePart.getSubmittedFileName();

            // Images Folder
            String uploadPath = getServletContext().getRealPath("/images");
            
            System.out.println("Upload Path : " + uploadPath);

            File uploadDir = new File(uploadPath);

            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            // Save Image
            imagePart.write(uploadPath + File.separator + fileName);

            System.out.println("Image Saved Successfully : "
                    + uploadPath + File.separator + fileName);
            
            System.out.println("foodName = " + request.getParameter("foodName"));
            System.out.println("categoryId = " + request.getParameter("categoryId"));
            System.out.println("price = " + request.getParameter("price"));
            System.out.println("availability = " + request.getParameter("availability"));

            // Set Food Data
            Food food = new Food();

            food.setCategoryId(categoryId);
            food.setFoodName(foodName);
            food.setDescription(description);
            food.setPrice(price);
            food.setImage(fileName);
            food.setAvailability(availability);

            FoodDAO dao = new FoodDAO();

            boolean status = dao.addFood(food);

            if (status) {

                response.sendRedirect("Admin/addFood.jsp?success=1");

            } else {

                response.sendRedirect("Admin/addFood.jsp?error=1");

            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect("Admin/addFood.jsp?error=1");

        }

    }

}