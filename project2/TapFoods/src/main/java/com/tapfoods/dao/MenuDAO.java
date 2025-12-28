package com.tapfoods.dao;

import java.util.List;
import com.tapfoods.model.Menu;

public interface MenuDAO {

    boolean addMenuItem(Menu menu);

    Menu getMenuItemById(int menuId);

    List<Menu> getMenuItemsByRestaurant(int restaurantId);

    List<Menu> getAllMenuItems();

    boolean updateMenuItem(Menu menu);

    boolean deleteMenuItem(int menuId);
    
}
