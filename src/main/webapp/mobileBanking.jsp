<%@page import="java.time.LocalDate"%>
<%@page import="java.time.LocalTime"%>
<%@page import="java.sql.Date"%>
<%@page import="java.sql.Time"%>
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
<title>Mobile Transaction</title>
<link rel="stylesheet" href="./mobileBanking.css">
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
            <h1 id="label">Credit Amount</h1>
            <form>
            	<input type="text" placeholder="Enter Mobile Number" name="mobile">
                <input type="text" placeholder="Enter Amount" name="amount"><br>
                <input type="text" placeholder="Re-Enter Amount" name="reamount"><br>
                <input type="submit" id="submit" value="Credit">
              </form> 
              <%! double amount;
                	double reAmount;
                	long mbNo; %>
                <% 	
                	String sAmount=request.getParameter("amount");
                	String sReAmount=request.getParameter("reamount");
                	String sMbNo = request.getParameter("mobile");
                	if(sAmount!=null){
                		amount=Double.parseDouble(sAmount);
                   		reAmount=Double.parseDouble(sReAmount);
                   		mbNo=Long.parseLong(sMbNo);
		                if(amount==reAmount){
		                	String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
		                	String select ="select * from bank_customer_details where Mobile_Number=?";
		               		String update="update bank_customer_details set Amount=? where Mobile_Number=?";
		               		String insert="insert into transaction (transaction_type, transaction_date, transaction_time, balance, transaction_amount, account_number) values (?,?,?,?,?,?)";
		                	session=request.getSession();
		            		long acNo=(long) session.getAttribute("acNo");
		            		long uMbNo=(long) session.getAttribute("mbNo");
		                	Class.forName("com.mysql.cj.jdbc.Driver");
		        			Connection connection=DriverManager.getConnection(url);
		        			PreparedStatement ps = connection.prepareStatement(select);
		        			ps.setLong(1,mbNo);
		        			ResultSet rs=ps.executeQuery();
		        			if(rs.next()) {
		        					String name = rs.getString("Name");
		        					long otherAcNo=rs.getLong("Account_Number");%>
		        					<p>Account Holder Name: <%= name %> </p>
		        					<%		        					
		        					double otheracBalance= rs.getDouble("Amount");
		        					double othernewBalance = otheracBalance+amount;
		        					PreparedStatement ps1 = connection.prepareStatement(update);
		        					ps1.setDouble(1, othernewBalance);
			        				ps1.setLong(2,mbNo);
		        					int res=ps1.executeUpdate();
		        					if(res>0){
		        						PreparedStatement ps2 = connection.prepareStatement(insert);
		        						ps2.setString(1, "Credit");
		        						ps2.setDate(2, Date.valueOf(LocalDate.now()));
		        						ps2.setTime(3, Time.valueOf(LocalTime.now()));
		        						ps2.setDouble(4, othernewBalance);
		        						ps2.setDouble(5, amount);
		        						ps2.setLong(6, otherAcNo);
		        						int result=ps2.executeUpdate();
		        						if(result>0){
		        							PreparedStatement ps3 = connection.prepareStatement(select);
		        							ps3.setLong(1, uMbNo);
		        							ResultSet rs1 = ps3.executeQuery();
		        							if(rs1.next()){
		        								double acBalance= rs1.getDouble("Amount");
		    		        					double newBalance = acBalance-amount;
		    		        					PreparedStatement ps4 = connection.prepareStatement(update);
		    		        					ps4.setDouble(1, newBalance);
		    			        				ps4.setLong(2,uMbNo);
		    		        					int res1=ps4.executeUpdate();
		    		        					if(res1>0){
		    		        						PreparedStatement ps5 = connection.prepareStatement(insert);
		    		        						ps5.setString(1, "Debit");
		    		        						ps5.setDate(2, Date.valueOf(LocalDate.now()));
		    		        						ps5.setTime(3, Time.valueOf(LocalTime.now()));
		    		        						ps5.setDouble(4, newBalance);
		    		        						ps5.setDouble(5, amount);
		    		        						ps5.setLong(6, acNo);
		    		        						int result1=ps5.executeUpdate();
		    		        						if(result1>0){%>
		    		        							<p><%= amount%> Credited to: <%= otherAcNo %></p>
		    		        						<%}
		        							}
		        						}
		        					}
		        				}
		        			}
		              	}
		        	else{%>
		        		<p> Enter Correct Amount </p>
		        	<%}
	              }%>  
        </div> 
        <a href="./customerUI.html"><button>Home</button></a>   
    </div>
</body>
</html>