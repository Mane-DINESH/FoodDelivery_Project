//package model;
//
//import java.sql.Timestamp;
//
//public class Order {
//
//    private int orderId;
//    private int userId;
//    private String customerName;
//    private String mobile;
//    private String address;
//    private String paymentType;
//    private double totalAmount;
//    private String orderStatus;
//    private Timestamp orderDate;
//    private String items;
//
//
//    public Order() {
//    }
//
//    public Order(int orderId, int userId, String customerName, String mobile,
//                 String address, String paymentType, double totalAmount,
//                 String orderStatus, Timestamp orderDate, String items) {
//
//        this.orderId = orderId;
//        this.userId = userId;
//        this.customerName = customerName;
//        this.mobile = mobile;
//        this.address = address;
//        this.paymentType = paymentType;
//        this.totalAmount = totalAmount;
//        this.orderStatus = orderStatus;
//        this.orderDate = orderDate;
//        this.items = items;
//    }
//
//    public String getItems() {
//        return items;
//    }
//
//    public void setItems(String items) {
//        this.items = items;
//    }
//    public int getOrderId() {
//        return orderId;
//    }
//
//    public void setOrderId(int orderId) {
//        this.orderId = orderId;
//    }
//
//    public int getUserId() {
//        return userId;
//    }
//
//    public void setUserId(int userId) {
//        this.userId = userId;
//    }
//
//    public String getCustomerName() {
//        return customerName;
//    }
//
//    public void setCustomerName(String customerName) {
//        this.customerName = customerName;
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
//    public String getPaymentType() {
//        return paymentType;
//    }
//
//    public void setPaymentType(String paymentType) {
//        this.paymentType = paymentType;
//    }
//
//    public double getTotalAmount() {
//        return totalAmount;
//    }
//
//    public void setTotalAmount(double totalAmount) {
//        this.totalAmount = totalAmount;
//    }
//
//    public String getOrderStatus() {
//        return orderStatus;
//    }
//
//    public void setOrderStatus(String orderStatus) {
//        this.orderStatus = orderStatus;
//    }
//
//    public Timestamp getOrderDate() {
//        return orderDate;
//    }
//
//    public void setOrderDate(Timestamp orderDate) {
//        this.orderDate = orderDate;
//    }
//
//}



package model;

import java.sql.Timestamp;

public class Order {

    // Order Details
    private int orderId;
    private int userId;
    private String customerName;
    private String mobile;
    private String address;
    private String paymentType;
    private double totalAmount;
    private String orderStatus;
    private Timestamp orderDate;
    private String items;

    // Food Details
    private int foodId;
    private String foodName;
    private String image;
    private int quantity;
    private double price;
    private double totalPrice;
    
    private int deliveryBoyId;

    public Order() {

    }

    public Order(int orderId,
                 int userId,
                 String customerName,
                 String mobile,
                 String address,
                 String paymentType,
                 double totalAmount,
                 String orderStatus,
                 Timestamp orderDate,
                 String items,
                 int foodId,
                 String foodName,
                 String image,
                 int quantity,
                 double price,
                 double totalPrice) {

        this.orderId = orderId;
        this.userId = userId;
        this.customerName = customerName;
        this.mobile = mobile;
        this.address = address;
        this.paymentType = paymentType;
        this.totalAmount = totalAmount;
        this.orderStatus = orderStatus;
        this.orderDate = orderDate;
        this.items = items;

        this.foodId = foodId;
        this.foodName = foodName;
        this.image = image;
        this.quantity = quantity;
        this.price = price;
        this.totalPrice = totalPrice;
        this.deliveryBoyId = deliveryBoyId;
    }

    // ---------------- Order ----------------

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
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

    public String getPaymentType() {
        return paymentType;
    }

    public void setPaymentType(String paymentType) {
        this.paymentType = paymentType;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getOrderStatus() {
        return orderStatus;
    }

    public void setOrderStatus(String orderStatus) {
        this.orderStatus = orderStatus;
    }

    public Timestamp getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }

    public String getItems() {
        return items;
    }

    public void setItems(String items) {
        this.items = items;
    }

    // ---------------- Food ----------------

    public int getFoodId() {
        return foodId;
    }

    public void setFoodId(int foodId) {
        this.foodId = foodId;
    }

    public String getFoodName() {
        return foodName;
    }

    public void setFoodName(String foodName) {
        this.foodName = foodName;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }
    
    
    // ---------------- Delivery Boy ----------------
    

public int getDeliveryBoyId() {
    return deliveryBoyId;
}

public void setDeliveryBoyId(int deliveryBoyId) {
    this.deliveryBoyId = deliveryBoyId;
}

}