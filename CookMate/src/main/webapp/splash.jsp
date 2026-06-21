<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CookMate AI Loading</title>

<meta http-equiv="refresh" content="3;url=index.jsp">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    height:100vh;
    font-family:Arial, sans-serif;
    background:radial-gradient(circle at top,#1e293b,#020617);
    display:flex;
    justify-content:center;
    align-items:center;
    overflow:hidden;
    color:white;
}

.splashBox{
    text-align:center;
    animation:fadeIn 1s ease;
}

.logo{
    width:180px;
    height:180px;
    border-radius:50%;
    border:5px solid #ff9800;
    background:white;
    box-shadow:0px 0px 35px rgba(255,152,0,0.9);
    animation:pulse 1.6s infinite;
}

.title{
    margin-top:28px;
    font-size:54px;
    font-weight:bold;
    color:#ffd54f;
    letter-spacing:2px;
}

.subtitle{
    margin-top:14px;
    font-size:22px;
    color:#e5e7eb;
}

.loader{
    margin:35px auto 0;
    width:70px;
    height:70px;
    border-radius:50%;
    border:7px solid rgba(255,255,255,0.2);
    border-top:7px solid #ff9800;
    animation:spin 1s linear infinite;
}

.loadingText{
    margin-top:22px;
    font-size:20px;
    color:#ffcc80;
    font-weight:bold;
}

@keyframes pulse{
    0%{
        transform:scale(1);
        box-shadow:0px 0px 25px rgba(255,152,0,0.7);
    }

    50%{
        transform:scale(1.08);
        box-shadow:0px 0px 50px rgba(255,152,0,1);
    }

    100%{
        transform:scale(1);
        box-shadow:0px 0px 25px rgba(255,152,0,0.7);
    }
}

@keyframes spin{
    100%{
        transform:rotate(360deg);
    }
}

@keyframes fadeIn{
    from{
        opacity:0;
        transform:translateY(30px);
    }

    to{
        opacity:1;
        transform:translateY(0);
    }
}

.particle{
    position:absolute;
    width:14px;
    height:14px;
    border-radius:50%;
    background:#ff9800;
    box-shadow:0px 0px 15px #ff9800;
    animation:float 6s infinite linear;
}

.particle:nth-child(1){left:10%; animation-delay:0s;}
.particle:nth-child(2){left:25%; animation-delay:1s;}
.particle:nth-child(3){left:45%; animation-delay:2s;}
.particle:nth-child(4){left:65%; animation-delay:3s;}
.particle:nth-child(5){left:85%; animation-delay:4s;}

@keyframes float{
    0%{
        bottom:-40px;
        opacity:0;
        transform:scale(0);
    }

    50%{
        opacity:1;
    }

    100%{
        bottom:110%;
        opacity:0;
        transform:scale(1.6);
    }
}
</style>
</head>

<body>

<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>

<div class="splashBox">

<img src="images/logo.png"
     class="logo">

<div class="title">
CookMate AI
</div>

<div class="subtitle">
Intelligent Recipe Recommendation and Smart Cooking Assistant
</div>

<div class="loader"></div>

<div class="loadingText">
Loading Smart Cooking Experience...
</div>

</div>

</body>
</html>