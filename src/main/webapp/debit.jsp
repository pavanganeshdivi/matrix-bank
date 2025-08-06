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
<title>Debit</title>
 <link rel="stylesheet" href="./debit.css">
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
            <h1 id="label">Debit Amount</h1>
            <form>
                <input type="text" placeholder="Enter Amount" name="amount"><br>
                <input type="text" placeholder="Re-Enter Amount" name="reamount"><br>
                <input type="submit" id="submit" value="Debit">
              </form>   
                <%! double amount;
                	double reAmount;%>
                <% 	
                	String sAmount=request.getParameter("amount");
                	String sReAmount=request.getParameter("reamount");
                	if(sAmount!=null){
                		amount=Double.parseDouble(sAmount);
                   		reAmount=Double.parseDouble(sReAmount);
		                if(amount==reAmount){
		                	String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
		                	String select ="select * from bank_customer_details where account_number=?";
		               		String update="update bank_customer_details set Amount=? where account_number=?";
		               		String insert="insert into transaction (transaction_type, transaction_date, transaction_time, balance, transaction_amount, account_number) values (?,?,?,?,?,?)";
		                	session=request.getSession();
		            		long acNo=(long) session.getAttribute("acNo");
		            		//double acBalance=(double)session.getAttribute("balance");
		            		//double newBalance = acBalance-amount;
		                	Class.forName("com.mysql.cj.jdbc.Driver");
		        			Connection connection=DriverManager.getConnection(url);
		        			PreparedStatement ps = connection.prepareStatement(select);
		        			ps.setLong(1,acNo);
		        			ResultSet rs=ps.executeQuery();
		        			if(rs.next()) { %>
		        				<%double acBalance= rs.getDouble("Amount");
		        					double newBalance = acBalance-amount;
		        					PreparedStatement ps1 = connection.prepareStatement(update);
		        					ps1.setDouble(1, newBalance);
			        				ps1.setLong(2,acNo);
		        					int res=ps1.executeUpdate();
		        					if(res>0){
		        						PreparedStatement ps2 = connection.prepareStatement(insert);
		        						ps2.setString(1, "Debit");
		        						ps2.setDate(2, Date.valueOf(LocalDate.now()));
		        						ps2.setTime(3, Time.valueOf(LocalTime.now()));
		        						ps2.setDouble(4, newBalance);
		        						ps2.setDouble(5, amount);
		        						ps2.setLong(6, acNo);
		        						int result=ps2.executeUpdate();
		        						if(result>0){
		        						%>
		        				<p><%= amount%> Debited Account Balance: <%= newBalance %></p>
		        			<%}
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