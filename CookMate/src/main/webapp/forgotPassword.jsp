<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    min-height:100vh;

    font-family:Arial;

    background:
    linear-gradient(rgba(0,0,0,0.65),
    rgba(0,0,0,0.65)),

    url("https://images.unsplash.com/photo-1495521821757-a1efb6729352");

    background-size:cover;

    background-position:center;

    background-attachment:fixed;

    display:flex;

    justify-content:center;

    align-items:center;

    padding:40px;
}

.forgotBox{

    width:500px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(12px);

    padding:40px;

    border-radius:30px;

    box-shadow:0px 0px 35px rgba(0,0,0,0.5);

    text-align:center;
}

.heading{

    color:#ffd54f;

    font-size:40px;

    margin-bottom:35px;
}

.formGroup{

    margin-bottom:22px;

    text-align:left;
}

.formGroup label{

    display:block;

    color:#ffd54f;

    font-size:20px;

    font-weight:bold;

    margin-bottom:10px;
}

.formGroup input{

    width:100%;

    padding:16px;

    border:none;

    border-radius:16px;

    font-size:18px;

    outline:none;
}

.resetBtn{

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
}

</style>

</head>

<body>

<div class="forgotBox">

<div class="heading">

🔑 Reset Password

</div>

<form action="${pageContext.request.contextPath}/forgotPassword"
      method="post">

<div class="formGroup">

<label>

📧 Email ID

</label>

<input type="email"
       name="email"
       required>

</div>

<div class="formGroup">

<label>

🔒 New Password

</label>

<input type="password"
       name="password"
       required>

</div>

<button type="submit"
        class="resetBtn">

Reset Password

</button>

</form>

</div>

</body>
</html>