package com.tapfoods.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import com.tapfoods.dao.OrderItemDAO;
import com.tapfoods.dbUtils.DBUtils;
import com.tapfoods.model.OrderItem;

public class OrderItemDAOImpl implements OrderItemDAO {

    Connection con;
    private PreparedStatement pstmt;
    private Statement stmt;
    private ResultSet resultSet;
    int status = 0;

    ArrayList<OrderItem> orderItemList = new ArrayList<>();
    OrderItem orderItem;

    private static final String ADD_ORDER_ITEM = 
        "INSERT INTO order_item(orderId, menuId, quantity, itemTotal) VALUES(?,?,?,?)";

    private static final String SELECT_ALL = 
        "SELECT * FROM order_item";

    private static final String SELECT_BY_ID = 
        "SELECT * FROM order_item WHERE orderItemId = ?";

    private static final String SELECT_BY_ORDER_ID = 
        "SELECT * FROM order_item WHERE orderId = ?";

    private static final String UPDATE_ORDER_ITEM = 
        "UPDATE order_item SET orderId = ?, menuId = ?, quantity = ?, itemTotal = ? WHERE orderItemId = ?";

    private static final String DELETE_ORDER_ITEM = 
        "DELETE FROM order_item WHERE orderItemId = ?";

    public OrderItemDAOImpl() {
        try {
            con = DBUtils.myConnect();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public int addOrderItem(OrderItem oi) {
        try {
            pstmt = con.prepareStatement(ADD_ORDER_ITEM);
            pstmt.setInt(1, oi.getOrderId());
            pstmt.setInt(2, oi.getMenuId());
            pstmt.setInt(3, oi.getQuantity());
            pstmt.setDouble(4, oi.getItemTotal());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    @Override
    public ArrayList<OrderItem> getAllOrderItems() {
        try {
            stmt = con.createStatement();
            resultSet = stmt.executeQuery(SELECT_ALL);
            orderItemList = extractOrderItemFromResult(resultSet);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderItemList;
    }

    @Override
    public ArrayList<OrderItem> getOrderItemsByOrderId(int orderId) {
        ArrayList<OrderItem> listByOrder = new ArrayList<>();
        try {
            pstmt = con.prepareStatement(SELECT_BY_ORDER_ID);
            pstmt.setInt(1, orderId);
            resultSet = pstmt.executeQuery();
            listByOrder = extractOrderItemFromResult(resultSet);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return listByOrder;
    }

    @Override
    public OrderItem getOrderItem(int orderItemId) {
        try {
            pstmt = con.prepareStatement(SELECT_BY_ID);
            pstmt.setInt(1, orderItemId);
            resultSet = pstmt.executeQuery();
            orderItemList = extractOrderItemFromResult(resultSet);
            if (!orderItemList.isEmpty()) {
                orderItem = orderItemList.get(0);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderItem;
    }

    @Override
    public int updateOrderItem(OrderItem oi) {
        try {
            pstmt = con.prepareStatement(UPDATE_ORDER_ITEM);
            pstmt.setInt(1, oi.getOrderId());
            pstmt.setInt(2, oi.getMenuId());
            pstmt.setInt(3, oi.getQuantity());
            pstmt.setDouble(4, oi.getItemTotal());
            pstmt.setInt(5, oi.getOrderItemId());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    @Override
    public int deleteOrderItem(int orderItemId) {
        try {
            pstmt = con.prepareStatement(DELETE_ORDER_ITEM);
            pstmt.setInt(1, orderItemId);

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    private ArrayList<OrderItem> extractOrderItemFromResult(ResultSet rs) {
        ArrayList<OrderItem> list = new ArrayList<>();
        try {
            while (rs.next()) {
                OrderItem oi = new OrderItem(
                    rs.getInt("orderItemId"),
                    rs.getInt("orderId"),
                    rs.getInt("menuId"),
                    rs.getInt("quantity"),
                    rs.getDouble("itemTotal")
                );
                list.add(oi);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
