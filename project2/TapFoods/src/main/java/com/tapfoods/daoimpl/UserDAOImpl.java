package com.tapfoods.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import com.tapfoods.dao.UserDAO;
import com.tapfoods.dbUtils.DBUtils;
import com.tapfoods.model.User;

public class UserDAOImpl implements UserDAO {

	Connection con;
	private PreparedStatement pstmt;
	private static final String ADD_USER = "insert into `user`(`username`,`email`,`phonenumber`,`password`,`address`) "
			+ "values(?,?,?,?,?)";
	private static final String SELECT_ALL = "select * from `user`";
	private static final String SELECT_ON_EMAIL = "select * from `user` where `email` = ?";
	private static final String UPDATE_ON_EMAIL = "update `user` set `username` =  ?, `email` = ?, `phonenumber` = ?, `address` = ? where `userId` = ?";
	private static final String DELETE_ON_EMAIL = "delete from `user` where `userId` = ?";
	

	int status = 0;
	private Statement stmt;
	private ResultSet resultSet;
	ArrayList<User> userList = new ArrayList<User>();
	User user;

	public UserDAOImpl() {
		try {

			con = DBUtils.myConnect();

		} catch (Exception e) {
			e.printStackTrace();
		}

	}

	@Override
	public int addUser(User u) {
		try {
			pstmt = con.prepareStatement(ADD_USER);
			pstmt.setString(1, u.getUsername());
			pstmt.setString(2, u.getEmail());
			pstmt.setString(3, u.getPhonenumber());
			pstmt.setString(4, u.getPassword());
			pstmt.setString(5, u.getAddress());

			status = pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();

		}

		return status;
	}

	@Override
	public ArrayList<User> getAllUsers() {
		try {

			stmt = con.createStatement();
			resultSet = stmt.executeQuery(SELECT_ALL);
			userList = extractUserFromResult(resultSet);

		} catch (Exception e) {
			e.printStackTrace();
		}

		return userList;
	}

	@Override
	public User getUser(String email) {
		try {
			
			pstmt  = con.prepareStatement(SELECT_ON_EMAIL);
			pstmt.setString(1, email);
			
			resultSet = pstmt.executeQuery();
			userList = extractUserFromResult(resultSet);
			user = userList.get(0);
			

		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return user;

	}

	@Override
	public int modifyUser(User u) {
		try {
			pstmt = con.prepareStatement(UPDATE_ON_EMAIL);
			pstmt.setString(1,u.getUsername());
			pstmt.setString(2, u.getEmail());
			pstmt.setString(3, u.getPhonenumber());
			pstmt.setString(4, u.getAddress());
			pstmt.setInt(5,u.getUserId());
			
			status = pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return status;

	}

	@Override
	public int deleteUser(int id) {
		try {
			pstmt = con.prepareStatement(DELETE_ON_EMAIL);
			pstmt.setInt(1,id);
			
			status = pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return status;
	}

	ArrayList<User> extractUserFromResult(ResultSet resultSet) {

		try {
			while (resultSet.next()) {
				userList.add(new User(resultSet.getInt("userId"), resultSet.getString("username"),
						resultSet.getString("email"), resultSet.getString("phonenumber"),
						resultSet.getString("password"), resultSet.getString("address")));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return userList;

	}

	
	

}
