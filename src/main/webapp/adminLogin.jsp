<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="org.eclipse.jdt.internal.compiler.ast.IfStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
    <link rel="stylesheet" href="./adminLogin.css">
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
            <h1 id="label">Admin Login</h1>
            <form>
                <input type="email" placeholder="Enter Email" name="email"><br>
                <input type="password" placeholder="Enter Password" name="password"><br>
                <input type="submit" id="submit">
            </form>
            <%!
            	int password;
            %>
            <%
            	String email = request.getParameter("email");
            	String sPassword = request.getParameter("password");
            	if(sPassword!=null){
            		password = Integer.parseInt(sPassword);
		            String url = "jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
		        	String select = "select * from admin_details where Email_Id=? and Password=?";
		        	Class.forName("com.mysql.cj.jdbc.Driver");
		    		Connection connection=DriverManager.getConnection(url);
		    		PreparedStatement ps = connection.prepareStatement(select);
		    		ps.setString(1, email);
		    		ps.setInt(2, password);
		    		ResultSet rs=ps.executeQuery();
		    		if(rs.next()){
		    			RequestDispatcher dispatcher = request.getRequestDispatcher("adminUI.html");
		    			dispatcher.forward(request, response);
		    		}
		    		else{%>
		    			<p id="status">Login Failed</p>
		    		<%}
            	}
            %>
        </div>
    </div>
</body>
</html>