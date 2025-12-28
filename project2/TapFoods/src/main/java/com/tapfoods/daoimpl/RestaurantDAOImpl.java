package com.tapfoods.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import com.tapfoods.dao.RestaurantDAO;
import com.tapfoods.dbUtils.DBUtils;
import com.tapfoods.model.Restaurant;

public class RestaurantDAOImpl implements RestaurantDAO {

    Connection con;
    private PreparedStatement pstmt;
    private Statement stmt;
    private ResultSet resultSet;
    int status = 0;
    ArrayList<Restaurant> restaurantList = new ArrayList<>();
    Restaurant restaurant;

    private static final String ADD_RESTAURANT = 
        "INSERT INTO restaurant(name, cuisineType, deliveryTime, address, adminUserId, rating, isActive, imagePath) "
        + "VALUES(?,?,?,?,?,?,?,?)";

    private static final String SELECT_ALL = "SELECT * FROM restaurant";

    private static final String SELECT_ON_ID = "SELECT * FROM restaurant WHERE restaurantId = ?";

    private static final String UPDATE_ON_ID = 
        "UPDATE restaurant SET name = ?, cuisineType = ?, deliveryTime = ?, address = ?, adminUserId = ?, "
        + "rating = ?, isActive = ?, imagePath = ? WHERE restaurantId = ?";

    private static final String DELETE_ON_ID = "DELETE FROM restaurant WHERE restaurantId = ?";

    public RestaurantDAOImpl() {
        try {
            con = DBUtils.myConnect();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public int addRestaurant(Restaurant r) {
        try {
            pstmt = con.prepareStatement(ADD_RESTAURANT);
            pstmt.setString(1, r.getName());
            pstmt.setString(2, r.getCuisineType());
            pstmt.setInt(3, r.getDeliveryTime());
            pstmt.setString(4, r.getAddress());
            pstmt.setInt(5, r.getAdminUserId());
            pstmt.setDouble(6, r.getRating());
            pstmt.setBoolean(7, r.isActive());
            pstmt.setString(8, r.getImagePath());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    @Override
    public ArrayList<Restaurant> getAllRestaurants() {
        try {
            stmt = con.createStatement();
            resultSet = stmt.executeQuery(SELECT_ALL);
            restaurantList = extractRestaurantFromResult(resultSet);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return restaurantList;
    }

    @Override
    public Restaurant getRestaurant(int restaurantId) {
        try {
            pstmt = con.prepareStatement(SELECT_ON_ID);
            pstmt.setInt(1, restaurantId);
            resultSet = pstmt.executeQuery();
            restaurantList = extractRestaurantFromResult(resultSet);
            if (!restaurantList.isEmpty()) {
                restaurant = restaurantList.get(0);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return restaurant;
    }

    @Override
    public int updateRestaurant(Restaurant r) {
        try {
            pstmt = con.prepareStatement(UPDATE_ON_ID);
            pstmt.setString(1, r.getName());
            pstmt.setString(2, r.getCuisineType());
            pstmt.setInt(3, r.getDeliveryTime());
            pstmt.setString(4, r.getAddress());
            pstmt.setInt(5, r.getAdminUserId());
            pstmt.setDouble(6, r.getRating());
            pstmt.setBoolean(7, r.isActive());
            pstmt.setString(8, r.getImagePath());
            pstmt.setInt(9, r.getRestaurantId());

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    @Override
    public int deleteRestaurant(int restaurantId) {
        try {
            pstmt = con.prepareStatement(DELETE_ON_ID);
            pstmt.setInt(1, restaurantId);

            status = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    private ArrayList<Restaurant> extractRestaurantFromResult(ResultSet rs) {
        ArrayList<Restaurant> list = new ArrayList<>();
        try {
            while (rs.next()) {
                Restaurant r = new Restaurant(
                    rs.getInt("restaurantId"),
                    rs.getString("name"),
                    rs.getString("cuisineType"),
                    rs.getInt("deliveryTime"),
                    rs.getString("address"),
                    rs.getInt("adminUserId"),
                    rs.getDouble("rating"),
                    rs.getBoolean("isActive"),
                    rs.getString("imagePath")
                );
                list.add(r);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
