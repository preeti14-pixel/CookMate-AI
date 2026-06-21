<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Login</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    min-height:100vh;
    font-family:Arial, sans-serif;
    background:linear-gradient(135deg,#020617,#111827,#1e293b);
    display:flex;
    justify-content:center;
    align-items:center;
    overflow:hidden;
}

.foodIcon{
    position:absolute;
    font-size:42px;
    opacity:0.18;
    animation:floatFood 8s infinite ease-in-out;
}

.foodIcon:nth-child(1){ top:10%; left:8%; animation-delay:0s; }
.foodIcon:nth-child(2){ top:20%; right:12%; animation-delay:1s; }
.foodIcon:nth-child(3){ bottom:15%; left:15%; animation-delay:2s; }
.foodIcon:nth-child(4){ bottom:12%; right:18%; animation-delay:3s; }
.foodIcon:nth-child(5){ top:55%; left:5%; animation-delay:4s; }
.foodIcon:nth-child(6){ top:60%; right:6%; animation-delay:5s; }

@keyframes floatFood{
    0%,100%{
        transform:translateY(0px) rotate(0deg);
    }
    50%{
        transform:translateY(-35px) rotate(12deg);
    }
}

.loginBox{
    width:460px;
    padding:45px;
    border-radius:32px;
    background:rgba(255,255,255,0.09);
    backdrop-filter:blur(18px);
    border:1px solid rgba(255,255,255,0.18);
    box-shadow:0px 0px 45px rgba(0,0,0,0.55);
    text-align:center;
    position:relative;
    z-index:2;
    animation:slideUp 0.9s ease;
}

@keyframes slideUp{
    from{
        opacity:0;
        transform:translateY(60px);
    }
    to{
        opacity:1;
        transform:translateY(0px);
    }
}

.logo{
    width:125px;
    height:125px;
    border-radius:50%;
    border:4px solid #ff9800;
    background:white;
    box-shadow:0px 0px 28px rgba(255,152,0,0.9);
    margin-bottom:20px;
}

.heading{
    color:#ffd54f;
    font-size:42px;
    margin-bottom:10px;
    text-shadow:0px 0px 15px black;
}

.subText{
    color:#e5e7eb;
    font-size:18px;
    margin-bottom:32px;
}

.formGroup{
    margin-bottom:24px;
    text-align:left;
}

.formGroup label{
    display:block;
    color:#ffd54f;
    font-size:19px;
    font-weight:bold;
    margin-bottom:10px;
}

.inputWrap{
    position:relative;
}

.inputWrap span{
    position:absolute;
    left:16px;
    top:50%;
    transform:translateY(-50%);
    font-size:22px;
}

.inputWrap input{
    width:100%;
    padding:17px 17px 17px 52px;
    border:none;
    border-radius:17px;
    font-size:17px;
    outline:none;
    background:rgba(255,255,255,0.92);
    color:#111;
    transition:0.3s;
}

.inputWrap input:focus{
    box-shadow:0px 0px 18px rgba(255,213,79,0.75);
    transform:scale(1.02);
}

.loginBtn{
    width:100%;
    padding:18px;
    border:none;
    border-radius:18px;
    background:linear-gradient(135deg,#ff9800,#ff1744);
    color:white;
    font-size:24px;
    font-weight:bold;
    cursor:pointer;
    margin-top:8px;
    transition:0.3s;
}

.loginBtn:hover{
    transform:scale(1.04);
    box-shadow:0px 0px 25px rgba(255,87,34,0.75);
}

.links{
    margin-top:25px;
    color:white;
    font-size:17px;
    line-height:32px;
}

.links a{
    color:#ffd54f;
    text-decoration:none;
    font-weight:bold;
}

.links a:hover{
    text-decoration:underline;
}

.homeBtn{
    position:absolute;
    top:25px;
    left:30px;
    text-decoration:none;
    color:white;
    padding:14px 24px;
    border-radius:18px;
    background:rgba(255,255,255,0.09);
    border:1px solid rgba(255,255,255,0.15);
    font-weight:bold;
    z-index:5;
    transition:0.3s;
}

.homeBtn:hover{
    transform:scale(1.05);
    background:rgba(255,255,255,0.16);
}
</style>
</head>

<body>

<a href="index.jsp" class="homeBtn">
← Home
</a>

<div class="foodIcon">🍕</div>
<div class="foodIcon">🍔</div>
<div class="foodIcon">🍝</div>
<div class="foodIcon">🍩</div>
<div class="foodIcon">🥗</div>
<div class="foodIcon">🍲</div>

<div class="loginBox">

<img src="images/logo.png"
     class="logo">

<div class="heading">
🔐 User Login
</div>

<div class="subText">
Welcome back to CookMate AI
</div>

<form action="${pageContext.request.contextPath}/login"
      method="post">

<div class="formGroup">
<label>📧 Email ID</label>

<div class="inputWrap">
<span>📧</span>
<input type="email"
       name="email"
       placeholder="Enter your email"
       required>
</div>

</div>

<div class="formGroup">
<label>🔒 Password</label>

<div class="inputWrap">
<span>🔒</span>
<input type="password"
       name="password"
       placeholder="Enter your password"
       required>
</div>

</div>

<button type="submit"
        class="loginBtn">
Login
</button>

</form>

<div class="links">

Don't have an account?
<a href="register.jsp">Register Here</a>

<br>

<a href="forgotPassword.jsp">
Forgot Password?
</a>

</div>

</div>

</body>
</html>