package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Food;
import util.DBConnection;

public class FoodDAO {

    public boolean addFood(Food food){

        boolean status=false;

        try{

            Connection con=DBConnection.getConnection();

            String sql="insert into food(category_id,food_name,description,price,image,availability) values(?,?,?,?,?,?)";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1, food.getCategoryId());
            ps.setString(2, food.getFoodName());
            ps.setString(3, food.getDescription());
            ps.setDouble(4, food.getPrice());
            ps.setString(5, food.getImage());
            ps.setString(6, food.getAvailability());

            int row=ps.executeUpdate();

            if(row>0){

                status=true;

            }

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return status;

    }
    
    
//    Display All food data 
    
    
    public List<Food> getAllFoods() {

        List<Food> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT f.food_id, f.food_name, f.description, f.price, "
                       + "f.image, f.availability, c.category_name "
                       + "FROM food f "
                       + "INNER JOIN category c ON f.category_id = c.category_id "
                       + "ORDER BY f.food_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Food food = new Food();

                food.setFoodId(rs.getInt("food_id"));
                food.setFoodName(rs.getString("food_name"));
                food.setDescription(rs.getString("description"));
                food.setPrice(rs.getDouble("price"));
                food.setImage(rs.getString("image"));
                food.setAvailability(rs.getString("availability"));
                food.setCategoryName(rs.getString("category_name")); // Category name

                list.add(food);

            }

            rs.close();
            ps.close();
            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }
    
//    get food id wise
    
    public Food getFoodById(int id){

        Food food = null;

        try{

            Connection con = DBConnection.getConnection();

            String sql="SELECT f.*,c.category_name FROM food f "
                    + "INNER JOIN category c "
                    + "ON f.category_id=c.category_id "
                    + "WHERE food_id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,id);

            ResultSet rs=ps.executeQuery();

            if(rs.next()){

                food=new Food();

                food.setFoodId(rs.getInt("food_id"));
                food.setCategoryId(rs.getInt("category_id"));
                food.setCategoryName(rs.getString("category_name"));
                food.setFoodName(rs.getString("food_name"));
                food.setDescription(rs.getString("description"));
                food.setPrice(rs.getDouble("price"));
                food.setImage(rs.getString("image"));
                food.setAvailability(rs.getString("availability"));

            }

            rs.close();
            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return food;

    }
    
    public List<Food> getRelatedFoods(int categoryId, int foodId) {

        List<Food> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM food WHERE category_id=? AND food_id!=? LIMIT 3";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, categoryId);
            ps.setInt(2, foodId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Food food = new Food();

                food.setFoodId(rs.getInt("food_id"));
                food.setCategoryId(rs.getInt("category_id"));
                food.setFoodName(rs.getString("food_name"));
                food.setDescription(rs.getString("description"));
                food.setPrice(rs.getDouble("price"));
                food.setImage(rs.getString("image"));
                food.setAvailability(rs.getString("availability"));

                list.add(food);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
	/* update Food */
    
    public boolean updateFood(Food food){

        boolean status = false;

        try{

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE food SET category_id=?,food_name=?,description=?,price=?,image=?,availability=? WHERE food_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, food.getCategoryId());
            ps.setString(2, food.getFoodName());
            ps.setString(3, food.getDescription());
            ps.setDouble(4, food.getPrice());
            ps.setString(5, food.getImage());
            ps.setString(6, food.getAvailability());
            ps.setInt(7, food.getFoodId());

            int row = ps.executeUpdate();

            if(row > 0){

                status = true;

            }

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return status;

    }
    
    
//    Delete Food item
    
    public boolean deleteFood(int id){

        boolean status = false;

        try{

            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM food WHERE food_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int row = ps.executeUpdate();

            if(row > 0){

                status = true;

            }

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return status;

    }
}