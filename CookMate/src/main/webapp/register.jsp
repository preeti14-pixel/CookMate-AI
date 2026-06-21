<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Account</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    min-height:100vh;

    font-family:Arial,sans-serif;

    background:
    linear-gradient(135deg,
    #0f172a,
    #1e293b,
    #312e81);

    overflow:hidden;

    display:flex;

    justify-content:center;

    align-items:center;
}

/* Animated Circles */

.circle{
    position:absolute;

    border-radius:50%;

    background:
    rgba(255,255,255,0.08);

    animation:move 8s infinite alternate;
}

.circle1{
    width:300px;
    height:300px;

    top:-80px;
    left:-80px;
}

.circle2{
    width:250px;
    height:250px;

    bottom:-70px;
    right:-60px;
}

.circle3{
    width:180px;
    height:180px;

    top:50%;
    left:10%;
}

@keyframes move{

    0%{
        transform:translateY(0px);
    }

    100%{
        transform:translateY(40px);
    }
}

/* Main Register Card */

.registerCard{

    width:520px;

    padding:42px;

    border-radius:35px;

    background:
    rgba(255,255,255,0.08);

    backdrop-filter:blur(18px);

    border:
    1px solid rgba(255,255,255,0.12);

    box-shadow:
    0px 0px 45px rgba(0,0,0,0.5);

    position:relative;

    z-index:5;
}

/* Top Logo */

.logoBox{

    text-align:center;

    margin-bottom:25px;
}

.logoBox img{

    width:110px;

    height:110px;

    border-radius:50%;

    border:4px solid #38bdf8;

    background:white;

    box-shadow:
    0px 0px 30px rgba(56,189,248,0.8);
}

.logoBox h1{

    color:white;

    margin-top:18px;

    font-size:38px;
}

.logoBox p{

    margin-top:8px;

    color:#cbd5e1;

    font-size:17px;
}

/* Form */

.formGroup{

    margin-bottom:22px;
}

.formGroup label{

    display:block;

    color:#e0e7ff;

    font-size:17px;

    font-weight:bold;

    margin-bottom:10px;
}

.formGroup input{

    width:100%;

    padding:17px;

    border:none;

    outline:none;

    border-radius:16px;

    background:
    rgba(255,255,255,0.9);

    font-size:16px;

    transition:0.3s;
}

.formGroup input:focus{

    transform:scale(1.02);

    box-shadow:
    0px 0px 18px rgba(56,189,248,0.7);
}

/* Register Button */

.registerBtn{

    width:100%;

    padding:18px;

    border:none;

    border-radius:18px;

    background:
    linear-gradient(135deg,
    #0ea5e9,
    #8b5cf6);

    color:white;

    font-size:22px;

    font-weight:bold;

    cursor:pointer;

    margin-top:10px;

    transition:0.3s;
}

.registerBtn:hover{

    transform:scale(1.03);

    box-shadow:
    0px 0px 24px rgba(139,92,246,0.7);
}

/* Bottom Links */

.bottomText{

    text-align:center;

    margin-top:25px;

    color:white;

    font-size:17px;
}

.bottomText a{

    color:#38bdf8;

    text-decoration:none;

    font-weight:bold;
}

.bottomText a:hover{

    text-decoration:underline;
}

/* Home Button */

.homeBtn{

    position:absolute;

    top:25px;

    left:25px;

    text-decoration:none;

    color:white;

    padding:14px 24px;

    border-radius:18px;

    background:
    rgba(255,255,255,0.08);

    border:
    1px solid rgba(255,255,255,0.12);

    font-weight:bold;

    transition:0.3s;
}

.homeBtn:hover{

    transform:scale(1.05);
}

</style>
</head>

<body>

<a href="index.jsp"
   class="homeBtn">

← Home

</a>

<div class="circle circle1"></div>
<div class="circle circle2"></div>
<div class="circle circle3"></div>

<div class="registerCard">

<div class="logoBox">

<img src="images/logo.png">

<h1>Create Account</h1>

<p>
Join CookMate AI Today
</p>

</div>

<form action="${pageContext.request.contextPath}/register"
      method="post">

<div class="formGroup">

<label>👤 Full Name</label>

<input type="text"
       name="name"
       placeholder="Enter full name"
       required>

</div>

<div class="formGroup">

<label>📱 Mobile Number</label>

<input type="text"
       name="mobile"
       placeholder="Enter mobile number"
       required>

</div>

<div class="formGroup">

<label>📧 Email Address</label>

<input type="email"
       name="email"
       placeholder="Enter email"
       required>

</div>

<div class="formGroup">

<label>🔒 Password</label>

<input type="password"
       name="password"
       placeholder="Create password"
       required>

</div>

<button type="submit"
        class="registerBtn">

Create Account

</button>

</form>

<div class="bottomText">

Already have an account?

<a href="login.jsp">

Login Here

</a>

</div>

</div>

</body>
</html>