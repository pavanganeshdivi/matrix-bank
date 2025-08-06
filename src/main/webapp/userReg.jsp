<%@page import="java.sql.Date"%>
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
<title>User Registration</title>
<link rel="stylesheet" href="./userReg.css">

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
            <h1 id="label">Customer Registration</h1>
            <form>
                <input type="text" placeholder="Enter Name" name="name" required><br>
                <input type="email" placeholder="Enter Email" name="email" required><br>
                <input type="text" placeholder="Enter Mobile Number" name="mbNo" required><br>
                <input type="text" placeholder="Enter Aadhar Number" name="aadhar" required><br>
                <input type="text" placeholder="Enter Pan Number" name="pan" required><br>
                <input type="text" placeholder="Enter DOB" name="dob" required><br>
                <input type="text" placeholder="Enter Address" name="address" required><br>
                <input type="text" placeholder="Enter Amount" name="amount"><br>
                <input type="text" placeholder="Enter Age" name="age"><br>
                <input type="text" placeholder="Enter Gender" name="gender" required><br>
                <input type="submit" id="submit">
            </form>
            <%!
            long mobileNumber;
            long aadharNumber;
            Date dob;
            double amount;
            int age;
            %>
            <% 
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String mbNo=request.getParameter("mbNo");
            String aadhar = request.getParameter("aadhar");
            String date= request.getParameter("dob");
            String pan = request.getParameter("pan");
            String address = request.getParameter("address");
            String amo = request.getParameter("amount");
            String ag = request.getParameter("age");
            String gender = request.getParameter("gender");
            if(name!=null){
            	mobileNumber = Long.parseLong(mbNo);
            	aadharNumber = Long.parseLong(aadhar);
            	dob = Date.valueOf(date);
            	amount = Double.parseDouble(amo);
            	age = Integer.parseInt(ag);
            String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
       		String insert="insert into bank_customer_details (Name, EmailId, Mobile_Number, Aadhar_Number, Pan_Number, Date_Of_Birth, Address, Amount, Age, Gender, Status) values (?,?,?,?,?,?,?,?,?,?,?)";
       		Connection connection=DriverManager.getConnection(url);
       		PreparedStatement ps = connection.prepareStatement(insert);
       		ps.setString(1, name);
       		ps.setString(2, email);
       		ps.setLong(3, mobileNumber);
       		ps.setLong(4, aadharNumber);
       		ps.setString(5, pan);
       		ps.setDate(6, dob);
       		ps.setString(7,address);
       		ps.setDouble(8, amount);
       		ps.setInt(9, age);
       		ps.setString(10, gender);
       		ps.setString(11, "Pending");
       		int result=ps.executeUpdate();
       		if(result>0){%>
       			<p>Registration Successful<p>
       		<%}
       		else{%>
       			<p>Registration Failed<p>
       		<%
       			}
       		}
       		%>
        </div>
    </div>
</body>
</html>