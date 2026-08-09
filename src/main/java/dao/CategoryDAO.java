package dao;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Category;
import util.DBConnection;

public class CategoryDAO {

    public boolean saveCategory(Category category) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO category(category_name, category_description) VALUES(?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, category.getCategoryName());
            ps.setString(2, category.getCategoryDescription());

            int row = ps.executeUpdate();

            if (row > 0) {
                status = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
    
//    Display All catigary 
    
    
 // Get All Categories

    public List<Category> getAllCategories() {

        List<Category> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM category ORDER BY category_name";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Category category = new Category();

                category.setCategoryId(rs.getInt("category_id"));
                category.setCategoryName(rs.getString("category_name"));
                category.setCategoryDescription(rs.getString("category_description"));

                list.add(category);

            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;

    }
    
    
//    Delete data By Catigary id
    
    
    public boolean deleteCategory(int id){

        boolean status=false;

        try{

            Connection con=DBConnection.getConnection();

            String sql="delete from category where category_id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,id);

            status=ps.executeUpdate()>0;

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return status;

    }
    
    
//    Update Data
    
    public boolean updateCategory(Category c){

        boolean status=false;

        try{

            Connection con=DBConnection.getConnection();

            String sql="update category set category_name=? where category_id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setString(1,c.getCategoryName());
            ps.setInt(2,c.getCategoryId());

            status=ps.executeUpdate()>0;

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return status;

    }
}