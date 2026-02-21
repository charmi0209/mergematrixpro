<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String senderPhone = (String) session.getAttribute("userPhone");
    String receiverPhone = request.getParameter("receiverPhone");
    String message = request.getParameter("message");
    String postTitle = request.getParameter("postTitle"); 

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");

        // 1. Check if the receiver has blocked this sender
        String checkBlockSql = "SELECT * FROM BLOCKED_USERS WHERE BLOCKER_PHONE = ? AND BLOCKED_PHONE = ?";
        PreparedStatement checkPs = conn.prepareStatement(checkBlockSql);
        checkPs.setString(1, receiverPhone);
        checkPs.setString(2, senderPhone);
        ResultSet rsBlock = checkPs.executeQuery();

        if (rsBlock.next()) {
            // If a record exists, the sender is blocked
            out.println("<script>alert('Message failed: You have been blocked by this user.'); window.history.back();</script>");
        } else {
            String sql = "INSERT INTO MESSAGES (SENDER_PHONE, RECEIVER_PHONE, MESSAGE_TEXT, POST_TITLE) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, senderPhone); 
            ps.setString(2, receiverPhone); 
            ps.setString(3, message); 
            ps.setString(4, postTitle); 
            
            ps.executeUpdate(); 
            
            // Fixed encoding and redirecting back to the chat view
            String encodedTitle = java.net.URLEncoder.encode(postTitle, "UTF-8");
            out.println("<script>alert('Message Sent!'); window.location.href='Chat.jsp?with=" + receiverPhone + "&title=" + encodedTitle + "';</script>");
        }
        
        conn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage()); 
    }
%>