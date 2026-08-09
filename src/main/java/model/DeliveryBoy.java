//
//package model;
//
//import java.io.Serializable;
//
//public class DeliveryBoy implements Serializable {
//
//    private static final long serialVersionUID = 1L;
//
//    private int deliveryBoyId;
//    private String fullName;
//    private String email;
//    private String mobile;
//    private String address;
//    private String vehicleType;
//    private String vehicleNumber;
//    private String licenseNumber;
//    private String password;
//    private String status;
//
//    public DeliveryBoy() {
//    }
//
//    public DeliveryBoy(int deliveryBoyId, String fullName, String email, String mobile,
//                       String address, String vehicleType, String vehicleNumber,
//                       String licenseNumber, String password, String status) {
//
//        this.deliveryBoyId = deliveryBoyId;
//        this.fullName = fullName;
//        this.email = email;
//        this.mobile = mobile;
//        this.address = address;
//        this.vehicleType = vehicleType;
//        this.vehicleNumber = vehicleNumber;
//        this.licenseNumber = licenseNumber;
//        this.password = password;
//        this.status = status;
//    }
//
//    public int getDeliveryBoyId() {
//        return deliveryBoyId;
//    }
//
//    public void setDeliveryBoyId(int deliveryBoyId) {
//        this.deliveryBoyId = deliveryBoyId;
//    }
//
//    public String getFullName() {
//        return fullName;
//    }
//
//    public void setFullName(String fullName) {
//        this.fullName = fullName;
//    }
//
//    public String getEmail() {
//        return email;
//    }
//
//    public void setEmail(String email) {
//        this.email = email;
//    }
//
//    public String getMobile() {
//        return mobile;
//    }
//
//    public void setMobile(String mobile) {
//        this.mobile = mobile;
//    }
//
//    public String getAddress() {
//        return address;
//    }
//
//    public void setAddress(String address) {
//        this.address = address;
//    }
//
//    public String getVehicleType() {
//        return vehicleType;
//    }
//
//    public void setVehicleType(String vehicleType) {
//        this.vehicleType = vehicleType;
//    }
//
//    public String getVehicleNumber() {
//        return vehicleNumber;
//    }
//
//    public void setVehicleNumber(String vehicleNumber) {
//        this.vehicleNumber = vehicleNumber;
//    }
//
//    public String getLicenseNumber() {
//        return licenseNumber;
//    }
//
//    public void setLicenseNumber(String licenseNumber) {
//        this.licenseNumber = licenseNumber;
//    }
//
//    public String getPassword() {
//        return password;
//    }
//
//    public void setPassword(String password) {
//        this.password = password;
//    }
//
//    public String getStatus() {
//        return status;
//    }
//
//    public void setStatus(String status) {
//        this.status = status;
//    }
//
//    @Override
//    public String toString() {
//        return "DeliveryBoy [deliveryBoyId=" + deliveryBoyId
//                + ", fullName=" + fullName
//                + ", email=" + email
//                + ", mobile=" + mobile
//                + ", address=" + address
//                + ", vehicleType=" + vehicleType
//                + ", vehicleNumber=" + vehicleNumber
//                + ", licenseNumber=" + licenseNumber
//                + ", status=" + status + "]";
//    }
//}



package model;

import java.io.Serializable;

public class DeliveryBoy implements Serializable {

    private static final long serialVersionUID = 1L;

    private int deliveryBoyId;
    private String fullName;
    private String email;
    private String mobile;
    private String address;
    private String vehicleType;
    private String vehicleNumber;
    private String licenseNumber;
    private String password;
    private String status;

    public DeliveryBoy() {
    }

    public DeliveryBoy(int deliveryBoyId, String fullName, String email,
            String mobile, String address, String vehicleType,
            String vehicleNumber, String licenseNumber,
            String password, String status) {

        this.deliveryBoyId = deliveryBoyId;
        this.fullName = fullName;
        this.email = email;
        this.mobile = mobile;
        this.address = address;
        this.vehicleType = vehicleType;
        this.vehicleNumber = vehicleNumber;
        this.licenseNumber = licenseNumber;
        this.password = password;
        this.status = status;
    }

    public int getDeliveryBoyId() {
        return deliveryBoyId;
    }

    public void setDeliveryBoyId(int deliveryBoyId) {
        this.deliveryBoyId = deliveryBoyId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String mobile) {
        this.mobile = mobile;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getVehicleType() {
        return vehicleType;
    }

    public void setVehicleType(String vehicleType) {
        this.vehicleType = vehicleType;
    }

    public String getVehicleNumber() {
        return vehicleNumber;
    }

    public void setVehicleNumber(String vehicleNumber) {
        this.vehicleNumber = vehicleNumber;
    }

    public String getLicenseNumber() {
        return licenseNumber;
    }

    public void setLicenseNumber(String licenseNumber) {
        this.licenseNumber = licenseNumber;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "DeliveryBoy [deliveryBoyId=" + deliveryBoyId
                + ", fullName=" + fullName
                + ", email=" + email
                + ", mobile=" + mobile
                + ", address=" + address
                + ", vehicleType=" + vehicleType
                + ", vehicleNumber=" + vehicleNumber
                + ", licenseNumber=" + licenseNumber
                + ", password=" + password
                + ", status=" + status + "]";
    }

}