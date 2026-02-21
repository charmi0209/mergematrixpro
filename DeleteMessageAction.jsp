<%@page import="java.sql.*"%>
<%
    String msgId = request.getParameter("id");
    String userPhone = (String) session.getAttribute("userPhone");

    try {
        Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
        String sql = "DELETE FROM MESSAGES WHERE ID = ? AND RECEIVER_PHONE = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(msgId));
        ps.setString(2, userPhone);
        ps.executeUpdate();
        response.sendRedirect("Profile.jsp");
        conn.close();
    } catch (Exception e) { response.sendRedirect("Profile.jsp"); }
%>