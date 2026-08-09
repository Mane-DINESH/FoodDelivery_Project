package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import model.Cart;
import model.Order;
import model.OrderDetails;
import util.DBConnection;

public class OrderDAO {

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    // ================= INSERT ORDER =================

    public int saveOrder(Order order) {

        int orderId = 0;

        String sql = "INSERT INTO orders(user_id,customer_name,mobile,address,payment_type,total_amount,order_status) VALUES(?,?,?,?,?,?,?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

            ps.setInt(1, order.getUserId());
            ps.setString(2, order.getCustomerName());
            ps.setString(3, order.getMobile());
            ps.setString(4, order.getAddress());
            ps.setString(5, order.getPaymentType());
            ps.setDouble(6, order.getTotalAmount());
            ps.setString(7, order.getOrderStatus());

            int i = ps.executeUpdate();

            if(i > 0){

                ResultSet rs = ps.getGeneratedKeys();

                if(rs.next()){

                    orderId = rs.getInt(1);

                }

                rs.close();
            }

            ps.close();
            con.close();

        } catch(Exception e){

            e.printStackTrace();

        }

        return orderId;
    }
    // ================= UPDATE ORDER =================

    public boolean updateOrder(Order order) {

        boolean status = false;

        String sql = "UPDATE orders SET customer_name=?,mobile=?,address=?,payment_type=?,total_amount=?,order_status=? WHERE order_id=?";

        try {

            con = DBConnection.getConnection();

            ps = con.prepareStatement(sql);

            ps.setString(1, order.getCustomerName());
            ps.setString(2, order.getMobile());
            ps.setString(3, order.getAddress());
            ps.setString(4, order.getPaymentType());
            ps.setDouble(5, order.getTotalAmount());
            ps.setString(6, order.getOrderStatus());
            ps.setInt(7, order.getOrderId());

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= DELETE ORDER =================

    public boolean deleteOrder(int orderId) {

        boolean status = false;

        String sql = "DELETE FROM orders WHERE order_id=?";

        try {

            con = DBConnection.getConnection();

            ps = con.prepareStatement(sql);

            ps.setInt(1, orderId);

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= GET ORDER BY ID =================

    public Order getOrderById(int orderId) {

        Order order = null;

        String sql = "SELECT * FROM orders WHERE order_id=?";

        try {

            con = DBConnection.getConnection();

            ps = con.prepareStatement(sql);

            ps.setInt(1, orderId);

            rs = ps.executeQuery();

            if (rs.next()) {

                order = new Order();

                order.setOrderId(rs.getInt("order_id"));
                order.setUserId(rs.getInt("user_id"));
                order.setCustomerName(rs.getString("customer_name"));
                order.setMobile(rs.getString("mobile"));
                order.setAddress(rs.getString("address"));
                order.setPaymentType(rs.getString("payment_type"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setOrderDate(rs.getTimestamp("order_date"));

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return order;
    }

    // ================= GET ALL ORDERS =================

    public List<Order> getAllOrders() {

        List<Order> list = new ArrayList<>();

        String sql =
        		"SELECT " +
        		"o.order_id, " +
        		"o.customer_name, " +
        		"o.mobile, " +
        		"o.address, " +
        		"o.total_amount, " +
        		"o.order_status, " +
        		"o.delivery_boy_id, " +
        		"GROUP_CONCAT(f.food_name SEPARATOR ', ') AS items " +
        		"FROM orders o " +
        		"JOIN order_items oi ON o.order_id = oi.order_id " +
        		"JOIN food f ON oi.food_id = f.food_id " +
        		"GROUP BY o.order_id, o.delivery_boy_id;";

        try {

            con = DBConnection.getConnection();

            ps = con.prepareStatement(sql);

            rs = ps.executeQuery();

            while (rs.next()) {

            	Order order = new Order();

            	order.setOrderId(rs.getInt("order_id"));
            	order.setCustomerName(rs.getString("customer_name"));
            	order.setMobile(rs.getString("mobile"));
            	order.setAddress(rs.getString("address"));
            	order.setTotalAmount(rs.getDouble("total_amount"));
            	order.setOrderStatus(rs.getString("order_status"));
            	order.setDeliveryBoyId(rs.getInt("delivery_boy_id"));
            	// New
            	order.setItems(rs.getString("items"));

            	list.add(order);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ================= GET ORDERS BY USER =================

    public List<Order> getOrdersByUser(int userId) {

        List<Order> list = new ArrayList<>();

        String sql = "SELECT * FROM orders WHERE user_id=? ORDER BY order_id DESC";

        try {

            con = DBConnection.getConnection();

            ps = con.prepareStatement(sql);

            ps.setInt(1, userId);

            rs = ps.executeQuery();

            while (rs.next()) {

                Order order = new Order();

                order.setOrderId(rs.getInt("order_id"));
                order.setUserId(rs.getInt("user_id"));
                order.setCustomerName(rs.getString("customer_name"));
                order.setMobile(rs.getString("mobile"));
                order.setAddress(rs.getString("address"));
                order.setPaymentType(rs.getString("payment_type"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setOrderDate(rs.getTimestamp("order_date"));

                list.add(order);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    
//    store order items data
    
    public boolean saveOrderItem(int orderId,
            int foodId,
            int quantity,
            double price,
            double subtotal) {

boolean status = false;

String sql = "INSERT INTO order_items(order_id,food_id,quantity,price,subtotal) VALUES(?,?,?,?,?)";

try {

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(sql);

ps.setInt(1, orderId);
ps.setInt(2, foodId);
ps.setInt(3, quantity);
ps.setDouble(4, price);
ps.setDouble(5, subtotal);

status = ps.executeUpdate() > 0;

ps.close();
con.close();

} catch (Exception e) {

e.printStackTrace();

}

return status;
}
    
//    =======Order status update code =============
    
    public boolean updateOrderStatus(int orderId,String status, int deliveryBoyId){

        boolean flag=false;

        try{

            Connection con=DBConnection.getConnection();

            String sql = "UPDATE orders SET order_status=?, delivery_boy_id=? WHERE order_id=?";
            PreparedStatement ps=con.prepareStatement(sql);

            ps.setString(1,status);

            ps.setInt(2,deliveryBoyId);

            ps.setInt(3,orderId);

            if(ps.executeUpdate()>0){

                flag=true;

            }

        }catch(Exception e){

            e.printStackTrace();

        }

        return flag;

    }

//  gte all orders 
    
    public List<OrderDetails> getAllOrders1() {

    	Connection con=DBConnection.getConnection();
        List<OrderDetails> list = new ArrayList<>();

        String sql = "SELECT "
                + "o.order_id,"
                + "o.user_id,"
                + "o.customer_name,"
                + "o.mobile,"
                + "o.address,"
                + "o.payment_type,"
                + "o.total_amount,"
                + "o.order_status,"
                + "o.order_date,"
                + "o.delivery_boy_id,"
                + "oi.food_id,"
                + "oi.quantity,"
                + "oi.price AS item_price,"
                + "(oi.quantity * oi.price) AS total_price,"
                + "f.food_name,"
                + "f.image,"
                + "db.full_name AS delivery_boy_name,"
                + "db.mobile AS delivery_boy_mobile "
                + "FROM orders o "
                + "INNER JOIN order_items oi ON o.order_id = oi.order_id "
                + "INNER JOIN food f ON oi.food_id = f.food_id "
                + "LEFT JOIN delivery_boys db ON o.delivery_boy_id = db.delivery_boy_id "
                + "ORDER BY o.order_date DESC, o.order_id DESC";

        try {

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                OrderDetails od = new OrderDetails();

                od.setOrderId(rs.getInt("order_id"));
                od.setUserId(rs.getInt("user_id"));
                od.setCustomerName(rs.getString("customer_name"));
                od.setMobile(rs.getString("mobile"));
                od.setAddress(rs.getString("address"));
                od.setPaymentType(rs.getString("payment_type"));
                od.setTotalAmount(rs.getDouble("total_amount"));
                od.setOrderStatus(rs.getString("order_status"));
                od.setOrderDate(rs.getTimestamp("order_date"));

                od.setFoodId(rs.getInt("food_id"));
                od.setFoodName(rs.getString("food_name"));
                od.setImage(rs.getString("image"));
                od.setQuantity(rs.getInt("quantity"));
                od.setItemPrice(rs.getDouble("item_price"));
                od.setTotalPrice(rs.getDouble("total_price"));
                od.setDeliveryBoyId(rs.getInt("delivery_boy_id"));
                od.setDeliveryBoyName(rs.getString("delivery_boy_name"));
                od.setDeliveryBoyMobile(rs.getString("delivery_boy_mobile"));

                list.add(od);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    
    
//    get order ny user id

    public List<OrderDetails> getOrdersByUser1(int userId) {
    	Connection con=DBConnection.getConnection();
        List<OrderDetails> list = new ArrayList<>();

        String sql = "SELECT "
                + "o.order_id,"
                + "o.user_id,"
                + "o.customer_name,"
                + "o.mobile,"
                + "o.address,"
                + "o.payment_type,"
                + "o.total_amount,"
                + "o.order_status,"
                + "o.order_date,"
                + "o.delivery_boy_id,"
                + "oi.food_id,"
                + "oi.quantity,"
                + "oi.price AS item_price,"
                + "(oi.quantity * oi.price) AS total_price,"
                + "f.food_name,"
                + "f.image,"
                + "db.full_name AS delivery_boy_name,"
                + "db.mobile AS delivery_boy_mobile "
                + "FROM orders o "
                + "INNER JOIN order_items oi ON o.order_id = oi.order_id "
                + "INNER JOIN food f ON oi.food_id = f.food_id "
                + "LEFT JOIN delivery_boys db ON o.delivery_boy_id = db.delivery_boy_id "
                + "WHERE o.user_id=? "
                + "ORDER BY o.order_date DESC,o.order_id DESC";
        try {

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                OrderDetails od = new OrderDetails();

                od.setOrderId(rs.getInt("order_id"));
                od.setUserId(rs.getInt("user_id"));
                od.setCustomerName(rs.getString("customer_name"));
                od.setMobile(rs.getString("mobile"));
                od.setAddress(rs.getString("address"));
                od.setPaymentType(rs.getString("payment_type"));
                od.setTotalAmount(rs.getDouble("total_amount"));
                od.setOrderStatus(rs.getString("order_status"));
                od.setOrderDate(rs.getTimestamp("order_date"));

                od.setFoodId(rs.getInt("food_id"));
                od.setFoodName(rs.getString("food_name"));
                od.setImage(rs.getString("image"));
                od.setQuantity(rs.getInt("quantity"));
                od.setItemPrice(rs.getDouble("item_price"));
                od.setTotalPrice(rs.getDouble("total_price"));
                od.setDeliveryBoyId(rs.getInt("delivery_boy_id"));
                od.setDeliveryBoyName(rs.getString("delivery_boy_name"));
                od.setDeliveryBoyMobile(rs.getString("delivery_boy_mobile"));

                list.add(od);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    
    
//    Assign Delivery Boy
    
    
    public boolean assignDeliveryBoy(int orderId, int deliveryBoyId, String status) {

        boolean flag = false;

        try {

            String sql = "UPDATE orders SET delivery_boy_id=?, order_status=? WHERE order_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, deliveryBoyId);
            ps.setString(2, status);
            ps.setInt(3, orderId);

            int i = ps.executeUpdate();

            if (i > 0) {
                flag = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }
    
//    get order by delivery by id
    
    public List<Order> getOrdersByDeliveryBoy(int deliveryBoyId) {

        List<Order> orders = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM orders WHERE delivery_boy_id=? ORDER BY order_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, deliveryBoyId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Order order = new Order();

                order.setOrderId(rs.getInt("order_id"));
                order.setCustomerName(rs.getString("customer_name"));
                order.setAddress(rs.getString("address"));
                order.setMobile(rs.getString("mobile"));;
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setOrderStatus(rs.getString("order_status"));

                orders.add(order);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }
    
    
//   update Delivery Ststuse By Delivery Boy
    
    public boolean updateDeliveryStatus(int orderId, String status) {

        boolean flag = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE orders SET order_status=? WHERE order_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, status);
            ps.setInt(2, orderId);

            int i = ps.executeUpdate();

            if(i > 0){
                flag = true;
            }

            ps.close();
            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }

        return flag;
    }
    
    
    public boolean saveDeliveryOTP(int orderId, String otp) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "UPDATE orders SET otp=? WHERE order_id=?");

            ps.setString(1, otp);
            ps.setInt(2, orderId);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
    public String getCustomerMobile(int orderId) {

        String mobile = "";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
            	    "SELECT u.mobile " +
            	    "FROM orders o " +
            	    "JOIN users u ON o.user_id = u.id " +
            	    "WHERE o.order_id = ?"
            	);

            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                mobile = rs.getString("mobile");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return mobile;
    }

//    get otp 
    public String getDeliveryOTP(int orderId) {

        String otp = null;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT otp FROM orders WHERE order_id=?");

            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                otp = rs.getString("otp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return otp;
    }
    
//    clear otp
    
    public boolean clearOTP(int orderId) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "UPDATE orders SET otp=NULL WHERE order_id=?");

            ps.setInt(1, orderId);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
//    get foodname
    public String getFoodName(int orderId) {
        String foodName = "";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "SELECT f.food_name\r\n"
                    + "FROM order_items oi\r\n"
                    + "JOIN food f ON oi.food_id = f.food_id\r\n"
                    + "WHERE oi.order_id = ?;");
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                foodName = rs.getString("food_name");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return foodName;
    }
    

//    get price 
    
    public double getPrice(int orderId) {
        double price = 0;
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "SELECT price FROM order_items WHERE order_id=?");
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                price = rs.getDouble("price");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return price;
    }

 
    public boolean saveOrderItems(
            int orderId,
            Object cartObject) {

        String sql =
            "INSERT INTO order_items " +
            "(order_id, food_id, quantity, price, subtotal) " +
            "VALUES (?, ?, ?, ?, ?)";

        Connection con = null;
        PreparedStatement ps = null;

        try {

            // -----------------------------------------
            // Check cart
            // -----------------------------------------

            if (cartObject == null) {
                System.out.println("Cart is null");
                return false;
            }


            // -----------------------------------------
            // Convert Object to List<CartItem>
            // -----------------------------------------

            @SuppressWarnings("unchecked")
            List<Cart> cart =
                    (List<Cart>) cartObject;


            if (cart.isEmpty()) {

                System.out.println(
                    "Cart is empty"
                );

                return false;
            }


            // -----------------------------------------
            // Database connection
            // -----------------------------------------

            con = DBConnection.getConnection();

            ps = con.prepareStatement(sql);


            // -----------------------------------------
            // Insert every cart item
            // -----------------------------------------

            for (Cart item : cart) {

                int foodId =
                        item.getFoodId();

                int quantity =
                        item.getQuantity();

                double price =
                        item.getPrice();

                double subtotal =
                        price * quantity;


                ps.setInt(
                    1,
                    orderId
                );

                ps.setInt(
                    2,
                    foodId
                );

                ps.setInt(
                    3,
                    quantity
                );

                ps.setDouble(
                    4,
                    price
                );

                ps.setDouble(
                    5,
                    subtotal
                );


                ps.addBatch();
            }


            // -----------------------------------------
            // Execute insert
            // -----------------------------------------

            int[] result =
                    ps.executeBatch();


            // -----------------------------------------
            // Check result
            // -----------------------------------------

            if (result.length == cart.size()) {

                System.out.println(
                    "All order items saved successfully"
                );

                return true;
            }


            System.out.println(
                "Some order items were not saved"
            );

            return false;


        } catch (Exception e) {

            e.printStackTrace();

            return false;

        } finally {

            try {

                if (ps != null) {
                    ps.close();
                }

                if (con != null) {
                    con.close();
                }

            } catch (Exception e) {

                e.printStackTrace();
            }
        }
    }


    

}