<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    height:100vh;

    font-family:Arial;

    background:
    linear-gradient(rgba(0,0,0,0.7),
    rgba(0,0,0,0.7)),

    url("images/ai.png");

    background-size:cover;

    background-position:center;

    display:flex;

    justify-content:center;

    align-items:center;
}

.loginBox{

    width:450px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(12px);

    padding:40px;

    border-radius:30px;

    box-shadow:0px 0px 30px rgba(0,0,0,0.5);

    text-align:center;
}

.logo{

    width:120px;

    height:120px;

    border-radius:50%;

    border:4px solid orange;

    box-shadow:0px 0px 20px orange;

    margin-bottom:20px;
}

.heading{

    color:#ffd54f;

    font-size:42px;

    margin-bottom:35px;

    text-shadow:0px 0px 12px black;
}

.inputBox{

    margin-bottom:25px;

    text-align:left;
}

.inputBox label{

    display:block;

    color:#ffd54f;

    font-size:20px;

    font-weight:bold;

    margin-bottom:10px;
}

.inputBox input{

    width:100%;

    padding:16px;

    border:none;

    border-radius:16px;

    font-size:18px;

    outline:none;
}

.loginBtn{

    width:100%;

    padding:18px;

    border:none;

    border-radius:18px;

    background:
    linear-gradient(135deg,
    #ff9800,
    #ff5722);

    color:white;

    font-size:24px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.loginBtn:hover{

    transform:scale(1.03);

    box-shadow:0px 0px 20px orange;
}

.error{

    color:#ff5252;

    margin-bottom:20px;

    font-size:18px;

    font-weight:bold;
}

.homeLink{

    margin-top:25px;

    color:white;

    font-size:18px;
}

.homeLink a{

    color:#ffd54f;

    text-decoration:none;

    font-weight:bold;
}

</style>

</head>

<body>

<div class="loginBox">

<img src="images/logo.png"
     class="logo">

<div class="heading">

🔐 Admin Login

</div>

<%
String error =
(String)request.getAttribute("error");

if(error != null){
%>

<div class="error">

<%= error %>

</div>

<%
}
%>

<form action="${pageContext.request.contextPath}/adminLogin"
      method="post">

<div class="inputBox">

<label>

👤 Admin Username

</label>

<input type="text"
       name="username"
       required>

</div>

<div class="inputBox">

<label>

🔑 Admin Password

</label>

<input type="password"
       name="password"
       required>

</div>

<button type="submit"
        class="loginBtn">

Login

</button>

</form>

<div class="homeLink">

<a href="index.jsp">

🏠 Back To Home

</a>

</div>

</div>

</body>
</html>