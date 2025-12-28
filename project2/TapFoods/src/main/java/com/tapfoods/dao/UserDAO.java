package com.tapfoods.dao;

import java.util.ArrayList;

import com.tapfoods.model.User;

public interface UserDAO {
	
	int addUser(User u);

	ArrayList<User> getAllUsers();

	User getUser(String email);

	int modifyUser(User u);

	int deleteUser(int id);

}
