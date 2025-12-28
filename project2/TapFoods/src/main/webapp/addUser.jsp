<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add User</title>
</head>
<body>
<center>
	<h2>Add New User</h2>
	
	<form action = "AddUser" method="post">
		<table cellpadding="10">
    <tr>
        <td>Name:</td>
        <td><input type="text" name="name" required></td>
    </tr>
    <tr>
        <td>Email:</td>
        <td><input type="email" name="email" required></td>
    </tr>
    <tr>
        <td>Phonenumber:</td>
        <td><input type="text" name="phonenumber" required></td>
    </tr>
    <tr>
        <td>Password:</td>
        <td><input type="password" name="password" required></td>
    </tr>
    <tr>
        <td>Address:</td>
        <td><input type="text" name="address" required></td>
    </tr>
</table>

	
	<br>
	<input type="submit" value="Add User"> 
	</form>
	
	<br>
	<a href="index.jsp"><button>Home</button></a>
</center>

</body>
</html>