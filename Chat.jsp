<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String userPhone = (String) session.getAttribute("userPhone");
    String chatWith = request.getParameter("with");
    String postTitle = request.getParameter("title");
    if (userPhone == null) response.sendRedirect("login.html");
%>
<!doctype html>
<html lang="en">
<head>
    <title>Chat with <%= chatWith %></title>
    <link rel="stylesheet" href="assets/css/style-liberty.css">
    <style>
        .chat-container { height: 400px; overflow-y: auto; border: 1px solid #eee; padding: 20px; background: #f9f9f9; border-radius: 10px; }
        .msg-me { text-align: right; background: var(--primary); color: white; margin-left: 20%; padding: 10px; border-radius: 10px 10px 0 10px; margin-bottom: 10px; }
        .msg-them { text-align: left; background: #ddd; margin-right: 20%; padding: 10px; border-radius: 10px 10px 10px 0; margin-bottom: 10px; }
    </style>
</head>
<body>

    <div class="container py-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
    <form action="BlockUserAction.jsp" method="post" onsubmit="return confirm('Block this user?')">
        <input type="hidden" name="targetPhone" value="<%= chatWith %>">
        <button type="submit" class="btn btn-sm btn-danger">Block User</button>
    </form>
    </div>
        <h4 class="section-title">Conversation regarding: <%= postTitle %></h4>
        <div class="chat-container">
            <%
                try {
                    Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
                    String sql = "SELECT * FROM MESSAGES WHERE (SENDER_PHONE=? AND RECEIVER_PHONE=?) OR (SENDER_PHONE=? AND RECEIVER_PHONE=?) ORDER BY SENT_DATE ASC";
                    PreparedStatement ps = conn.prepareStatement(sql);
                    ps.setString(1, userPhone); ps.setString(2, chatWith);
                    ps.setString(3, chatWith); ps.setString(4, userPhone);
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
                        String cssClass = rs.getString("SENDER_PHONE").equals(userPhone) ? "msg-me" : "msg-them";
            %>
                        <div class="<%= cssClass %>">
                            <p><%= rs.getString("MESSAGE_TEXT") %></p>
                            <small><%= rs.getTimestamp("SENT_DATE") %></small>
                        </div>
            <%      }
                    conn.close();
                } catch(Exception e) { out.println(e.getMessage()); }
            %>
        </div>
        
        <form action="SendMessageAction.jsp" method="post" class="mt-3">
            <input type="hidden" name="receiverPhone" value="<%= chatWith %>">
            <input type="hidden" name="postTitle" value="<%= postTitle %>">
            <div class="input-group">
                <textarea name="message" class="form-control" placeholder="Type a reply..." required></textarea>
                <button type="submit" class="btn btn-primary">Send</button>
            </div>
        </form>
    </div>
</body>
</html>