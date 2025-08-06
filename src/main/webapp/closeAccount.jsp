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
<title>Close Account</title>
 <link rel="stylesheet" href="./closeAccount.css">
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
        <% 
        		long acNo=(long)session.getAttribute("acNo");
       			String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
            	String update ="update bank_customer_details set Request=? where Account_Number=?";
            	Class.forName("com.mysql.cj.jdbc.Driver");
        		Connection connection=DriverManager.getConnection(url);
        		PreparedStatement ps = connection.prepareStatement(update);
        		ps.setString(1, "Close");
        		ps.setLong(2, acNo);
        		int res=ps.executeUpdate();
        		if(res>0){%>
        			<h3 id="result">Requested Successful For Close Account</h3>
        		<%}
        		else{ %>
        			<h3 id="result">Requested Failed</h3>
        		<%}
	       %>
        </div>
    </div>
</body>
</html>