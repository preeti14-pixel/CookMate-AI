<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String admin =
(String)session.getAttribute("admin");

if(admin == null){

    response.sendRedirect("adminLogin.jsp");

    return;
}
%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recipe Feedback</title>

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
    linear-gradient(rgba(0,0,0,0.65),
    rgba(0,0,0,0.65)),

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

.homeBtn{

    background:
    linear-gradient(135deg,
    #2196f3,
    #21cbf3);
}

.recipeBtn{

    background:
    linear-gradient(135deg,
    #00c853,
    #64dd17);
}

.container{

    width:1100px;

    margin:auto;

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(320px,1fr));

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

.rating{

    color:gold;

    font-size:28px;

    margin-bottom:20px;
}

.feedback{

    background:#fff8dc;

    color:#222;

    padding:20px;

    border-radius:18px;

    line-height:34px;

    font-size:18px;

    min-height:120px;
}

.date{

    margin-top:18px;

    color:white;

    font-size:18px;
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

⭐ User Feedback & Ratings

</div>

<div class="topButtons">

<a href="index.jsp"
class="topBtn homeBtn">

🏠 Home

</a>

<a href="recipe.jsp"
class="topBtn recipeBtn">

🍲 Generate Recipe

</a>

</div>

<div class="container">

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
    "SELECT * FROM recipe_feedback " +
    "ORDER BY id DESC";

    ps =
    con.prepareStatement(sql);

    rs =
    ps.executeQuery();

    boolean hasData = false;

    while(rs.next()){

        hasData = true;

        int rating =
        rs.getInt("rating");

        String stars = "";

        for(int i=0;i<rating;i++){

            stars += "⭐";
        }
%>

<div class="card">

<div class="recipeName">

<%= rs.getString("recipe_name") %>

</div>

<div class="rating">

<%= stars %>

</div>

<div class="feedback">

<%= rs.getString("feedback") %>

</div>

<div class="date">

📅
<%= rs.getTimestamp("created_at") %>

</div>

</div>

<%
    }

    if(!hasData){
%>

<div class="empty">

No Feedback Available ⭐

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