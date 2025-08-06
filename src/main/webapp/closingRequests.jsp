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
<title>All Pending Requests</title>
<link rel="stylesheet" href="./statements.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.5/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-SgOJa3DmI69IUzQ2PVdRZhwQ+dy64/BUtbMJw1MZ8t5HZApcHrRKUc4W0kG879m7" crossorigin="anonymous">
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
        <table border=1 class="table table-hover">
        		<thead style=text-align:center>
				<tr>
					<th>ID</th>
					<th>Name</th>
					<th>Email</th>
					<th>Mobile Number</th>
					<th>Aadhar Number</th>
					<th>Account Number</th>
					<th>IFSC</th>
					<th>Pan Number</th>
					<th>Address</th>
					<th>Balance</th>
					<th>Action</th>
				</tr>
				</thead>
		<tbody>
        <%
		String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
    	String select ="select * from bank_customer_details where Request='Close'";
    	Class.forName("com.mysql.cj.jdbc.Driver");
		Connection connection = DriverManager.getConnection(url);
		PreparedStatement ps = connection.prepareStatement(select);
		ResultSet rs=ps.executeQuery();
		while(rs.next()){
			int id=rs.getInt(1);
			String name=rs.getString(2);
			String email=rs.getString(3);
			long mbNo=rs.getLong(4);
			long aadhar = rs.getLong(5);
			String pan = rs.getString(6);
			long acNo = rs.getLong(7);
			String ifsc = rs.getString(9);
			String address = rs.getString("Address");
			double balance = rs.getDouble("Amount");
			session.setAttribute("pan", pan);
			%>
				<tr>
					<td><%= id %></td>
					<td><%= name %></td>
					<td><%= email%></td>
					<td><%= mbNo%></td>
					<td><%= aadhar%></td>
					<td><%= acNo%></td>
					<td><%= ifsc%></td>
					<td><%= pan%></td>
					<td><%= address%></td>
					<td><%= balance%></td>
					<td>
						<form action="closeaccount">
							<input type="submit" value="Delete" class="btn btn-danger">
						</form>
					</td>
				</tr>
		<%	}
		%>
		</tbody>	
		</table>
      </div>
      </center>
</body>
</html>