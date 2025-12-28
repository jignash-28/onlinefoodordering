package com.tapfoods.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Date;
import java.util.ArrayList;

import com.tapfoods.dao.OrderDAO;
import com.tapfoods.dbUtils.DBUtils;
import com.tapfoods.model.OrderTable;

public class OrderDAOImpl implements OrderDAO {

    Connection con;
    private PreparedStatement pstmt;
    private Statement stmt;
    private ResultSet resultSet;
    int status = 0;
    
    ArrayList<OrderTable> orderList = new ArrayList<>();
    OrderTable order;

    private static final String ADD_ORDER = 
        "INSERT INTO orders(userId, restaurantId, orderDate, totalAmount, status, paymentMethod) VALUES(?,?,?,?,?,?)";

    private static final String SELECT_ALL = "SELECT * FROM orders";

    private static final String SELECT_ON_ID = "SELECT * FROM orders WHERE orderId = ?";

    private static final String UPDATE_ON_ID = 
        "UPDATE orders SET userId = ?, restaurantId = ?, orderDate = ?, totalAmount = ?, status = ?, paymentMethod = ? "
        + "WHERE orderId = ?";

    private static final String DELETE_ON_ID = "DELETE FROM orders WHERE orderId = ?";

    public OrderDAOImpl() {
        try {
            con = DBUtils.myConnect();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public int addOrder(OrderTable o) {
        try {
            pstmt = con.prepareStatement(ADD_ORDER);
            pstmt.setInt(1, o.getUserId());
            pstmt.setInt(2, o.getRestaurantId());
            pstmt.setDate(3, new Date(o.getOrderDate().getTime())); // conversion
            pstmt.setDouble(4, o.getTotalAmount());
            pstmt.setString(5, o.getStatus());
            pstmt.setString(6, o.getPaymentMethod());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    @Override
    public ArrayList<OrderTable> getAllOrders() {
        try {
            stmt = con.createStatement();
            resultSet = stmt.executeQuery(SELECT_ALL);
            orderList = extractOrderFromResult(resultSet);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderList;
    }

    @Override
    public OrderTable getOrder(int orderId) {
        try {
            pstmt = con.prepareStatement(SELECT_ON_ID);
            pstmt.setInt(1, orderId);
            resultSet = pstmt.executeQuery();
            orderList = extractOrderFromResult(resultSet);
            if (!orderList.isEmpty()) {
                order = orderList.get(0);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return order;
    }

    @Override
    public int updateOrder(OrderTable o) {
        try {
            pstmt = con.prepareStatement(UPDATE_ON_ID);
            pstmt.setInt(1, o.getUserId());
            pstmt.setInt(2, o.getRestaurantId());
            pstmt.setDate(3, new Date(o.getOrderDate().getTime()));
            pstmt.setDouble(4, o.getTotalAmount());
            pstmt.setString(5, o.getStatus());
            pstmt.setString(6, o.getPaymentMethod());
            pstmt.setInt(7, o.getOrderId());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    @Override
    public int deleteOrder(int orderId) {
        try {
            pstmt = con.prepareStatement(DELETE_ON_ID);
            pstmt.setInt(1, orderId);

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    private ArrayList<OrderTable> extractOrderFromResult(ResultSet rs) {
        ArrayList<OrderTable> list = new ArrayList<>();
        
        try {
            while (rs.next()) {
                OrderTable o = new OrderTable(
                    rs.getInt("orderId"),
                    rs.getInt("userId"),
                    rs.getInt("restaurantId"),
                    rs.getDate("orderDate"),
                    rs.getDouble("totalAmount"),
                    rs.getString("status"),
                    rs.getString("paymentMethod")
                );
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    
    @Override
    public int addOrderAndReturnId(OrderTable order) {

        int orderId = 0;

        String sql = "INSERT INTO orders (userId, restaurantId, orderDate, totalAmount, status, paymentMethod) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBUtils.myConnect();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getRestaurantId());
            ps.setDate(3, new java.sql.Date(order.getOrderDate().getTime()));
            ps.setDouble(4, order.getTotalAmount());
            ps.setString(5, order.getStatus());
            ps.setString(6, order.getPaymentMethod());

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderId;
    }

    
    
    
    
    
    
}
