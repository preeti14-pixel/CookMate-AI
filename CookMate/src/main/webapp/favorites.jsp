<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Favorite Recipes</title>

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
    linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
    url("https://images.unsplash.com/photo-1495521821757-a1efb6729352");
    background-size:cover;
    background-position:center;
    background-attachment:fixed;
    padding:40px;
}

.heading{
    text-align:center;
    font-size:50px;
    color:#ffd54f;
    margin-bottom:30px;
    text-shadow:0px 0px 10px black;
}

.topActions{
    width:100%;
    display:flex;
    justify-content:center;
    align-items:center;
    gap:20px;
    margin-bottom:35px;
}

.searchBox form{
    width:650px;
    display:flex;
    gap:15px;
}

.searchBox input{
    flex:1;
    padding:18px;
    border:none;
    border-radius:16px;
    font-size:18px;
    outline:none;
    background:white;
    box-shadow:0px 0px 12px rgba(0,0,0,0.25);
}

.searchBox button{
    padding:18px 28px;
    border:none;
    border-radius:16px;
    font-size:18px;
    font-weight:bold;
    cursor:pointer;
    color:white;
    background:linear-gradient(135deg,#ff9800,#ff5722);
    transition:0.3s;
}

.searchBox button:hover{
    transform:scale(1.05);
}

.clearBtn{
    padding:18px 28px;
    border-radius:16px;
    text-decoration:none;
    color:white;
    font-size:18px;
    font-weight:bold;
    background:linear-gradient(135deg,#ff1744,#d50000);
    transition:0.3s;
}

.clearBtn:hover{
    transform:scale(1.05);
}

.container{
    width:1100px;
    margin:auto;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(320px,1fr));
    gap:30px;
}

.recipeCard{
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(10px);
    border-radius:25px;
    padding:25px;
    box-shadow:0px 0px 20px rgba(0,0,0,0.4);
    transition:0.3s;
}

.recipeCard:hover{
    transform:translateY(-8px);
}

.recipeName{
    font-size:32px;
    color:#ffcc00;
    font-weight:bold;
    margin-bottom:18px;
}

.info{
    color:white;
    font-size:18px;
    margin-bottom:12px;
    line-height:30px;
}

.recipeContent{
    margin-top:18px;
    background:#fff8dc;
    border-radius:18px;
    padding:18px;
    max-height:250px;
    overflow-y:auto;
    white-space:pre-wrap;
    line-height:30px;
    color:#222;
}

.buttonArea{
    margin-top:22px;
    display:flex;
    justify-content:space-between;
    gap:15px;
}

.deleteBtn{
    flex:1;
    text-align:center;
    padding:14px;
    border-radius:14px;
    background:linear-gradient(135deg,#ff416c,#ff4b2b);
    color:white;
    text-decoration:none;
    font-size:18px;
    font-weight:bold;
    transition:0.3s;
}

.deleteBtn:hover{
    transform:scale(1.05);
}

.homeBtn{
    flex:1;
    text-align:center;
    padding:14px;
    border-radius:14px;
    background:linear-gradient(135deg,#2196f3,#21cbf3);
    color:white;
    text-decoration:none;
    font-size:18px;
    font-weight:bold;
    transition:0.3s;
}

.homeBtn:hover{
    transform:scale(1.05);
}

.empty{
    text-align:center;
    color:white;
    font-size:35px;
    margin-top:80px;
}

.bottomHome{
    display:inline-block;
    margin-top:40px;
    background:linear-gradient(135deg,#00c853,#64dd17);
    color:white;
    padding:15px 32px;
    border-radius:16px;
    text-decoration:none;
    font-size:20px;
    font-weight:bold;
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
❤ Favorite Recipes
</div>

<div class="topActions">

    <div class="searchBox">

        <form method="get" action="favorites.jsp">

            <input type="text"
                   name="search"
                   placeholder="Search favorite recipe..."
                   value="<%= request.getParameter("search") == null ? "" : request.getParameter("search") %>">

            <button type="submit">
                🔍 Search
            </button>

        </form>

    </div>

    <a href="${pageContext.request.contextPath}/clearFavorites"
       class="clearBtn"
       onclick="return confirm('Delete all favorite recipes?');">

       🧹 Clear All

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

    String search = request.getParameter("search");

    if(search != null && !search.trim().isEmpty()){

        String sql =
                "SELECT * FROM favorite_recipes " +
                "WHERE recipe_name LIKE ? " +
                "ORDER BY id DESC";

        ps = con.prepareStatement(sql);

        ps.setString(1, "%" + search + "%");

    }else{

        String sql =
                "SELECT * FROM favorite_recipes " +
                "ORDER BY id DESC";

        ps = con.prepareStatement(sql);
    }

    rs = ps.executeQuery();

    boolean hasData = false;

    while(rs.next()){

        hasData = true;
%>

<div class="recipeCard">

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

        <b>Saved At:</b>
        <%= rs.getTimestamp("saved_at") %>

    </div>

    <div class="recipeContent">
        <%= rs.getString("recipe_content") %>
    </div>

    <div class="buttonArea">

        <a href="${pageContext.request.contextPath}/deleteFavorite?id=<%= rs.getInt("id") %>"
           class="deleteBtn"
           onclick="return confirm('Delete this recipe?');">

           🗑 Delete

        </a>

        <a href="index.jsp"
           class="homeBtn">

           🏠 Home

        </a>

    </div>

</div>

<%
    }

    if(!hasData){
%>

<div class="empty">
    No Favorite Recipes Found 🍲
</div>

<%
    }

}catch(Exception e){

    e.printStackTrace();

}finally{

    try{

        if(rs != null){
            rs.close();
        }

        if(ps != null){
            ps.close();
        }

        if(con != null){
            con.close();
        }

    }catch(Exception e){
        e.printStackTrace();
    }
}
%>

</div>

<center>

    <a href="recipe.jsp"
       class="bottomHome">

       Back to Recipe Page

    </a>

</center>

</body>
</html>