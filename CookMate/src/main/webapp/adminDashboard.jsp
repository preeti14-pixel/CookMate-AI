<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<%
String admin = (String)session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("adminLogin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CookMate AI Admin Dashboard</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:Arial, sans-serif;
    min-height:100vh;
    background:#08111f;
    color:white;
    overflow-x:hidden;
}

.sidebar{
    position:fixed;
    left:0;
    top:0;
    width:270px;
    height:100vh;
    background:#07101d;
    border-right:1px solid rgba(255,255,255,0.08);
    padding:25px 18px;
}

.logoBox{
    display:flex;
    align-items:center;
    gap:14px;
    margin-bottom:40px;
}

.logoBox img{
    width:65px;
    height:65px;
    border-radius:50%;
    border:3px solid #ff9800;
    background:white;
}

.logoText h2{
    font-size:25px;
}

.logoText span{
    color:#ff9800;
}

.logoText p{
    color:#9ca3af;
    margin-top:4px;
}

.menu a{
    display:flex;
    align-items:center;
    gap:14px;
    padding:16px;
    margin-bottom:12px;
    border-radius:14px;
    color:white;
    text-decoration:none;
    font-size:18px;
    transition:0.3s;
}

.menu a:hover,
.menu .active{
    background:linear-gradient(135deg,#6d28d9,#4f46e5);
}

.chefCard{
    margin-top:35px;
    padding:22px;
    border-radius:22px;
    background:linear-gradient(135deg,#1e1b4b,#312e81);
    text-align:center;
}

.chefCard img{
    width:120px;
    height:120px;
    object-fit:cover;
    border-radius:20px;
    margin-bottom:15px;
}

.chefCard h3{
    font-size:24px;
    margin-bottom:10px;
}

.chefCard p{
    color:#cbd5e1;
    line-height:25px;
}

.chefCard a{
    display:block;
    margin-top:18px;
    padding:14px;
    border-radius:14px;
    background:linear-gradient(135deg,#7c3aed,#d946ef);
    color:white;
    text-decoration:none;
    font-weight:bold;
}

.footer{
    position:absolute;
    bottom:25px;
    left:25px;
    color:#9ca3af;
    font-size:15px;
}

.main{
    margin-left:270px;
    padding:25px;
}

.topbar{
    height:70px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;
}

.title h1{
    font-size:36px;
}

.title p{
    color:#cbd5e1;
    margin-top:6px;
}

.searchBox{
    display:flex;
    align-items:center;
    gap:18px;
}

.searchBox input{
    width:280px;
    padding:15px 20px;
    border-radius:25px;
    border:1px solid rgba(255,255,255,0.12);
    background:#0f1a2e;
    color:white;
    outline:none;
}

.adminProfile{
    display:flex;
    align-items:center;
    gap:12px;
    background:#0f1a2e;
    padding:10px 18px;
    border-radius:25px;
    border:1px solid rgba(255,255,255,0.12);
}

.adminProfile img{
    width:42px;
    height:42px;
    border-radius:50%;
}

.logout{
    color:#ff9800;
    text-decoration:none;
    font-weight:bold;
}

.cards{
    display:grid;
    grid-template-columns:repeat(5,1fr);
    gap:18px;
    margin-bottom:25px;
}

.card{
    padding:22px;
    border-radius:20px;
    background:#111c31;
    border:1px solid rgba(255,255,255,0.08);
    box-shadow:0 0 25px rgba(0,0,0,0.25);
}

.icon{
    width:62px;
    height:62px;
    border-radius:16px;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:32px;
    margin-bottom:15px;
}

.purple{background:linear-gradient(135deg,#7c3aed,#4f46e5);}
.green{background:linear-gradient(135deg,#22c55e,#16a34a);}
.pink{background:linear-gradient(135deg,#ec4899,#db2777);}
.orange{background:linear-gradient(135deg,#f97316,#ea580c);}
.blue{background:linear-gradient(135deg,#0ea5e9,#2563eb);}

.card h3{
    color:#cbd5e1;
    font-size:17px;
}

.card h1{
    margin-top:10px;
    font-size:34px;
}

.card p{
    margin-top:12px;
    color:#22c55e;
}

.dashboardGrid{
    display:grid;
    grid-template-columns:2fr 1.4fr;
    gap:20px;
    margin-bottom:20px;
}

.panel{
    background:#111c31;
    border:1px solid rgba(255,255,255,0.08);
    border-radius:20px;
    padding:22px;
}

.panel h2{
    font-size:24px;
    margin-bottom:18px;
}

.chart{
    height:260px;
    display:flex;
    align-items:end;
    gap:16px;
    padding-top:30px;
}

.bar{
    flex:1;
    border-radius:12px 12px 0 0;
    background:linear-gradient(180deg,#22c55e,#14b8a6);
    position:relative;
}

.bar:nth-child(even){
    background:linear-gradient(180deg,#ec4899,#8b5cf6);
}

.bar span{
    position:absolute;
    bottom:-28px;
    left:50%;
    transform:translateX(-50%);
    color:#cbd5e1;
}

.summaryItem{
    margin-bottom:24px;
}

.summaryItem p{
    display:flex;
    justify-content:space-between;
    margin-bottom:8px;
}

.progress{
    height:12px;
    background:#1e293b;
    border-radius:20px;
    overflow:hidden;
}

.progress div{
    height:100%;
    border-radius:20px;
}

.donut{
    width:210px;
    height:210px;
    border-radius:50%;
    margin:25px auto 0;
    background:conic-gradient(#ec4899 0 45%, #22c55e 45% 75%, #7c3aed 75% 100%);
    display:flex;
    justify-content:center;
    align-items:center;
}

.donutInner{
    width:120px;
    height:120px;
    border-radius:50%;
    background:#111c31;
    display:flex;
    justify-content:center;
    align-items:center;
    text-align:center;
    font-weight:bold;
}

.tables{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:20px;
    margin-bottom:20px;
}

table{
    width:100%;
    border-collapse:collapse;
}

th,td{
    text-align:left;
    padding:14px;
    border-bottom:1px solid rgba(255,255,255,0.08);
    color:#d1d5db;
}

th{
    color:white;
}

.status{
    color:#22c55e;
    font-weight:bold;
}

.stars{
    color:#facc15;
}

.recipeSection{
    background:#111c31;
    border:1px solid rgba(255,255,255,0.08);
    border-radius:20px;
    padding:22px;
}

.recipeCards{
    display:grid;
    grid-template-columns:repeat(5,1fr);
    gap:18px;
}

.recipeCard{
    background:#0f1a2e;
    border-radius:18px;
    overflow:hidden;
    border:1px solid rgba(255,255,255,0.08);
}

.recipeCard img{
    width:100%;
    height:130px;
    object-fit:cover;
}

.recipeCard div{
    padding:14px;
}

.recipeCard h3{
    font-size:17px;
    margin-bottom:8px;
}

.recipeCard p{
    color:#9ca3af;
}

.tag{
    float:right;
    background:#22c55e;
    padding:4px 10px;
    border-radius:12px;
    font-size:12px;
}

.quickActions{
    margin-top:20px;
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:16px;
}

.quickActions a{
    text-decoration:none;
    color:white;
    background:#0f1a2e;
    border:1px solid rgba(255,255,255,0.08);
    padding:18px;
    border-radius:16px;
    font-weight:bold;
    text-align:center;
}

@media(max-width:1200px){
    .cards,.recipeCards{
        grid-template-columns:repeat(2,1fr);
    }
    .dashboardGrid,.tables{
        grid-template-columns:1fr;
    }
}
</style>
</head>

<body>

<%
int totalUsers = 0;
int totalFeedback = 0;
int totalFavorites = 0;
int totalSearchHistory = 0;
int totalRecipeHistory = 0;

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

    ps = con.prepareStatement("SELECT COUNT(*) FROM users");
    rs = ps.executeQuery();
    if(rs.next()) totalUsers = rs.getInt(1);
    rs.close(); ps.close();

    ps = con.prepareStatement("SELECT COUNT(*) FROM recipe_feedback");
    rs = ps.executeQuery();
    if(rs.next()) totalFeedback = rs.getInt(1);
    rs.close(); ps.close();

    ps = con.prepareStatement("SELECT COUNT(*) FROM favorite_recipes");
    rs = ps.executeQuery();
    if(rs.next()) totalFavorites = rs.getInt(1);
    rs.close(); ps.close();

    ps = con.prepareStatement("SELECT COUNT(*) FROM search_history");
    rs = ps.executeQuery();
    if(rs.next()) totalSearchHistory = rs.getInt(1);
    rs.close(); ps.close();

    ps = con.prepareStatement("SELECT COUNT(*) FROM recipe_history");
    rs = ps.executeQuery();
    if(rs.next()) totalRecipeHistory = rs.getInt(1);

}catch(Exception e){
    e.printStackTrace();
}finally{
    try{
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(con != null) con.close();
    }catch(Exception e){
        e.printStackTrace();
    }
}
%>

<div class="sidebar">

    <div class="logoBox">
        <img src="images/logo.png">
        <div class="logoText">
            <h2>CookMate <span>AI</span></h2>
            <p>Admin Panel</p>
        </div>
    </div>

    <div class="menu">
        <a href="adminDashboard.jsp" class="active">🏠 Dashboard</a>
        <a href="usersList.jsp">👥 Users</a>
        <a href="feedbackList.jsp">💬 Feedback</a>
        <a href="favorites.jsp">♡ Favorites</a>
        <a href="history.jsp">📄 Recipe History</a>
        <a href="searchHistory.jsp">🔎 Search History</a>
        <a href="chefBot.jsp">👨‍🍳 Chef AI Queries</a>
    </div>

    <div class="chefCard">
        <img src="https://cdn-icons-png.flaticon.com/512/706/706164.png">
        <h3>Ask Chef AI</h3>
        <p>Get smart cooking suggestions instantly.</p>
        <a href="chefBot.jsp">Open Chef AI →</a>
    </div>

    <div class="footer">
        © CookMate AI Admin<br>
        © 2026 All Rights Reserved
    </div>

</div>

<div class="main">

    <div class="topbar">

        <div class="title">
            <h1>☰ Dashboard</h1>
            <p>Welcome back, Admin Chef 👋</p>
        </div>

        <div class="searchBox">
            <input type="text" placeholder="Search here...">

            <div class="adminProfile">
                <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png">
                <div>
                    <b>Admin Chef</b><br>
                    <small>Administrator</small>
                </div>
            </div>

            <a href="${pageContext.request.contextPath}/adminLogout"
               class="logout">
               Logout
            </a>
        </div>

    </div>

    <div class="cards">

        <div class="card">
            <div class="icon purple">👥</div>
            <h3>Total Users</h3>
            <h1><%= totalUsers %></h1>
            <p>↑ Active records</p>
        </div>

        <div class="card">
            <div class="icon green">💬</div>
            <h3>Total Feedback</h3>
            <h1><%= totalFeedback %></h1>
            <p>↑ User reviews</p>
        </div>

        <div class="card">
            <div class="icon pink">❤</div>
            <h3>Total Favorites</h3>
            <h1><%= totalFavorites %></h1>
            <p>↑ Saved recipes</p>
        </div>

        <div class="card">
            <div class="icon orange">📄</div>
            <h3>Recipe History</h3>
            <h1><%= totalRecipeHistory %></h1>
            <p>↑ Generated recipes</p>
        </div>

        <div class="card">
            <div class="icon blue">🔎</div>
            <h3>Search History</h3>
            <h1><%= totalSearchHistory %></h1>
            <p>↑ User searches</p>
        </div>

    </div>

    <div class="dashboardGrid">

        <div class="panel">
            <h2>Recipe Activity Overview</h2>

            <div class="chart">
                <div class="bar" style="height:45%;"><span>Mon</span></div>
                <div class="bar" style="height:55%;"><span>Tue</span></div>
                <div class="bar" style="height:38%;"><span>Wed</span></div>
                <div class="bar" style="height:70%;"><span>Thu</span></div>
                <div class="bar" style="height:60%;"><span>Fri</span></div>
                <div class="bar" style="height:85%;"><span>Sat</span></div>
                <div class="bar" style="height:75%;"><span>Sun</span></div>
            </div>
        </div>

        <div class="panel">
            <h2>User Summary</h2>

            <div class="summaryItem">
                <p><span>Favorites</span><span><%= totalFavorites %></span></p>
                <div class="progress"><div style="width:70%; background:#ec4899;"></div></div>
            </div>

            <div class="summaryItem">
                <p><span>Searches</span><span><%= totalSearchHistory %></span></p>
                <div class="progress"><div style="width:85%; background:#22c55e;"></div></div>
            </div>

            <div class="summaryItem">
                <p><span>Feedback</span><span><%= totalFeedback %></span></p>
                <div class="progress"><div style="width:55%; background:#7c3aed;"></div></div>
            </div>

            <div class="donut">
                <div class="donutInner">
                    Total<br>
                    <%= totalUsers + totalFeedback + totalFavorites + totalSearchHistory + totalRecipeHistory %>
                </div>
            </div>
        </div>

    </div>

    <div class="tables">

        <div class="panel">
            <h2>Latest Users</h2>

            <table>
                <tr>
                    <th>User</th>
                    <th>Email</th>
                    <th>Status</th>
                </tr>

                <tr>
                    <td>Recent User</td>
                    <td>From Database</td>
                    <td class="status">Active</td>
                </tr>

                <tr>
                    <td>CookMate User</td>
                    <td>User Login</td>
                    <td class="status">Active</td>
                </tr>
            </table>
        </div>

        <div class="panel">
            <h2>Recent Feedback</h2>

            <table>
                <tr>
                    <th>User</th>
                    <th>Feedback</th>
                    <th>Rating</th>
                </tr>

                <tr>
                    <td>User</td>
                    <td>Great recipe suggestions</td>
                    <td class="stars">★★★★★</td>
                </tr>

                <tr>
                    <td>User</td>
                    <td>Helpful cooking assistant</td>
                    <td class="stars">★★★★☆</td>
                </tr>
            </table>
        </div>

    </div>

    <div class="recipeSection">

        <h2>Popular Recipe Searches</h2><br>

        <div class="recipeCards">

            <div class="recipeCard">
                <img src="https://images.unsplash.com/photo-1565557623262-b51c2513a641">
                <div>
                    <span class="tag">Veg</span>
                    <h3>Paneer Butter Masala</h3>
                    <p>Popular Search</p>
                </div>
            </div>

            <div class="recipeCard">
                <img src="https://images.unsplash.com/photo-1513104890138-7c749659a591">
                <div>
                    <span class="tag">Veg</span>
                    <h3>Veg Pizza</h3>
                    <p>Popular Search</p>
                </div>
            </div>

            <div class="recipeCard">
                <img src="https://images.unsplash.com/photo-1589302168068-964664d93dc0">
                <div>
                    <span class="tag">Non-Veg</span>
                    <h3>Chicken Biryani</h3>
                    <p>Popular Search</p>
                </div>
            </div>

            <div class="recipeCard">
                <img src="https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8">
                <div>
                    <span class="tag">Veg</span>
                    <h3>Masala Dosa</h3>
                    <p>Popular Search</p>
                </div>
            </div>

            <div class="recipeCard">
                <img src="https://images.unsplash.com/photo-1578985545062-69928b1d9587">
                <div>
                    <span class="tag">Veg</span>
                    <h3>Chocolate Cake</h3>
                    <p>Popular Search</p>
                </div>
            </div>

        </div>

    </div>

    <div class="quickActions">

        <a href="usersList.jsp">👥 Manage Users</a>
        <a href="feedbackList.jsp">💬 View Feedback</a>
        <a href="favorites.jsp">❤ View Favorites</a>
        <a href="index.jsp">🏠 Home</a>

    </div>

</div>

</body>
</html>