<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Statement</title>
<link rel="stylesheet" href="./statements.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.5/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-SgOJa3DmI69IUzQ2PVdRZhwQ+dy64/BUtbMJw1MZ8t5HZApcHrRKUc4W0kG879m7" crossorigin="anonymous">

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
        <div class="table-responsive">
        
        <table border=1 class="table table-hover">
        <thead style=text-align:center>
        <tr><th>Id</th><th>Transaction Type</th><th>Transaction Date</th><th>Transaction Time</th><th>Balance</th><th>Transaction Amount</th><th>AcNo</th></tr>
        </thead>
        <tbody>
        	<%
        	String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
       		String select="SELECT * FROM transaction where account_number=?"; 
        	session=request.getSession();
    		long acNo=(long) session.getAttribute("acNo");
        	Class.forName("com.mysql.cj.jdbc.Driver");
			Connection connection=DriverManager.getConnection(url);
			PreparedStatement ps = connection.prepareStatement(select);
			ps.setLong(1, acNo);
			ResultSet rs =ps.executeQuery();
			while(rs.next()) {%>
			<tr><td><%= rs.getInt(1)%></td>
				<td><%= rs.getString(2)%></td>
				<td><%= rs.getDate(3)%></td>
				<td><%= rs.getTime(4)%></td>
				<td><%= rs.getDouble(5)%></td>
				<td><%= rs.getDouble(6)%></td>
				<td><%= rs.getLong(7)%></tr>	
				<%}%>
		</tbody>
        </table>
        </div>	
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.5/dist/js/bootstrap.bundle.min.js" integrity="sha384-k6d4wzSIapyDyv1kpU366/PK5hCdSbCRGRCMv+eplOQJWyd1fbcAu9OCUj5zNLiq" crossorigin="anonymous"></script>
</body>
</html>