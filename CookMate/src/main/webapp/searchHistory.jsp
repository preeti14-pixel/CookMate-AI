<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search History</title>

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
    linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)),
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
    margin-bottom:30px;
    text-shadow:0px 0px 12px black;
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

.clearBtn{
    background:linear-gradient(135deg,#ff1744,#d50000);
}

.recipeBtn{
    background:linear-gradient(135deg,#00c853,#64dd17);
}

.homeBtn{
    background:linear-gradient(135deg,#2196f3,#21cbf3);
}

.container{
    width:1100px;
    margin:auto;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(320px,1fr));
    gap:30px;
}

.card{
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(10px);
    border-radius:28px;
    padding:28px;
    box-shadow:0px 0px 20px rgba(0,0,0,0.4);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-8px);
}

.recipeName{
    font-size:34px;
    color:#ffcc00;
    font-weight:bold;
    margin-bottom:20px;
}

.info{
    color:white;
    font-size:20px;
    line-height:36px;
}

.deleteBtn{
    display:inline-block;
    width:100%;
    margin-top:22px;
    padding:14px;
    border-radius:16px;
    text-decoration:none;
    color:white;
    font-size:18px;
    font-weight:bold;
    text-align:center;
    background:linear-gradient(135deg,#ff416c,#ff4b2b);
    transition:0.3s;
}

.deleteBtn:hover{
    transform:scale(1.05);
}

.empty{
    text-align:center;
    color:white;
    font-size:36px;
    margin-top:100px;
}
</style>
</head>

<body>

<div class="heading">
🔎 Recent Search History
</div>

<div class="topButtons">

    <a href="recipe.jsp" class="topBtn recipeBtn">
        🍲 Search Again
    </a>

    <a href="index.jsp" class="topBtn homeBtn">
        🏠 Home
    </a>

    <a href="${pageContext.request.contextPath}/clearSearchHistory"
       class="topBtn clearBtn"
       onclick="return confirm('Are you sure you want to clear all search history?');">
       🧹 Clear History
    </a>

</div>

<div class="container">

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/cookmate",
            "root",
            "Ammu@2004"
    );

    String sql =
    "SELECT * FROM search_history ORDER BY id DESC";

    ps = con.prepareStatement(sql);
    rs = ps.executeQuery();

    boolean hasData = false;

    while(rs.next()){

        hasData = true;
%>

<div class="card">

    <div class="recipeName">
        <%= rs.getString("recipe_name") %>
    </div>

    <div class="info">

        <b>People Count:</b>
        <%= rs.getInt("people_count") %>

        <br>

        <b>Food Type:</b>
        <%= rs.getString("food_type") %>

        <br>

        <b>Category:</b>
        <%= rs.getString("category") %>

        <br>

        <b>Searched At:</b>
        <%= rs.getTimestamp("searched_at") %>

    </div>

    <a href="${pageContext.request.contextPath}/deleteSearchHistory?id=<%= rs.getInt("id") %>"
       class="deleteBtn"
       onclick="return confirm('Delete this search history item?');">

       🗑 Delete

    </a>

</div>

<%
    }

    if(!hasData){
%>

<div class="empty">
    No Search History Found 🔍
</div>

<%
    }

}catch(Exception e){

    e.printStackTrace();

}finally{

    try{
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(con != null) con.close();
    }catch(Exception e){
        e.printStackTrace();
    }
}
%>

</div>

</body>
</html>