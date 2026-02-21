<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Security check: Ensure user is logged in 
    String userPhone = (String) session.getAttribute("userPhone");
    if (userPhone == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>MergeMatrixPro - My Profile</title>
    <link href="http://fonts.googleapis.com/css2?family=Raleway:wght@300;400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style-liberty.css">
    <style>
        .profile-card { background: #fff; padding: 30px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border-bottom: 5px solid var(--primary); }
        .post-card { background: #fff; border: 1px solid #eee; border-radius: 10px; margin-bottom: 20px; transition: 0.3s; }
        .post-card:hover { box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .btn-delete { color: #fff; background: #dc3545; border: none; padding: 5px 15px; border-radius: 5px; font-size: 14px; }
        .msg-bubble { background: #f8f9fa; padding: 15px; border-radius: 10px; border-left: 4px solid var(--primary); margin-bottom: 10px; }
        .section-title { font-weight: 700; border-bottom: 2px solid var(--primary); display: inline-block; margin-bottom: 25px; padding-bottom: 5px; }
    </style>
</head>
<body>
    <header id="site-header" class="fixed-top">
        <div class="container">
            <nav class="navbar navbar-expand-lg stroke px-0">
                <h1><a class="navbar-brand" href="index.html"><i class="fab fa-mastodon"></i>ergeMatrix<span>Pro</span></a></h1>
                <div class="collapse navbar-collapse" id="navbarTogglerDemo02">
                    <ul class="navbar-nav ml-lg-auto">
                         <li class="nav-item"><a class="nav-link" href="Settings.jsp">Settings</a></li>

                        <li class="nav-item"><a class="nav-link" href="Dashboard.jsp">Dashboard</a></li>
                        <li class="nav-item active"><a class="nav-link" href="Profile.jsp">My Profile</a></li>
                    </ul>
                </div>
            </nav>
        </div>
    </header>

    <section class="inner-banner py-5"></section>

    <div class="container py-lg-5">
        <div class="row">
            <div class="col-lg-4">
                <div class="profile-card text-center">
                    <img src="assets/images/user.png" class="rounded-circle mb-3" width="100" alt="user">
                    <h3><%= session.getAttribute("userName") %></h3>
                    <p class="text-muted"><%= userPhone %></p>
                    <p><%= session.getAttribute("userEmail") %></p>
                    <hr>
                    <a href="PostAd.jsp" class="btn btn-style w-100">Post New Ad</a>
                </div>
                
                <div class="profile-card mt-4">
                    <h5 class="section-title">Inbox</h5>
                    <%
                        try {
                            Connection connMsg = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");

                            // This new SQL groups messages so you see conversations instead of individual alerts
                            String sqlMsg = "SELECT m1.*, u.FULLNAME FROM MESSAGES m1 " +
                                            "JOIN USERS u ON (m1.SENDER_PHONE = u.PHONE) " +
                                            "WHERE m1.ID IN (SELECT MAX(ID) FROM MESSAGES WHERE RECEIVER_PHONE = ? OR SENDER_PHONE = ? GROUP BY SENDER_PHONE, RECEIVER_PHONE) " +
                                            "ORDER BY m1.SENT_DATE DESC";

                            PreparedStatement psMsg = connMsg.prepareStatement(sqlMsg);
                            psMsg.setString(1, userPhone);
                            psMsg.setString(2, userPhone);
                            ResultSet rsMsg = psMsg.executeQuery();

                            while(rsMsg.next()) {
                                // Determine if the person you are talking to is the sender or the receiver
                                String otherParty = rsMsg.getString("SENDER_PHONE").equals(userPhone) ? 
                                                    rsMsg.getString("RECEIVER_PHONE") : rsMsg.getString("SENDER_PHONE");
                    %>
                <div class="msg-bubble shadow-sm mb-3 p-3">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <small class="badge badge-secondary mb-2">Re: <%= rsMsg.getString("POST_TITLE") %></small><br>
                            <strong style="color: var(--primary);"><%= rsMsg.getString("FULLNAME") %></strong>
                        </div>
                        <a href="DeleteMessageAction.jsp?id=<%= rsMsg.getString("ID") %>" 
                           class="text-danger" 
                           onclick="return confirm('Delete this conversation entry?')">
                            <i class="fas fa-trash-alt"></i>
                        </a>
                    </div>
                    <p class="small mt-2 mb-1 text-truncate"><%= rsMsg.getString("MESSAGE_TEXT") %></p>

                    <a href="Chat.jsp?with=<%= otherParty %>&title=<%= java.net.URLEncoder.encode(rsMsg.getString("POST_TITLE"), "UTF-8") %>" 
                       class="btn btn-sm btn-outline-primary mt-2">Open Conversation</a>
                </div>
                    <%
                            }
                            connMsg.close();
                        } catch (Exception e) { 
                            out.println("<p class='small text-muted'>No conversations yet.</p>"); 
                        }
                    %>
                </div>
                
            </div>

<div class="col-lg-8">
    <h4 class="section-title">My Ads</h4>
    <%
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
            
            // --- SECTION 1: FREELANCE POSTS ---
            String sqlFree = "SELECT * FROM FREELANCE_POSTS WHERE PHONE=?";
            PreparedStatement psFree = conn.prepareStatement(sqlFree);
            psFree.setString(1, userPhone);
            ResultSet rsFree = psFree.executeQuery();
            
            while(rsFree.next()){
                String status = rsFree.getString("STATUS");
    %>
                <div class="post-card p-3">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h5 class="mb-1">
                                <%= rsFree.getString(2) %> <span class="badge <%= "Active".equals(status) ? "badge-success" : "badge-secondary" %>">
                                    <%= status %>
                                </span>
                            </h5>
                            <p class="small text-muted mb-0"><%= rsFree.getString("PRICE") %></p>
                        </div>
                        <div class="d-flex">
                            <% if("Active".equals(status)) { %>
                                <form action="UpdateStatusAction.jsp" method="post" class="mr-2">
                                    <input type="hidden" name="postId" value="<%= rsFree.getString("ID") %>">
                                    <input type="hidden" name="type" value="freelance"> 
                                    <button type="submit" class="btn btn-sm btn-outline-success">Mark Completed</button>
                                </form>
                            <% } %>
                            <form action="DeletePostAction.jsp" method="post">
                                <input type="hidden" name="postId" value="<%= rsFree.getString("ID") %>">
                                <input type="hidden" name="type" value="freelance">
                                <button type="submit" class="btn-delete" onclick="return confirm('Delete this post?')">Delete</button>
                            </form>
                        </div>
                    </div>
                </div>
    <%
            }

            // --- SECTION 2: PRODUCT POSTS ---
            String sqlProd = "SELECT * FROM PRODUCT_POSTS WHERE PHONE=?";
            PreparedStatement psProd = conn.prepareStatement(sqlProd);
            psProd.setString(1, userPhone);
            ResultSet rsProd = psProd.executeQuery();
            
            while(rsProd.next()){
                String status = rsProd.getString("STATUS");
    %>
                <div class="post-card p-3">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h5 class="mb-1">
                                <%= rsProd.getString(2) %> <span class="badge <%= "Active".equals(status) ? "badge-success" : "badge-secondary" %>">
                                    <%= status %>
                                </span>
                            </h5>
                            <p class="small text-muted mb-0"><%= rsProd.getString("PRICE") %></p>
                        </div>
                        <div class="d-flex">
                            <% if("Active".equals(status)) { %>
                                <form action="UpdateStatusAction.jsp" method="post" class="mr-2">
                                    <input type="hidden" name="postId" value="<%= rsProd.getString("ID") %>">
                                    <input type="hidden" name="type" value="product">
                                    <button type="submit" class="btn btn-sm btn-outline-success">Mark Sold</button>
                                </form>
                            <% } %>
                            <form action="DeletePostAction.jsp" method="post">
                                <input type="hidden" name="postId" value="<%= rsProd.getString("ID") %>">
                                <input type="hidden" name="type" value="product">
                                <button type="submit" class="btn-delete" onclick="return confirm('Delete this post?')">Delete</button>
                            </form>
                        </div>
                    </div>
                </div>
    <%
            }
            conn.close();
        } catch (Exception e) { 
            out.println("<p class='text-danger'>Error loading ads: " + e.getMessage() + "</p>"); 
        }
    %>
</div>


        </div>
    </div>

    <footer class="w3l-footer-29-main">
        <div class="container py-lg-4 text-center">
            <p class="copy-footer-29">© 2026 MergeMatrixPro. Design by Batch_4_CSE_Java_NIVUNALabs</p>
        </div>
    </footer>
</body>
</html>