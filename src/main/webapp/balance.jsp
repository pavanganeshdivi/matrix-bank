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
<title>Balance</title>
<link rel="stylesheet" href="./balance.css">
</head>
<body>
	<center>
	<div id="container">
        <div id="head">
            <h1 id="bankname">MATRIX BANK</h1>
        </div>
        <div id="scrolling">
            <marquee direction="left">
                Welcome To Matrix Bank
            </marquee>
        </div>
        
        <%
        session=request.getSession();
		long acNo=(long)session.getAttribute("acNo");
		String name=(String) session.getAttribute("name");
		double balance = 0;
		String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
    	String select ="select Amount from bank_customer_details where Account_Number=?";
    	Class.forName("com.mysql.cj.jdbc.Driver");
		Connection connection=DriverManager.getConnection(url);
		PreparedStatement ps = connection.prepareStatement(select);
		ps.setLong(1,acNo);
		ResultSet rs=ps.executeQuery();
		if(rs.next()){
			balance = rs.getDouble("Amount");
		}
		%>
		
        <table>
        <tr><th>Account Number</th></tr>
        </center><tr><td><%= acNo %></td></tr></center>
        <tr><th>Account Holder Name</th></tr>
        <tr><td><%= name %></td></tr>
        <tr><th>Account Balance</th></tr>
        <tr><td><%= balance %></td></tr>
        </table>
      </div>
      </center>
</body>
</html>