<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String userEmail = (String) session.getAttribute("userEmail");
String userName = (String) session.getAttribute("userName");

if(userEmail == null){
    response.sendRedirect("login.jsp");
    return;
}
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
    min-height:100vh;
    font-family:Arial, sans-serif;
    background:#090d12;
    color:white;
    padding:25px 40px;
}

.topLogo{
    position:absolute;
    top:25px;
    left:35px;
}

.topLogo img{
    width:120px;
    height:120px;
    border-radius:50%;
    border:4px solid #ff9800;
    background:white;
    box-shadow:0px 0px 25px rgba(255,152,0,0.8);
}

.topRight{
    position:absolute;
    top:25px;
    right:35px;
    display:flex;
    gap:14px;
    align-items:center;
    z-index:999;
}

.themeBox{
    width:58px;
    height:58px;
    border-radius:16px;
    border:1px solid rgba(255,255,255,0.25);
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:24px;
    cursor:pointer;
    background:rgba(255,255,255,0.06);
}

.profileMenu{
    position:relative;
}

.profileTrigger{
    height:58px;
    padding:0px 22px;
    border-radius:16px;
    border:1px solid rgba(255,255,255,0.25);
    display:flex;
    align-items:center;
    gap:10px;
    cursor:pointer;
    background:rgba(255,255,255,0.06);
    font-size:18px;
    font-weight:bold;
}

.topProfileImg{
    width:34px;
    height:34px;
    border-radius:50%;
}

.dropdownMenu{
    position:absolute;
    top:68px;
    right:0;
    width:260px;
    background:#15191f;
    border-radius:18px;
    padding:16px;
    display:none;
    flex-direction:column;
    gap:14px;
    box-shadow:0px 0px 25px rgba(0,0,0,0.6);
}

.profileMenu:hover .dropdownMenu{
    display:flex;
}

.dropdownItem{
    font-size:15px;
    color:#ddd;
    word-wrap:break-word;
}

