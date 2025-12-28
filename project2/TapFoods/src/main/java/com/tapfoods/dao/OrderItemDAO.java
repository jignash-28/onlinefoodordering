package com.tapfoods.dao;

import java.util.ArrayList;
import com.tapfoods.model.OrderItem;

public interface OrderItemDAO {

    int addOrderItem(OrderItem oi);

    ArrayList<OrderItem> getAllOrderItems();

    ArrayList<OrderItem> getOrderItemsByOrderId(int orderId);

    OrderItem getOrderItem(int orderItemId);

    int updateOrderItem(OrderItem oi);

    int deleteOrderItem(int orderItemId);
}
