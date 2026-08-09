package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Wishlist;
import util.DBConnection;

public class WishlistDAO {

//	insert 
    public boolean addWishlist(int userId,int foodId){

        boolean status=false;

        try{

            Connection con=DBConnection.getConnection();

            String sql="INSERT INTO wishlist(user_id,food_id) VALUES(?,?)";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,userId);
            ps.setInt(2,foodId);

            status=ps.executeUpdate()>0;

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return status;

    }
//    get data user wise 
    
    public List<Wishlist> getWishlistByUser(int userId) {

        List<Wishlist> list = new ArrayList<>();

        String sql = "SELECT w.wishlist_id, w.user_id, w.food_id, " +
                     "f.food_name, f.price, f.image " +
                     "FROM wishlist w " +
                     "INNER JOIN food f ON w.food_id = f.food_id " +
                     "WHERE w.user_id = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
        ) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Wishlist wishlist = new Wishlist();

                wishlist.setWishlistId(rs.getInt("wishlist_id"));
                wishlist.setUserId(rs.getInt("user_id"));
                wishlist.setFoodId(rs.getInt("food_id"));
                wishlist.setFoodName(rs.getString("food_name"));
                wishlist.setPrice(rs.getDouble("price"));
                wishlist.setImage(rs.getString("image"));

                list.add(wishlist);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    
//    remove food in this wishlist
    
    public boolean deleteWishlist(int wishlistId, int userId) {

        boolean status = false;

        String sql = "DELETE FROM wishlist WHERE wishlist_id=? AND user_id=?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
        ) {

            ps.setInt(1, wishlistId);
            ps.setInt(2, userId);

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}