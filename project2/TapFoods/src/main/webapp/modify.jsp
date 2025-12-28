<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MODIFY PAGE</title>
</head>
<body>
<h2>This is Modify Page</h2>
		<form action = "modifyUser" method="post">
		<table cellpadding="10">
	<tr>
        <td>UserID</td>
        <td><input type="text" name="id" value="<%out.println(request.getParameter("id")); %>"disabled>
        <input type="text" name="id" value="<%out.println(request.getParameter("id")); %>"hidden></td>
    </tr>
    <tr>
        <td>Name</td>
        <td><input type="text" name="name" value="<%out.println(request.getParameter("name")); %>"required></td>
    </tr>
    <tr>
        <td>Email</td>
        <td><input type="email" name="email" value="<%out.println(request.getParameter("email")); %>" required></td>
    </tr>
    <tr>
        <td>Phone Number</td>
        <td><input type="text" name="phonenumber" value="<%out.println(request.getParameter("phonenumber")); %>"required></td>
    </tr>
    <tr>
        <td>Address</td>
        <td><input type="text" name="address" value="<%out.println(request.getParameter("address")); %>"required></td>
    </tr>
</table>

<br>
	<input type="submit" value="Update User"> 

</body>
</html>