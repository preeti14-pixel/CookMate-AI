<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CookMate AI Result</title>

<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

html{
    scroll-behavior:smooth;
}

body{
    min-height:100vh;
    font-family:Arial, sans-serif;
    background:
    linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.72)),
    url("images/result.png");
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
    color:white;
    display:flex;
    justify-content:center;
    align-items:center;
    overflow:hidden;
}

.container{

    width:560px;

    height:92vh;

    margin:auto;

    padding:28px;

    border-radius:35px;

    background:
    rgba(15,23,42,0.72);

    backdrop-filter:blur(18px);

    border:
    1px solid rgba(255,255,255,0.14);

    position:relative;

    overflow:hidden;

    box-shadow:
    0px 0px 40px rgba(0,0,0,0.75);
}
.container::after{

    content:"";

    position:absolute;

    width:220px;

    height:220px;

    background:
    radial-gradient(circle,
    rgba(255,193,7,0.18),
    transparent);

    top:-80px;

    right:-80px;

    border-radius:50%;

    filter:blur(20px);

    animation:floatGlow 6s infinite alternate;
}

@keyframes floatGlow{

    from{
        transform:translateY(0px);
    }

    to{
        transform:translateY(30px);
    }
}
/* GLOW BORDER */

.container::before{

    content:"";

    position:absolute;

    inset:-2px;

    border-radius:35px;

    padding:2px;

    background:
    linear-gradient(
    135deg,
    #ffcc00,
    #ff9800,
    #9333ea,
    #2563eb,
    #ffcc00);

    background-size:300% 300%;

    animation:borderGlow 8s linear infinite;

    -webkit-mask:
    linear-gradient(#fff 0 0) content-box,
    linear-gradient(#fff 0 0);

    -webkit-mask-composite:xor;

    mask-composite:exclude;

    pointer-events:none;
}

@keyframes borderGlow{

    0%{
        background-position:0% 50%;
    }

    50%{
        background-position:100% 50%;
    }

    100%{
        background-position:0% 50%;
    }
}
.heading{
    text-align:center;
    color:#ffd54f;
    font-size:30px;
    font-weight:bold;
    text-shadow:0px 0px 18px rgba(255,193,7,0.9);
}

.subHeading{
    text-align:center;
    color:#cbd5e1;
    font-size:14px;
    margin-top:6px;
    margin-bottom:18px;
}

.recipeNameTitle{
    text-align:center;
    color:white;
    font-size:34px;
    font-weight:bold;
    margin-bottom:10px;
}

.ratingStars{
    text-align:center;
    color:#ffd54f;
    font-size:22px;
    margin-bottom:16px;
}

.meta{
    display:flex;
    justify-content:center;
    gap:12px;
    margin-bottom:18px;
}

.meta span{
    padding:9px 16px;
    border-radius:20px;
    background:rgba(255,255,255,0.12);
    font-size:14px;
    font-weight:bold;
}

.progressBox{
    width:100%;
    height:10px;
    background:rgba(255,255,255,0.14);
    border-radius:25px;
    overflow:hidden;
    margin-bottom:10px;
}

.progressBar{
    width:20%;
    height:100%;
    background:linear-gradient(135deg,#ffd54f,#ff9800);
    border-radius:25px;
    transition:0.5s;
}

.progressText{
    text-align:center;
    color:#fff3cd;
    font-size:14px;
    font-weight:bold;
    margin-bottom:18px;
}

.page{

    display:none;

    background:
    rgba(255,255,255,0.08);

    padding:24px;

    border-radius:28px;

    height:640px;

    color:white;

    box-shadow:
    0px 0px 20px rgba(0,0,0,0.25);

    overflow-y:auto;

    transform-origin:left center;

    animation:bookOpen 0.6s ease;
}
.page:hover{

    background:
    rgba(255,255,255,0.11);

    box-shadow:
    0px 0px 30px rgba(255,255,255,0.08),
    0px 0px 40px rgba(255,140,0,0.12);

    transition:0.4s ease;
}

.page.active{
    display:block;
}

@keyframes bookOpen{

    0%{
        opacity:0;
        transform:
        perspective(1200px)
        rotateY(-90deg);
    }

    100%{
        opacity:1;
        transform:
        perspective(1200px)
        rotateY(0deg);
    }
}

.sectionTitle{
    display:block;
    color:#ffd54f;
    font-size:28px;
    font-weight:bold;
}

.actionTop{
    margin-top:18px;
    display:flex;
    gap:12px;
}

.speakBtn,
.stopBtn,
.saveBtn,
.pdfBtn{
    color:white;
    padding:12px 22px;
    border:none;
    border-radius:18px;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.speakBtn{
    background:linear-gradient(135deg,#7c3aed,#9333ea);
    box-shadow:0px 0px 16px rgba(147,51,234,0.6);
}

.stopBtn{
    background:linear-gradient(135deg,#ef4444,#dc2626);
    box-shadow:0px 0px 16px rgba(239,68,68,0.6);
}

.saveBtn{
    background:linear-gradient(135deg,#ec4899,#f43f5e);
}

.pdfBtn{
    background:linear-gradient(135deg,#2563eb,#7c3aed);
}

.speakBtn:hover,
.stopBtn:hover,
.saveBtn:hover,
.pdfBtn:hover{
    transform:scale(1.05);
}
.chefAssistant{

    position:fixed;

    right:28px;

    bottom:28px;

    width:78px;

    height:78px;

    border-radius:50%;

    display:flex;

    justify-content:center;

    align-items:center;

    font-size:38px;

    cursor:pointer;

    z-index:9999;

    background:
    linear-gradient(135deg,#ffcc00,#ff9800);

    box-shadow:
    0px 0px 25px rgba(255,152,0,0.6);

    animation:chefFloat 3s infinite ease-in-out;
}

@keyframes chefFloat{

    0%,100%{
        transform:translateY(0px);
    }

    50%{
        transform:translateY(-12px);
    }
}

.chefAssistant:hover{

    transform:scale(1.08);
}

.content{

    margin-top:20px;

    background:
    rgba(255,255,255,0.07);

    padding:24px;

    border-radius:28px;

    font-size:17px;

    line-height:34px;

    color:white;

    width:100%;

    height:300px;

    overflow-y:auto;

    overflow-x:hidden;

    white-space:pre-wrap;

    border:
    1px solid rgba(255,255,255,0.14);

    box-shadow:
    0px 0px 20px rgba(255,255,255,0.05),
    inset 0px 0px 14px rgba(255,255,255,0.03);
}
.typingCursor{

    display:inline-block;

    width:3px;

    height:20px;

    background:#ffd54f;

    margin-left:4px;

    animation:blinkCursor 0.8s infinite;
}

@keyframes blinkCursor{

    0%,50%{
        opacity:1;
    }

    51%,100%{
        opacity:0;
    }
}
.content pre{
    white-space:pre-wrap;
    word-wrap:break-word;
    overflow-wrap:break-word;
    font-family:Arial;
    font-size:17px;
    line-height:34px;
}

.navButtons{
    margin-top:20px;
    display:flex;
    justify-content:space-between;
}

.prevBtn,
.nextBtn{
    width:62px;
    height:62px;
    border:none;
    border-radius:22px;
    font-size:28px;
    font-weight:bold;
    color:white;
    cursor:pointer;
    transition:0.3s;
}

.prevBtn{
    background:linear-gradient(135deg,#4c1d95,#7c3aed);
    box-shadow:0px 0px 18px rgba(124,58,237,0.7);
}

.nextBtn{
    background:linear-gradient(135deg,#facc15,#f59e0b);
    color:#111;
    box-shadow:0px 0px 18px rgba(250,204,21,0.7);
}

.prevBtn:hover,
.nextBtn:hover{
    transform:scale(1.08);
}
.loaderScreen{

    position:fixed;

    inset:0;

    background:
    linear-gradient(135deg,#020617,#0f172a,#111827);

    display:flex;

    flex-direction:column;

    justify-content:center;

    align-items:center;

    z-index:99999;

    animation:fadeLoader 1s ease forwards;

    animation-delay:2.6s;
}

.loaderScreen h1{

    margin-top:18px;

    color:#ffd54f;

    font-size:42px;

    text-shadow:
    0px 0px 18px rgba(255,193,7,0.8);
}

.loaderScreen p{

    margin-top:10px;

    color:#e2e8f0;

    font-size:18px;
}

.chefLoader{

    width:120px;

    height:120px;

    border-radius:50%;

    display:flex;

    justify-content:center;

    align-items:center;

    font-size:60px;

    background:
    rgba(255,255,255,0.08);

    border:
    2px solid rgba(255,255,255,0.12);

    animation:chefSpin 2s linear infinite;
}

@keyframes chefSpin{

    from{
        transform:rotate(0deg);
    }

    to{
        transform:rotate(360deg);
    }
}

@keyframes fadeLoader{

    to{
        opacity:0;
        visibility:hidden;
    }
}

.feedbackContainer{

    margin-top:18px;

    background:
    rgba(255,255,255,0.96);

    border-radius:30px;

    padding:22px;

    color:#111;

    height:auto;

    overflow:hidden;

    box-shadow:
    0px 0px 30px rgba(0,0,0,0.18);
}

.feedbackTop{
    display:flex;
    align-items:center;
    gap:15px;
    background:#fff8ea;
    padding:18px;
    border-radius:18px;
}

.feedbackIcon{
    width:60px;
    height:60px;
    border-radius:50%;
    background:#fff3c4;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:30px;
}

.feedbackText h2{
    color:#8d4b00;
    font-size:20px;
    margin-bottom:6px;
}

.feedbackText p{
    color:#555;
    font-size:14px;
}

.recipeInfoCard{
    margin-top:18px;
    background:#fffaf0;
    border-radius:18px;
    padding:18px;
}

.recipeInfo{
    display:flex;
    justify-content:space-around;
    width:100%;
}

.infoBlock{
    text-align:center;
}

.label{
    color:#777;
    font-size:13px;
}

.infoBlock h3{
    margin-top:6px;
    font-size:18px;
    color:#222;
}

.ratingTitle{
    text-align:center;
    margin-top:20px;
    font-size:22px;
    color:#ff9800;
    font-weight:bold;
}

.starRating{
    margin-top:12px;
    display:flex;
    justify-content:center;
    flex-direction:row-reverse;
}

.starRating input{
    display:none;
}

.starRating label{
    font-size:42px;
    color:#ccc;
    cursor:pointer;
    transition:0.3s;
}

.starRating input:checked ~ label,
.starRating label:hover,
.starRating label:hover ~ label{
    color:gold;
    transform:scale(1.08);
}

.feedbackTitle{
    margin-top:18px;
    text-align:center;
    font-size:20px;
    color:#ff9800;
    font-weight:bold;
}

.feedbackTextarea{

    width:100%;

    margin-top:14px;

    height:170px;

    border-radius:20px;

    border:2px solid #ffd54f;

    padding:18px;

    font-size:16px;

    resize:none;

    outline:none;

    background:rgba(255,255,255,0.96);

    color:#111;

    line-height:30px;

    box-shadow:
    0px 0px 18px rgba(255,193,7,0.15);
}

.submitFeedbackBtn{

    margin-top:18px;

    width:100%;

    padding:16px;

    border:none;

    border-radius:18px;

    font-size:18px;

    font-weight:bold;

    color:white;

    cursor:pointer;

    background:
    linear-gradient(135deg,#ffcc00,#ff9800);

    box-shadow:
    0px 0px 18px rgba(255,152,0,0.4);

    transition:0.3s;
}

.submitFeedbackBtn:hover{

    transform:scale(1.03);
}

.skipBtn{

    display:block;

    text-align:center;

    margin-top:14px;

    padding:15px;

    border-radius:18px;

    color:white;

    text-decoration:none;

    font-size:17px;

    font-weight:bold;

    background:
    linear-gradient(135deg,#475569,#1e293b);

    transition:0.3s;
}

.skipBtn:hover{

    transform:scale(1.03);
}

.bottomButtons{
    margin-top:18px;
    display:flex;
    justify-content:space-between;
    gap:12px;
}

.bottomBtn{
    flex:1;
    text-align:center;
    padding:13px;
    border-radius:14px;
    color:white;
    text-decoration:none;
    font-size:15px;
    font-weight:bold;
}

.purpleBtn{
    background:linear-gradient(135deg,#7b1fa2,#9c27b0);
}

.greenBtn{
    background:linear-gradient(135deg,#00c853,#64dd17);
}

.blueBtn{
    background:linear-gradient(135deg,#2196f3,#21cbf3);
}

::-webkit-scrollbar{
    width:7px;
}

::-webkit-scrollbar-thumb{
    background:#ff9800;
    border-radius:10px;
}

@media(max-width:650px){
    .container{
        width:94%;
        height:80vh;
    }

    .recipeInfo{
        flex-direction:column;
        gap:12px;
    }

    .bottomButtons{
        flex-direction:column;
    }
}
</style>
</head>

<body>
<div class="loaderScreen" id="loaderScreen">

    <div class="chefLoader">👨‍🍳</div>

    <h1>CookMate AI</h1>

    <p>Preparing your smart recipe...</p>

</div>

<div class="container">

<%
String recipe = (String)request.getAttribute("recipeResult");
String recipeName = (String)request.getAttribute("recipeName");
String foodType = (String)request.getAttribute("foodType");
String category = (String)request.getAttribute("category");

if(recipe == null || recipe.trim().isEmpty()){
    recipe = "No recipe generated";
}
if(recipeName == null || recipeName.trim().isEmpty()){
    recipeName = "Recipe";
}
if(foodType == null){
    foodType = "";
}
if(category == null){
    category = "";
}

recipe = recipe.replace("**","");

String lower = recipe.toLowerCase();

int recipeIndex = lower.indexOf("recipe details:");
int ingIndex = lower.indexOf("ingredients:");
int insIndex = lower.indexOf("instructions:");
int timeIndex = lower.indexOf("cooking time:");
int nutIndex = lower.indexOf("nutrition details:");

String recipeDetails = "";
String ingredients = "";
String instructions = "";
String cookingTime = "";
String nutrition = "";

if(recipeIndex != -1 && ingIndex != -1){
    recipeDetails = recipe.substring(recipeIndex, ingIndex);
}
if(ingIndex != -1 && insIndex != -1){
    ingredients = recipe.substring(ingIndex, insIndex);
}
if(insIndex != -1 && timeIndex != -1){
    instructions = recipe.substring(insIndex, timeIndex);
}
if(timeIndex != -1 && nutIndex != -1){
    cookingTime = recipe.substring(timeIndex, nutIndex);
}
if(nutIndex != -1){
    nutrition = recipe.substring(nutIndex);
}

if(recipeDetails.trim().isEmpty()){
    recipeDetails = recipe;
}

recipeDetails = recipeDetails.replace("Recipe Details:","");
ingredients = ingredients.replace("Ingredients:","");
instructions = instructions.replace("Instructions:","");
cookingTime = cookingTime.replace("Cooking Time:","");
nutrition = nutrition.replace("Nutrition Details:","");

String safeRecipe = recipe.replace("\"","&quot;");
%>

<div class="heading">
AI Culinary Experience
</div>

<div class="subHeading">
Smart recipe generated by CookMate AI
</div>

<div class="recipeNameTitle">
<%= recipeName %>
</div>

<div class="ratingStars">
★★★★★
</div>

<div class="meta">
    <span>🔥 AI Generated</span>
    <span>🥗 <%= foodType %></span>
    <span>🍽 <%= category %></span>
</div>

<div class="progressBox">
    <div class="progressBar" id="progressBar"></div>
</div>

<div class="progressText" id="progressText">
20% Completed
</div>

<div class="page active">
    <div class="sectionTitle">Recipe Details</div>

    <div class="actionTop">
        <button class="speakBtn" onclick="speakText(`<%= recipeDetails %>`)">
            🔊 Read
        </button>

        <button class="stopBtn" onclick="stopVoice()">
            ⏹ Stop
        </button>
    </div>

    <div class="content">
        <pre id="typingText"></pre>
<span class="typingCursor"></span>
    </div>
</div>

<div class="page">
    <div class="sectionTitle">Ingredients</div>

    <div class="actionTop">
        <button class="speakBtn" onclick="speakText(`<%= ingredients %>`)">
            🔊 Read
        </button>

        <button class="stopBtn" onclick="stopVoice()">
            ⏹ Stop
        </button>
    </div>

    <div class="content">
        <pre><%= ingredients %></pre>
    </div>
</div>

<div class="page">
    <div class="sectionTitle">Instructions</div>

    <div class="actionTop">
        <button class="speakBtn" onclick="speakText(`<%= instructions %>`)">
            🔊 Read
        </button>

        <button class="stopBtn" onclick="stopVoice()">
            ⏹ Stop
        </button>
    </div>

    <div class="content">
        <pre><%= instructions %></pre>
    </div>
</div>

<div class="page">
    <div class="sectionTitle">Cooking Time</div>

    <div class="actionTop">
        <button class="speakBtn" onclick="speakText(`<%= cookingTime %>`)">
            🔊 Read
        </button>

        <button class="stopBtn" onclick="stopVoice()">
            ⏹ Stop
        </button>
    </div>

    <div class="content">
        <pre><%= cookingTime %></pre>
    </div>
</div>

<div class="page">
    <div class="sectionTitle">Nutrition Details</div>

    <div class="actionTop">
        <button class="speakBtn" onclick="speakText(`<%= nutrition %>`)">
            🔊 Read
        </button>

        <button class="stopBtn" onclick="stopVoice()">
            ⏹ Stop
        </button>
    </div>

    <div class="content">
        <pre><%= nutrition %></pre>
    </div>
</div>

<div class="page">

<div class="actionTop">

<form action="${pageContext.request.contextPath}/saveFavorite"
      method="post"
      style="display:inline;">

<input type="hidden" name="recipeName" value="<%= recipeName %>">
<input type="hidden" name="foodType" value="<%= foodType %>">
<input type="hidden" name="category" value="<%= category %>">
<input type="hidden" name="recipeContent" value="<%= safeRecipe %>">

<button type="submit" class="saveBtn">
❤ Save
</button>

</form>

<button class="pdfBtn" onclick="downloadPDF()">
⬇ PDF
</button>

</div>

<div class="feedbackContainer">

<div class="feedbackTop">
<div class="feedbackIcon">⭐</div>

<div class="feedbackText">
<h2>Your feedback helps us cook better!</h2>
<p>Rate and review this recipe.</p>
</div>
</div>

<div class="recipeInfoCard">
<div class="recipeInfo">

<div class="infoBlock">
<span class="label">Recipe Name</span>
<h3><%= recipeName %></h3>
</div>

<div class="infoBlock">
<span class="label">Food Type</span>
<h3><%= foodType %></h3>
</div>

<div class="infoBlock">
<span class="label">Category</span>
<h3><%= category %></h3>
</div>

</div>
</div>

<div class="ratingTitle">
⭐ Rate this recipe
</div>

<form action="${pageContext.request.contextPath}/feedback"
      method="post">

<input type="hidden" name="recipeName" value="<%= recipeName %>">

<div class="starRating">

<input type="radio" id="star5" name="rating" value="5">
<label for="star5">★</label>

<input type="radio" id="star4" name="rating" value="4">
<label for="star4">★</label>

<input type="radio" id="star3" name="rating" value="3">
<label for="star3">★</label>

<input type="radio" id="star2" name="rating" value="2">
<label for="star2">★</label>

<input type="radio" id="star1" name="rating" value="1">
<label for="star1">★</label>

</div>

<div class="feedbackTitle">
✍ Write feedback
</div>

<textarea name="feedback"
          class="feedbackTextarea"
          placeholder="Share your experience..."></textarea>

<button type="submit" class="submitFeedbackBtn">
Submit Feedback
</button>

<a href="index.jsp" class="skipBtn">
Skip Rating
</a>

</form>

<div class="bottomButtons">

<a href="recipe.jsp" class="bottomBtn purpleBtn">
← Recipe
</a>

<a href="${pageContext.request.contextPath}/favorites" class="bottomBtn greenBtn">
❤ Favorites
</a>

<a href="history.jsp" class="bottomBtn blueBtn">
📜 History
</a>

</div>

</div>

</div>

<div class="navButtons">

<button class="prevBtn" onclick="prevPage()">
‹
</button>

<button class="nextBtn" id="nextBtn" onclick="nextPage()">
›
</button>

</div>

</div>

<script>
let currentPage = 0;
let pages = document.getElementsByClassName("page");

function showPage(index){

    for(let i = 0; i < pages.length; i++){

        pages[i].classList.remove("active");
    }

    setTimeout(()=>{

        pages[index].classList.add("active");

    },100);

    let percent =
    ((index + 1) / pages.length) * 100;

    document.getElementById("progressBar").style.width =
    percent + "%";

    document.getElementById("progressText").innerHTML =
    Math.round(percent) + "% Completed";

    if(index === pages.length - 1){

        document.getElementById("nextBtn").style.display =
        "none";

    }else{

        document.getElementById("nextBtn").style.display =
        "inline-block";
    }
}

function nextPage(){
    if(currentPage < pages.length - 1){
        currentPage++;
        showPage(currentPage);
    }
}

function prevPage(){
    if(currentPage > 0){
        currentPage--;
        showPage(currentPage);
    }
}

function speakText(text){
    let speech = new SpeechSynthesisUtterance(text);
    speech.lang = "en-IN";
    speech.rate = 0.9;
    window.speechSynthesis.cancel();
    window.speechSynthesis.speak(speech);
}

function stopVoice(){
    window.speechSynthesis.cancel();
}

function downloadPDF(){
    const { jsPDF } = window.jspdf;
    const doc = new jsPDF();

    doc.setFontSize(18);
    doc.text("CookMate AI Recipe", 10, 15);

    doc.setFontSize(11);
    doc.text(`<%= recipe.replace("`","").replace("\n","\\n") %>`, 10, 30, { maxWidth:190 });

    doc.save("CookMateRecipe.pdf");
}
const recipeText = `<%= recipeDetails.replace("`","") %>`;

	let index = 0;

	function typeRecipe(){

	    if(index < recipeText.length){

	        document.getElementById("typingText").innerHTML +=
	        recipeText.charAt(index);

	        index++;

	        setTimeout(typeRecipe,18);
	    }
	}

	window.onload = () => {

	    typeRecipe();
	};
	function openChefAI(){

	    alert("👨‍🍳 AI Chef Assistant Coming Soon!");
	}
</script>
<div class="chefAssistant" onclick="openChefAI()">

    👨‍🍳

</div>

</body>
</html>