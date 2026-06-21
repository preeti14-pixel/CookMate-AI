<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Users List</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:Arial;

    min-height:100vh;

    background:
    linear-gradient(rgba(0,0,0,0.72),
    rgba(0,0,0,0.72)),

    url("https://images.unsplash.com/photo-1495521821757-a1efb6729352");

    background-size:cover;

    background-position:center;

    background-attachment:fixed;

    padding:40px;
}

.heading{

    text-align:center;

    color:#ffd54f;

    font-size:52px;

    margin-bottom:40px;

    text-shadow:0px 0px 15px black;
}

.topButtons{

    display:flex;

    justify-content:center;

    gap:20px;

    margin-bottom:35px;

    flex-wrap:wrap;
}

.topBtn{

    padding:16px 28px;

    border-radius:18px;

    text-decoration:none;

    color:white;

    font-size:20px;

    font-weight:bold;

    transition:0.3s;
}

.topBtn:hover{

    transform:scale(1.05);
}

.dashboardBtn{

    background:
    linear-gradient(135deg,
    #00c853,
    #64dd17);
}

.homeBtn{

    background:
    linear-gradient(135deg,
    #2196f3,
    #21cbf3);
}

.tableContainer{

    width:1200px;

    margin:auto;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(12px);

    padding:30px;

    border-radius:30px;

    box-shadow:0px 0px 30px rgba(0,0,0,0.5);

    overflow:auto;
}

table{

    width:100%;

    border-collapse:collapse;
}

th{

    background:
    linear-gradient(135deg,
    #ff9800,
    #ff5722);

    color:white;

    padding:18px;

    font-size:22px;
}

td{

    background:rgba(255,255,255,0.08);

    color:white;

    padding:18px;

    text-align:center;

    font-size:18px;

    border-bottom:1px solid rgba(255,255,255,0.15);
}

tr:hover td{

    background:rgba(255,255,255,0.16);
}

.deleteBtn{

    display:inline-block;

    padding:12px 20px;

    border-radius:14px;

    text-decoration:none;

    color:white;

    font-size:16px;

    font-weight:bold;

    background:
    linear-gradient(135deg,
    #ff1744,
    #d50000);

    transition:0.3s;
}

.deleteBtn:hover{

    transform:scale(1.05);
}

.empty{

    text-align:center;

    color:white;

    font-size:34px;

    margin-top:80px;
}

</style>

</head>

<body>

<div class="heading">

👥 Registered Users

</div>

<div class="topButtons">

<a href="adminDashboard.jsp"
class="topBtn dashboardBtn">

🔐 Dashboard

</a>

<a href="index.jsp"
class="topBtn homeBtn">

🏠 Home

</a>

</div>

<div class="tableContainer">

<table>

<tr>

<th>ID</th>
<th>Name</th>
<th>Mobile</th>
<th>Email</th>
<th>Created At</th>
<th>Action</th>

</tr>

<%

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    con =
    DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/cookmate",
    "root",
    "****"
    );

    String sql =
    "SELECT * FROM users ORDER BY id DESC";

    ps =
    con.prepareStatement(sql);

    rs =
    ps.executeQuery();

    boolean hasData = false;

    while(rs.next()){

        hasData = true;
%>

<tr>

<td>

<%= rs.getInt("id") %>

</td>

<td>

<%= rs.getString("name") %>

</td>

<td>

<%= rs.getString("mobile") %>

</td>

<td>

<%= rs.getString("email") %>

</td>

<td>

<%= rs.getTimestamp("created_at") %>

</td>

<td>

<a href="${pageContext.request.contextPath}/deleteUser?id=<%= rs.getInt("id") %>"
   class="deleteBtn"
   onclick="return confirm('Delete this user?');">

🗑 Delete

</a>

</td>

</tr>

<%
    }

    if(!hasData){
%>

</table>

<div class="empty">

No Users Registered

</div>

<%
    }

}catch(Exception e){

    e.printStackTrace();

}finally{

    try{

        if(rs != null)
            rs.close();

        if(ps != null)
            ps.close();

        if(con != null)
            con.close();

    }catch(Exception e){

        e.printStackTrace();
    }
}
%>

</div>

</body>
</html>