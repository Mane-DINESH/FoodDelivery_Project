package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.DeliveryBoy;
import util.DBConnection;

public class DeliveryBoyDAO {

    private Connection con;

    public DeliveryBoyDAO() {
        con = DBConnection.getConnection();
    }

    public boolean registerDeliveryBoy(DeliveryBoy boy) {

        boolean status = false;

        try {

            String sql = "INSERT INTO delivery_boys(full_name,email,mobile,address,vehicle_type,vehicle_number,license_number,password) VALUES(?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, boy.getFullName());
            ps.setString(2, boy.getEmail());
            ps.setString(3, boy.getMobile());
            ps.setString(4, boy.getAddress());
            ps.setString(5, boy.getVehicleType());
            ps.setString(6, boy.getVehicleNumber());
            ps.setString(7, boy.getLicenseNumber());
            ps.setString(8, boy.getPassword());

            int i = ps.executeUpdate();

            if(i > 0) {
                status = true;
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
    
    
//    dipslay All Data Delivery boy
    
    
    public List<DeliveryBoy> getAllDeliveryBoys() {

        List<DeliveryBoy> list = new ArrayList<>();

        try {

            String sql = "SELECT * FROM delivery_boys ORDER BY delivery_boy_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                DeliveryBoy boy = new DeliveryBoy();

                boy.setDeliveryBoyId(rs.getInt("delivery_boy_id"));
                boy.setFullName(rs.getString("full_name"));
                boy.setEmail(rs.getString("email"));
                boy.setMobile(rs.getString("mobile"));
                boy.setAddress(rs.getString("address"));
                boy.setVehicleType(rs.getString("vehicle_type"));
                boy.setVehicleNumber(rs.getString("vehicle_number"));
                boy.setLicenseNumber(rs.getString("license_number"));
                boy.setStatus(rs.getString("status"));
                boy.setPassword(rs.getString("password"));

                list.add(boy);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
//    Update delivery Boy Data
    
    public boolean updateDeliveryBoy(DeliveryBoy d) {

        boolean status = false;

        try {

            String sql = "UPDATE delivery_boys SET full_name=?,email=?,mobile=?,address=?,vehicle_type=?,vehicle_number=?,license_number=?,status=? WHERE delivery_boy_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, d.getFullName());
            ps.setString(2, d.getEmail());
            ps.setString(3, d.getMobile());
            ps.setString(4, d.getAddress());
            ps.setString(5, d.getVehicleType());
            ps.setString(6, d.getVehicleNumber());
            ps.setString(7, d.getLicenseNumber());
            ps.setString(8, d.getStatus());
            ps.setInt(9, d.getDeliveryBoyId());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
//    Delete Delivery boy data using id 
    
    public boolean deleteDeliveryBoy(int id) {

        boolean status = false;

        try {

            // Remove delivery boy from assigned orders
            String sql1 = "UPDATE orders SET delivery_boy_id = NULL WHERE delivery_boy_id = ?";
            PreparedStatement ps1 = con.prepareStatement(sql1);
            ps1.setInt(1, id);
            ps1.executeUpdate();

            // Now delete the delivery boy
            String sql2 = "DELETE FROM delivery_boys WHERE delivery_boy_id = ?";
            PreparedStatement ps2 = con.prepareStatement(sql2);
            ps2.setInt(1, id);

            status = ps2.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

//   Login For Delivery Boy
    
    public DeliveryBoy login(String email, String password) {

        DeliveryBoy deliveryBoy = null;

        try {

            String sql = "SELECT * FROM delivery_boys WHERE email=? AND password=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                deliveryBoy = new DeliveryBoy();

                deliveryBoy.setDeliveryBoyId(rs.getInt("delivery_boy_id"));
                deliveryBoy.setFullName(rs.getString("full_name"));
                deliveryBoy.setEmail(rs.getString("email"));
                deliveryBoy.setMobile(rs.getString("mobile"));
                deliveryBoy.setAddress(rs.getString("address"));
                deliveryBoy.setVehicleType(rs.getString("vehicle_type"));
                deliveryBoy.setVehicleNumber(rs.getString("vehicle_number"));
                deliveryBoy.setLicenseNumber(rs.getString("license_number"));
                deliveryBoy.setPassword(rs.getString("password"));
                deliveryBoy.setStatus(rs.getString("status"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return deliveryBoy;
    }
    

}