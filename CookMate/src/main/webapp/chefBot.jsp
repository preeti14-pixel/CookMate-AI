<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String userEmail = (String) session.getAttribute("userEmail");

if(userEmail == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ask Chef AI</title>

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
    #020617,
    #0f172a,
    #111827);

    display:flex;

    justify-content:center;

    align-items:center;

    color:white;

    overflow:hidden;
}

/* Main Chat Container */

.chatBox{

    width:900px;

    height:680px;

    background:
    rgba(15,23,42,0.82);

    backdrop-filter:blur(18px);

    border:
    1px solid rgba(255,255,255,0.08);

    border-radius:28px;

    overflow:hidden;

    box-shadow:
    0px 0px 45px rgba(0,0,0,0.7);

    display:flex;

    flex-direction:column;
}

/* Header */

.chatHeader{

    padding:24px;

    background:
    linear-gradient(135deg,
    #0f172a,
    #1e293b,
    #334155);

    border-bottom:
    1px solid rgba(255,255,255,0.08);

    text-align:center;

    font-size:34px;

    font-weight:bold;

    letter-spacing:1px;

    color:white;
}

/* Chat Area */

.chatArea{

    flex:1;

    padding:28px;

    overflow-y:auto;

    display:flex;

    flex-direction:column;

    gap:18px;
}

/* Bot Message */

.botMsg{

    max-width:75%;

    padding:18px 22px;

    border-radius:
    
        background:
    rgba(255,255,255,0.08);

    border:
    1px solid rgba(255,255,255,0.06);

    color:#f8fafc;

    line-height:30px;

    font-size:17px;

    border-top-left-radius:0;

    animation:fadeIn 0.3s ease;
}

/* User Message */

.userMsg{

    max-width:75%;

    padding:18px 22px;

    border-radius:22px;

    background:
    linear-gradient(135deg,
    #2563eb,
    #7c3aed);

    color:white;

    margin-left:auto;

    line-height:30px;

    font-size:17px;

    border-top-right-radius:0;

    animation:fadeIn 0.3s ease;
}

/* Input Area */

.inputArea{

    display:flex;

    gap:15px;

    padding:22px;

    background:
    rgba(255,255,255,0.03);

    border-top:
    1px solid rgba(255,255,255,0.05);
}

/* Input Field */

.inputArea input{

    flex:1;

    padding:18px;

    border:none;

    outline:none;

    border-radius:18px;

    background:
    rgba(255,255,255,0.08);

    color:white;

    font-size:17px;

    border:
    1px solid rgba(255,255,255,0.08);
}

.inputArea input::placeholder{

    color:#cbd5e1;
}

/* Send Button */

.inputArea button{

    padding:18px 30px;

    border:none;

    border-radius:18px;

    background:
    linear-gradient(135deg,
    #6366f1,
    #8b5cf6);

    color:white;

    font-size:17px;

    font-weight:bold;

    cursor:pointer;

    transition:0.3s;
}

.inputArea button:hover{

    transform:scale(1.05);

    box-shadow:
    0px 0px 18px rgba(139,92,246,0.5);
}

/* Back Button */

.backBtn{

    position:absolute;

    top:25px;

    left:30px;

    padding:14px 24px;

    text-decoration:none;

    border-radius:18px;

    background:
    rgba(255,255,255,0.08);

    color:white;

    font-weight:bold;

    border:
    1px solid rgba(255,255,255,0.08);

    transition:0.3s;
}

.backBtn:hover{

    transform:scale(1.05);
}

/* Typing Dots */

.dot{

    animation:blink 1.4s infinite;

    font-size:24px;

    font-weight:bold;
}

.dot:nth-child(2){

    animation-delay:0.2s;
}

.dot:nth-child(3){

    animation-delay:0.4s;
}

@keyframes blink{

    0%{
        opacity:0.2;
    }

    20%{
        opacity:1;
    }

    100%{
        opacity:0.2;
    }
}

/* Fade Animation */

@keyframes fadeIn{

    from{

        opacity:0;

        transform:translateY(15px);
    }

    to{

        opacity:1;

        transform:translateY(0px);
    }
}

/* Scrollbar */

::-webkit-scrollbar{
    width:8px;
}

::-webkit-scrollbar-thumb{

    background:
    linear-gradient(135deg,
    #6366f1,
    #8b5cf6);

    border-radius:10px;
}

</style>
</head>

<body>

<a href="recipe.jsp"
   class="backBtn">

← Back

</a>

<div class="chatBox">

<div class="chatHeader">

👨‍🍳 Ask Chef AI

</div>

<div class="chatArea"
     id="chatArea">

<div class="botMsg">

Hello 👋<br><br>

I am your AI Chef Assistant.<br><br>

Ask me anything about:
<br><br>

🍝 Cooking Tips<br>
🥗 Healthy Food<br>
🧂 Taste Fixing<br>
🥛 Ingredient Alternatives<br>
🔥 Recipe Guidance

</div>

</div>

<div class="inputArea">

<input type="text"
       id="userInput"
       placeholder="Ask Chef AI anything...">

<button onclick="sendMessage()">

Send

</button>

</div>

</div><script>

function sendMessage(){

    let input =
    document.getElementById(
    "userInput"
    );

    let question =
    input.value.trim();

    if(question === ""){
        return;
    }

    addUserMessage(question);

    input.value = "";

    showTyping();

    fetch("chefBot",{

        method:"POST",

        headers:{
            "Content-Type":
            "application/x-www-form-urlencoded"
        },

        body:
        "question=" +
        encodeURIComponent(question)

    })

    .then(response => response.text())

    .then(data => {

        removeTyping();

        addBotMessage(data);

    })

    .catch(error => {

        removeTyping();

        addBotMessage(
        "Chef AI is unavailable right now."
        );

    });
}

/* User Message */

function addUserMessage(text){

    let chatArea =
    document.getElementById(
    "chatArea"
    );

    let div =
    document.createElement("div");

    div.className =
    "userMsg";

    div.innerHTML = text;

    chatArea.appendChild(div);

    chatArea.scrollTop =
    chatArea.scrollHeight;
}

/* Bot Message */

function addBotMessage(text){

    let chatArea =
    document.getElementById(
    "chatArea"
    );

    let div =
    document.createElement("div");

    div.className =
    "botMsg";

    text = text
    .replace(/\*\*/g,"")
    .replace(/\n/g,"<br>")
    .replace(/•/g,"<br>•");

    div.innerHTML = text;

    chatArea.appendChild(div);

    chatArea.scrollTop =
    chatArea.scrollHeight;
}

/* Typing Animation */

function showTyping(){

    let chatArea =
    document.getElementById(
    "chatArea"
    );

    let div =
    document.createElement("div");

    div.className =
    "botMsg";

    div.id =
    "typingMsg";

    div.innerHTML =

    "👨‍🍳 Chef AI is thinking" +

    "<span class='dot'>.</span>" +

    "<span class='dot'>.</span>" +

    "<span class='dot'>.</span>";

    chatArea.appendChild(div);

    chatArea.scrollTop =
    chatArea.scrollHeight;
}

function removeTyping(){

    let typing =
    document.getElementById(
    "typingMsg"
    );

    if(typing){
        typing.remove();
    }
}

/* Enter Key */

document.getElementById(
"userInput"
).addEventListener(
"keypress",

function(event){

    if(event.key === "Enter"){

        sendMessage();
    }
});

</script>

</body>
</html>