.dropdownLogout{
    text-decoration:none;
    color:white;
    text-align:center;
    padding:13px;
    border-radius:14px;
    background:linear-gradient(135deg,#ff1744,#d50000);
    font-weight:bold;
}

.foodSlider{
    margin:25px auto 10px;
    width:1000px;
    height:380px;
    border-radius:35px;
    overflow:hidden;
    border:1px solid rgba(255,255,255,0.25);
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(10px);
    box-shadow:0px 0px 40px rgba(0,0,0,0.5);
}

.sliderImg{
    width:100%;
    height:100%;
    object-fit:cover;
    transition:0.5s;
}

.dots{
    text-align:center;
    margin-top:12px;
}

.dot{
    display:inline-block;
    width:13px;
    height:13px;
    background:white;
    border-radius:50%;
    margin:0 6px;
    opacity:0.8;
}

.dot.active{
    background:#ff9800;
}

.foodQuote{
    width:fit-content;
    margin:22px auto 35px;
    padding:14px 30px;
    border-radius:30px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(10px);
    color:white;
    font-size:30px;
    font-weight:bold;
    box-shadow:0px 0px 20px rgba(0,0,0,0.35);
}

.formCard{
    width:1050px;
    margin:35px auto 0;
    padding:35px;
    background:rgba(255,255,255,0.08);
    border:1px solid rgba(255,255,255,0.15);
    border-radius:26px;
    box-shadow:0px 0px 35px rgba(0,0,0,0.5);
}

.welcomeBox{
    display:flex;
    align-items:center;
    justify-content:center;
    gap:20px;
    margin-bottom:30px;
}

.welcomeIcon{
    width:82px;
    height:82px;
    border-radius:50%;
    background:linear-gradient(135deg,#ffc107,#ff5722);
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:38px;
}

.welcomeText{
    font-size:32px;
    font-weight:bold;
}

.formGroup{
    margin-bottom:24px;
}

.formGroup label{
    display:block;
    color:#ffc107;
    font-size:22px;
    font-weight:bold;
    margin-bottom:10px;
}

.formGroup input,
.formGroup select{
    width:100%;
    padding:17px;
    border-radius:16px;
    border:none;
    outline:none;
    font-size:18px;
    background:white;
    color:#111;
}

.generateBtn{
    width:100%;
    padding:20px;
    margin-top:10px;
    border:none;
    border-radius:18px;
    background:linear-gradient(135deg,#ffb300,#ff1744);
    color:white;
    font-size:27px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.generateBtn:hover{
    transform:scale(1.02);
    box-shadow:0px 0px 25px rgba(255,87,34,0.7);
}

.loaderContainer{
    display:none;
    margin-top:25px;
    text-align:center;
}

.loader{
    width:65px;
    height:65px;
    border:7px solid rgba(255,255,255,0.2);
    border-top:7px solid #ff9800;
    border-radius:50%;
    animation:spin 1s linear infinite;
    margin:auto;
}

.loaderText{
    margin-top:18px;
    color:#ffd54f;
    font-size:22px;
    font-weight:bold;
}

@keyframes spin{
    100%{
        transform:rotate(360deg);
    }
}

.userActions{
    width:1050px;
    margin:0 auto 35px;
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:14px;
}

.actionBtn{
    text-decoration:none;
    padding:22px;
    border-radius:16px;
    font-size:22px;
    font-weight:bold;
    text-align:center;
    background:rgba(255,255,255,0.04);
    border:1px solid rgba(255,255,255,0.20);
    transition:0.3s;
}

.actionBtn:hover{
    transform:translateY(-5px);
    box-shadow:0px 0px 20px rgba(255,255,255,0.15);
}

.favBtn{
    color:#ff4081;
}

.recipeHistoryBtn{
    color:#28e43f;
}

.searchHistoryBtn{
    color:#40bfff;
}

.homeBtn{
    color:#b36bff;
}

/* Floating Chef AI Button */

.chefFloatingBtn{
    position:fixed;
    right:30px;
    bottom:30px;
    width:70px;
    height:70px;
    border-radius:50%;
    background:linear-gradient(135deg,#ff9800,#ff1744);
    color:white;
    text-decoration:none;
    font-size:34px;
    display:flex;
    justify-content:center;
    align-items:center;
    box-shadow:0px 0px 25px rgba(255,152,0,0.8);
    z-index:999;
    transition:0.3s;
    animation:chefGlow 2s infinite;
}

.chefFloatingBtn:hover{
    transform:scale(1.12);
}

@keyframes chefGlow{
    0%{
        box-shadow:0px 0px 10px #ff9800;
    }

    50%{
        box-shadow:0px 0px 30px #ff1744;
    }

    100%{
        box-shadow:0px 0px 10px #ff9800;
    }
}

.chefTooltip{
    position:fixed;
    right:115px;
    bottom:48px;
    background:rgba(0,0,0,0.8);
    color:white;
    padding:10px 16px;
    border-radius:12px;
    font-size:16px;
    font-weight:bold;
    z-index:999;
}

/* Clock Button */

.clockBtn{
    position:fixed;
    left:25px;
    bottom:25px;
    width:65px;
    height:65px;
    border-radius:50%;
    background:linear-gradient(135deg,#0ea5e9,#6366f1);
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:30px;
    cursor:pointer;
    z-index:999;
    box-shadow:0px 0px 25px rgba(14,165,233,0.6);
    transition:0.3s;
}

.clockBtn:hover{
    transform:scale(1.1);
}

.clockPopup{
    position:fixed;
    left:105px;
    bottom:25px;
    min-width:300px;
    display:none;
    padding:20px 25px;
    border-radius:22px;
    background:rgba(15,23,42,0.96);
    backdrop-filter:blur(12px);
    border:1px solid rgba(255,255,255,0.12);
    box-shadow:0px 0px 28px rgba(0,0,0,0.6);
    z-index:999;
}

.clockTime{
    font-size:30px;
    font-weight:bold;
    color:#38bdf8;
    margin-bottom:8px;
}

.clockDate{
    font-size:18px;
    color:#e5e7eb;
}

body.lightMode{
    background:#f3f3f3;
    color:#222;
}

body.lightMode .formCard{
    background:rgba(255,255,255,0.9);
}

body.lightMode .foodQuote,
body.lightMode .profileTrigger,
body.lightMode .themeBox{
    background:rgba(255,255,255,0.9);
    color:#222;
}

@media(max-width:1100px){
    .formCard,
    .userActions{
        width:95%;
    }

    .foodSlider{
        width:90%;
        height:280px;
    }

    .userActions{
        grid-template-columns:repeat(2,1fr);
    }
}
</style>
</head>

<body>


<div class="topLogo">
    <img src="images/logo.png" alt="CookMate Logo">
</div>

<div class="topRight">

    <div class="themeBox" onclick="toggleTheme()">
        ☀️
    </div>

    <div class="profileMenu">

        <div class="profileTrigger">
            <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                 class="topProfileImg">
            <%= userName %> ⌄
        </div>

        <div class="dropdownMenu">
            <div class="dropdownItem">
                📧 <%= userEmail %>
            </div>

            <a href="${pageContext.request.contextPath}/logout"
               class="dropdownLogout">
               🚪 Logout
            </a>
        </div>

    </div>

</div>

<div class="foodSlider">

    <img id="foodSlide"
         src="https://images.unsplash.com/photo-1513104890138-7c749659a591"
         class="sliderImg">

</div>

<div class="dots" id="dots">
    <span class="dot active"></span>
    <span class="dot"></span>
    <span class="dot"></span>
    <span class="dot"></span>
    <span class="dot"></span>
</div>

<div class="foodQuote" id="foodQuote">
    🍲 Smart recipes for smarter living
</div>

<div class="formCard">

    <div class="welcomeBox">
        <div class="welcomeIcon">👤</div>
        <div class="welcomeText">
            Welcome, <%= userName %>
        </div>
    </div>

    <form action="${pageContext.request.contextPath}/recipe"
          method="post">

        <div class="formGroup">
            <label>🍲 Recipe Name</label>
            <input type="text"
                   name="recipeName"
                   placeholder="Enter recipe name"
                   required>
        </div>

        <div class="formGroup">
            <label>👨‍👩‍👧 Number of People</label>
            <input type="number"
                   name="people"
                   placeholder="Enter people count"
                   required>
        </div>

        <div class="formGroup">
            <label>🥗 Food Type</label>
            <select name="foodType" required>
                <option value="">Select Food Type</option>
                <option value="Veg">Veg</option>
                <option value="Non-Veg">Non-Veg</option>
            </select>
        </div>

        <div class="formGroup">
            <label>👑 Category</label>
            <select name="category" required>
                <option value="">Select Category</option>
                <option value="Breakfast">Breakfast</option>
                <option value="Lunch">Lunch</option>
                <option value="Dinner">Dinner</option>
                <option value="Snacks">Snacks</option>
                <option value="Dessert">Dessert</option>
                <option value="Beverages">Beverages </option>
            </select>
        </div>

        <button type="submit"
                class="generateBtn"
                onclick="showLoader()">
            🚀 Generate Recipe
        </button>

    </form>

    <div class="loaderContainer" id="loaderContainer">
        <div class="loader"></div>
        <div class="loaderText">Generating AI Recipe...</div>
    </div>

</div>

<div class="userActions">

    <a href="favorites.jsp"
       class="actionBtn favBtn">
        ❤ Favorites
    </a>

    <a href="history.jsp"
       class="actionBtn recipeHistoryBtn">
        📜 Recipe History
    </a>

    <a href="searchHistory.jsp"
       class="actionBtn searchHistoryBtn">
        🔎 Search History
    </a>

    <a href="index.jsp"
       class="actionBtn homeBtn">
        🏠 Back Home
    </a>

</div>

<a href="chefBot.jsp" class="chefFloatingBtn" title="Ask Chef AI">
    👨‍🍳
</a>

<div class="chefTooltip">
    Ask Chef AI
</div>

<div class="clockBtn" onclick="toggleClock()">
    🕒
</div>

<div class="clockPopup" id="clockPopup">
    <div class="clockTime" id="liveClock"></div>
    <div class="clockDate" id="liveDate"></div>
</div>

<script>
let quotes = [
    "🍲 Cooking is an art powered by AI",
    "😋 Good food equals good mood",
    "👨‍🍳 Recipes made smarter with technology",
    "🔥 Taste the future with CookMate AI",
    "🥗 Smart recipes for smarter living",
    "🍕 Happiness is homemade food",
    "🍔 Every recipe tells a delicious story",
    "🌮 AI brings flavor to your kitchen",
    "🍝 Smart cooking begins with CookMate",
    "🥘 Great meals start with great ideas",
    "🍩 Turning ingredients into happiness",
    "🍜 Discover the joy of intelligent cooking",
    "🍗 Delicious moments made easy",
    "🥙 Cook smarter, eat healthier",
    "🍨 Innovation meets taste in every recipe",
    "🍛 Bringing creativity to every kitchen"
];

let quoteIndex = 0;

function changeQuote(){
    document.getElementById("foodQuote").innerHTML = quotes[quoteIndex];
    quoteIndex++;

    if(quoteIndex >= quotes.length){
        quoteIndex = 0;
    }
}

setInterval(changeQuote,3000);

let foodImages = [
    "https://images.unsplash.com/photo-1513104890138-7c749659a591",
    "https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9",
    "https://images.unsplash.com/photo-1568901346375-23c9450c58cd",
    "https://images.unsplash.com/photo-1578985545062-69928b1d9587",
    "https://images.unsplash.com/photo-1504674900247-0877df9cc836",
    "https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8",
    "https://images.unsplash.com/photo-1630383249896-424e482df921",
    "https://images.unsplash.com/photo-1601050690597-df0568f70950",
    "https://images.unsplash.com/photo-1606491956689-2ea866880c84",
    "https://images.unsplash.com/photo-1631452180519-c014fe946bc7",
    "https://images.unsplash.com/photo-1603532648955-039310d9ed75",
    "https://images.unsplash.com/photo-1589302168068-964664d93dc0",
    "https://images.unsplash.com/photo-1546833999-b9f581a1996d",
    "https://images.unsplash.com/photo-1565557623262-b51c2513a641",
    "https://images.unsplash.com/photo-1512058564366-18510be2db19",
    "https://images.unsplash.com/photo-1482049016688-2d3e1b311543",
    "https://images.unsplash.com/photo-1606787366850-de6330128bfc",
    "https://images.unsplash.com/photo-1547592180-85f173990554",
    "https://images.unsplash.com/photo-1504754524776-8f4f37790ca0",
    "https://images.unsplash.com/photo-1506084868230-bb9d95c24759"
];

let foodIndex = 0;

function changeFoodImage(){

    foodIndex++;

    if(foodIndex >= foodImages.length){
        foodIndex = 0;
    }

    let img = document.getElementById("foodSlide");
    let dots = document.getElementsByClassName("dot");

    img.style.opacity = "0";

    setTimeout(function(){

        img.src = foodImages[foodIndex];
        img.style.opacity = "1";

        for(let i = 0; i < dots.length; i++){
            dots[i].classList.remove("active");
        }

        dots[foodIndex % dots.length].classList.add("active");

    },300);
}

setInterval(changeFoodImage,3000);

function showLoader(){
    document.getElementById("loaderContainer").style.display = "block";
}

function toggleTheme(){
    document.body.classList.toggle("lightMode");
}

function toggleClock(){

    let popup = document.getElementById("clockPopup");

    if(popup.style.display === "block"){
        popup.style.display = "none";
    }else{
        popup.style.display = "block";
    }
}

function updateClock(){

    let now = new Date();

    document.getElementById("liveClock").innerHTML =
        now.toLocaleTimeString("en-IN");

    document.getElementById("liveDate").innerHTML =
        now.toLocaleDateString("en-IN", {
            weekday:"long",
            year:"numeric",
            month:"long",
            day:"numeric"
        });
}

setInterval(updateClock,1000);
updateClock();
</script>

</body>
</html>