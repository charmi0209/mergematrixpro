<%@page import="java.sql.*"%>
<%
    String userPhone = (String) session.getAttribute("userPhone");
    String blockPhone = request.getParameter("targetPhone");

    if (userPhone != null && blockPhone != null) {
        try {
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
            String sql = "INSERT INTO BLOCKED_USERS (BLOCKER_PHONE, BLOCKED_PHONE) VALUES (?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, userPhone);
            ps.setString(2, blockPhone);
            ps.executeUpdate();
            conn.close();
            out.println("<script>alert('User Blocked'); window.location.href='Profile.jsp';</script>");
        } catch (Exception e) { response.sendRedirect("Profile.jsp"); }
    }
%>