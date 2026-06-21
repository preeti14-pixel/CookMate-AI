<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recipe History</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:Arial,sans-serif;

    min-height:100vh;

    background:
    linear-gradient(rgba(0,0,0,0.6),
    rgba(0,0,0,0.6)),
    url("https://images.unsplash.com/photo-1495521821757-a1efb6729352");

    background-size:cover;

    background-position:center;

    background-attachment:fixed;

    padding:40px;
}

.heading{

    text-align:center;

    font-size:52px;

    color:#ffd54f;

    margin-bottom:35px;

    text-shadow:0px 0px 12px black;
}

.container{

    width:1150px;

    margin:auto;

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(340px,1fr));

    gap:30px;
}

.historyCard{

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(12px);

    border-radius:28px;

    padding:25px;

    box-shadow:0px 0px 22px rgba(0,0,0,0.4);

    transition:0.3s;
}

.historyCard:hover{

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

    line-height:32px;

    font-size:18px;
}

.recipeContent{

    margin-top:20px;

    background:#fff8dc;

    padding:18px;

    border-radius:18px;

    max-height:250px;

    overflow-y:auto;

    white-space:pre-wrap;

    line-height:30px;

    color:#222;
}

.bottomButtons{

    margin-top:25px;

    display:flex;

    gap:15px;
}

.homeBtn{

    flex:1;

    text-align:center;

    padding:14px;

    border-radius:15px;

    text-decoration:none;

    color:white;

    font-size:18px;

    font-weight:bold;

    background:
    linear-gradient(135deg,
    #2196f3,
    #21cbf3);

    transition:0.3s;
}

.homeBtn:hover{

    transform:scale(1.05);
}

.recipeBtn{

    flex:1;

    text-align:center;

    padding:14px;

    border-radius:15px;

    text-decoration:none;

    color:white;

    font-size:18px;

    font-weight:bold;

    background:
    linear-gradient(135deg,
    #00c853,
    #64dd17);

    transition:0.3s;
}

.recipeBtn:hover{

    transform:scale(1.05);
}

.empty{

    text-align:center;

    color:white;

    font-size:38px;

    margin-top:100px;
}

::-webkit-scrollbar{

    width:8px;
}

::-webkit-scrollbar-thumb{

    background:#ff9800;

    border-radius:10px;
}

</style>

</head>

<body>

<div class="heading">
📜 Recipe History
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
    "SELECT * FROM recipe_history " +
    "ORDER BY id DESC";

    ps =
    con.prepareStatement(sql);

    rs =
    ps.executeQuery();

    boolean hasData = false;

    while(rs.next()){

        hasData = true;
%>

<div class="historyCard">

<div class="recipeName">

<%= rs.getString("recipe_name") %>

</div>

<div class="info">

<b>Food Type:</b>
<%= rs.getString("food_type") %>

<br>

<b>Category:</b>
<%= rs.getString("category") %>

<br>

<b>Generated At:</b>
<%= rs.getTimestamp("created_at") %>

</div>

<div class="recipeContent">

<%= rs.getString("recipe_content") %>

</div>

<div class="bottomButtons">

<a href="index.jsp"
class="homeBtn">

🏠 Home

</a>

<a href="recipe.jsp"
class="recipeBtn">

🍲 New Recipe

</a>

</div>

</div>

<%
    }

    if(!hasData){
%>

<div class="empty">

No Recipe History Found 🍽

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