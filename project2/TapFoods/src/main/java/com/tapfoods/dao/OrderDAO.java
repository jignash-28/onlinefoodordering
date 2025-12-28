package com.tapfoods.dao;

import java.util.ArrayList;
import com.tapfoods.model.OrderTable;

public interface OrderDAO {
	
    int addOrder(OrderTable o);

    ArrayList<OrderTable> getAllOrders();

    OrderTable getOrder(int orderId);

    int updateOrder(OrderTable o);

    int deleteOrder(int orderId);
    
    int addOrderAndReturnId(OrderTable order);

}
