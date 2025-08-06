<%@page import="java.util.Random"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="org.eclipse.jdt.internal.compiler.ast.IfStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forget Password</title>
<link rel="stylesheet" href="./forgetPassword.css">
</head>
<body>
	<div id="container">
        <div id="head">
            <h1 id="bankname">MATRIX BANK</h1>
        </div>
        <div id="scrolling">
            <marquee direction="left">
                Welcome To Matrix Bank
            </marquee>
        </div>
       
        
        <div id="formwrap">
            <h1 id="label">Password Reset</h1>
             <form>
             	<input  type="email" placeholder="Enter Email" name="email"><br>
                <input  type="password" placeholder="Enter New Password" id="password" name="password"><br>
                <input  type="password" placeholder="Confirm Password" id="Confirm" name="confirm"><br>
                <input  type="submit" class="submit"><br>
          	 </form>
                <%!
                	int password;
                	int confirmPassword;
                %>
                <%
                String email=request.getParameter("email");
                String pass=request.getParameter("password");
                String confirm=request.getParameter("confirm");
                if(email!=null)
                {
                	password=Integer.parseInt(pass);
                	confirmPassword=Integer.parseInt(confirm);
	                String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
	            	String update ="update bank_customer_details set Pin=? where EmailId=?";
	            	Class.forName("com.mysql.cj.jdbc.Driver");
	        		Connection connection=DriverManager.getConnection(url);
	        		PreparedStatement ps = connection.prepareStatement(update);
	        		ps.setInt(1, password);
	        		ps.setString(2, email);
	        		int res=ps.executeUpdate();
	        		if(res>0){%>
	        			<h3 id="result">Password Reseted</h3>
                		<a href="./customerLogin.html"><p id="link">Click here for login?</p></a>
	        		<%}
	        		else{ %>
	        			<h3 id="result">Password Rested Failed</h3>
	        		<%}
                }
                %>  
        </div>
    </div>
</body>
</html>