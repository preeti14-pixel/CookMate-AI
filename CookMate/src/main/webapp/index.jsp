<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String userName = (String)session.getAttribute("userName");
String admin = (String)session.getAttribute("admin");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CookMate AI</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    height:100vh;
    overflow:hidden;
    font-family:Arial;
    background:radial-gradient(circle at top,#1f1f1f,#0a0a0a);
    display:flex;
    justify-content:center;
    align-items:center;
    position:relative;
}

.topMenu{
    position:absolute;
    top:20px;
    right:30px;
    z-index:10;
    color:white;
    font-size:18px;
    font-weight:bold;
}

.topMenu a{
    color:#ffcc80;
    text-decoration:none;
    margin-left:10px;
}

.topMenu a:hover{
    color:#ffd54f;
}

.particle{
    position:absolute;
    width:15px;
    height:15px;
    background:orange;
    border-radius:50%;
    box-shadow:0px 0px 15px orange;
    animation:particles 5s linear infinite;
}

.particle:nth-child(1){
    left:10%;
    animation-duration:6s;
}

.particle:nth-child(2){
    left:25%;
    animation-duration:10s;
}

.particle:nth-child(3){
    left:40%;
    animation-duration:8s;
}

.particle:nth-child(4){
    left:60%;
    animation-duration:12s;
}

.particle:nth-child(5){
    left:80%;
    animation-duration:9s;
}

.particle:nth-child(6){
    left:92%;
    animation-duration:15s;
}

@keyframes particles{
    0%{
        transform:translateY(100vh) scale(0);
        opacity:0;
    }

    50%{
        opacity:1;
    }

    100%{
        transform:translateY(-120vh) scale(1.5);
        opacity:0;
    }
}

.container{
    position:relative;
    z-index:1;
    text-align:center;
}

.logo{
    width:250px;
    height:250px;
    border-radius:50%;
    object-fit:cover;
    box-shadow:0px 0px 35px orange;
}

.title{
    margin-top:25px;
    font-size:60px;
    font-weight:bold;
    color:#ff9800;
    letter-spacing:3px;
}

.quote1{
    margin-top:25px;
    font-size:26px;
    color:white;
    font-style:italic;
}

.quote2{
    margin-top:15px;
    font-size:22px;
    color:#ffcc80;
}

.startBtn{
    display:inline-block;
    margin-top:45px;
    padding:16px 45px;
    background:linear-gradient(to right,#ff9800,#ff5722);
    color:white;
    text-decoration:none;
    border-radius:12px;
    font-size:22px;
    transition:0.3s;
}

.startBtn:hover{
    transform:scale(1.08);
    box-shadow:0px 0px 20px orange;
}

.adminBtn{
    margin-left:15px;
    background:linear-gradient(to right,#7b1fa2,#512da8);
}
</style>
</head>

<body>

<div class="topMenu">

<%
if(userName != null){
%>

👋 Welcome, <%= userName %> |
<a href="${pageContext.request.contextPath}/logout">Logout</a>

<%
}else if(admin != null){
%>

🔐 Admin |
<a href="${pageContext.request.contextPath}/adminLogout">Admin Logout</a>

<%
}else{
%>

<a href="login.jsp">User Login</a> |
<a href="adminLogin.jsp">Admin Login</a>

<%
}
%>

</div>

<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>

<div class="container">

    <img src="images/logo.png"
         alt="CookMate Logo"
         class="logo">

    <div class="title">
        CookMate AI
    </div>

    <div class="quote1">
        "Transforming Cooking Through Artificial Intelligence"
    </div>

    <div class="quote2">
        Smart Recipes • Intelligent Cooking • AI Culinary Innovation
    </div>

<%
if(userName != null){
%>

<a href="recipe.jsp"
   class="startBtn">

Start Exploring

</a>

<%
}else if(admin != null){
%>

<a href="adminDashboard.jsp"
   class="startBtn adminBtn">

Go to Admin Dashboard

</a>

<%
}
%>

</div>

</body>
</html>