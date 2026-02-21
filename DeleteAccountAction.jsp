<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 1. Security check: Ensure the user is actually logged in
    String userPhone = (String) session.getAttribute("userPhone");
    String confirmPhone = request.getParameter("confirmPhone");

    if (userPhone == null) {
        response.sendRedirect("login.html");
        return;
    }

    // 2. Verification: Ensure the typed phone number matches the session phone number
    if (userPhone.equals(confirmPhone)) {
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
            
            // 3. Delete from USERS table
            // Note: If you have foreign keys, you may need to delete posts/messages first 
            // or ensure your DB has 'ON DELETE CASCADE' enabled.
            String sql = "DELETE FROM USERS WHERE PHONE = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, userPhone);
            
            int result = ps.executeUpdate();
            
            if (result > 0) {
                // 4. Cleanup: Invalidate session and redirect to home
                session.invalidate();
                out.println("<script>");
                out.println("alert('Your account and data have been permanently deleted.');");
                out.println("window.location.href='index.html';");
                out.println("</script>");
            } else {
                out.println("<script>alert('Error: Account not found.'); window.location.href='Settings.jsp';</script>");
            }
            
            conn.close();
        } catch (Exception e) {
            out.println("<script>alert('Database Error: " + e.getMessage() + "'); window.location.href='Settings.jsp';</script>");
        }
    } else {
        // If the typed phone doesn't match the logged-in phone
        out.println("<script>");
        out.println("alert('Confirmation failed! The phone number you typed does not match your account.');");
        out.println("window.location.href='Settings.jsp';");
        out.println("</script>");
    }
%>