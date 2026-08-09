package dao;

import java.sql.*;
import java.util.*;

import model.Cart;
import util.DBConnection;

public class CartDAO {

    // Add Cart
    public boolean addToCart(int userId,int foodId){

        boolean status=false;

        try{

            Connection con=DBConnection.getConnection();

            String check="SELECT * FROM cart WHERE user_id=? AND food_id=?";

            PreparedStatement ps=con.prepareStatement(check);

            ps.setInt(1,userId);
            ps.setInt(2,foodId);

            ResultSet rs=ps.executeQuery();

            if(rs.next()){

                String update="UPDATE cart SET quantity=quantity+1 WHERE user_id=? AND food_id=?";

                PreparedStatement ups=con.prepareStatement(update);

                ups.setInt(1,userId);
                ups.setInt(2,foodId);

                ups.executeUpdate();

                ups.close();

            }else{

                String sql="INSERT INTO cart(user_id,food_id,quantity) VALUES(?,?,1)";

                PreparedStatement ins=con.prepareStatement(sql);

                ins.setInt(1,userId);
                ins.setInt(2,foodId);

                ins.executeUpdate();

                ins.close();

            }

            rs.close();
            ps.close();
            con.close();

            status=true;

        }catch(Exception e){

            e.printStackTrace();

        }

        return status;

    }

    // Display Cart

    public List<Cart> getCartItems(int userId){

        List<Cart> list=new ArrayList<>();

        try{

            Connection con=DBConnection.getConnection();

            String sql="SELECT c.cart_id,c.quantity,f.food_id,f.food_name,f.price,f.image FROM cart c INNER JOIN food f ON c.food_id=f.food_id WHERE c.user_id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,userId);

            ResultSet rs=ps.executeQuery();

            while(rs.next()){

                Cart cart=new Cart();

                cart.setCartId(rs.getInt("cart_id"));
                cart.setFoodId(rs.getInt("food_id"));
                cart.setFoodName(rs.getString("food_name"));
                cart.setPrice(rs.getDouble("price"));
                cart.setImage(rs.getString("image"));
                cart.setQuantity(rs.getInt("quantity"));

                list.add(cart);

            }

            rs.close();
            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return list;

    }

    // Remove Item

    public boolean removeCart(int cartId){

        boolean status=false;

        try{

            Connection con=DBConnection.getConnection();

            String sql="DELETE FROM cart WHERE cart_id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,cartId);

            status=ps.executeUpdate()>0;

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return status;

    }
    
//  clear cart
 public boolean clearCart(int userId) {

     boolean status = false;

     try {

         Connection con = DBConnection.getConnection();

         String sql = "DELETE FROM cart WHERE user_id=?";

         PreparedStatement ps = con.prepareStatement(sql);

         ps.setInt(1, userId);

         int i = ps.executeUpdate();

         if (i >= 0) {
             status = true;
         }

         ps.close();
         con.close();

     } catch (Exception e) {
         e.printStackTrace();
     }

     return status;
 }

}