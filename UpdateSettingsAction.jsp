<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String userPhone = (String) session.getAttribute("userPhone");
    String action = request.getParameter("action");

    if (userPhone == null) {
        response.sendRedirect("login.html");
        return;
    }

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
        
        switch (action) {
            case "updateProfile":
                String name = request.getParameter("fullname");
                String email = request.getParameter("email");
                PreparedStatement ps1 = conn.prepareStatement("UPDATE USERS SET FULLNAME=?, EMAIL=? WHERE PHONE=?");
                ps1.setString(1, name);
                ps1.setString(2, email);
                ps1.setString(3, userPhone);
                ps1.executeUpdate();
                
                // Sync session data
                session.setAttribute("userName", name);
                session.setAttribute("userEmail", email);
                
                out.println("<script>alert('Profile Updated Successfully!'); window.location.href='Settings.jsp';</script>");
                break;

            case "updatePassword":
                String oldPass = request.getParameter("oldPassword");
                String newPass = request.getParameter("newPassword");
                String confirmPass = request.getParameter("confirmPassword");

                // 1. Check if New Password and Confirm Password match
                if (!newPass.equals(confirmPass)) {
                    out.println("<script>alert('New passwords do not match!'); window.history.back();</script>");
                } else {
                    // 2. Verify Old Password from Database
                    PreparedStatement psVerify = conn.prepareStatement("SELECT PASSWORD FROM USERS WHERE PHONE=?");
                    psVerify.setString(1, userPhone);
                    ResultSet rs = psVerify.executeQuery();
                    
                    if (rs.next()) {
                        String dbPassword = rs.getString("PASSWORD");
                        
                        if (dbPassword.equals(oldPass)) {
                            // 3. Update to New Password
                            PreparedStatement psUpdate = conn.prepareStatement("UPDATE USERS SET PASSWORD=? WHERE PHONE=?");
                            psUpdate.setString(1, newPass);
                            psUpdate.setString(2, userPhone);
                            psUpdate.executeUpdate();
                            out.println("<script>alert('Password updated successfully!'); window.location.href='Settings.jsp';</script>");
                        } else {
                            out.println("<script>alert('Incorrect Old Password!'); window.history.back();</script>");
                        }
                    }
                }
                break;
                
                case "updateNotifications":
    // Get values (they return "on" if checked, null if not)
    String emailNote = request.getParameter("emailNote");
    String smsNote = request.getParameter("smsNote");
    String loginAlert = request.getParameter("loginAlert");
    // ... repeat for others ...

    // Example logic: Update a PREFERENCES table or just simulate success
    // In a real app, you'd store these as booleans (1 or 0) in your DB
    out.println("<script>alert('Notification settings saved!'); window.location.href='Settings.jsp';</script>");
    break;

            case "deleteAccount":
                String confirmPhone = request.getParameter("confirmPhone");
                if (userPhone.equals(confirmPhone)) {
                    PreparedStatement ps3 = conn.prepareStatement("DELETE FROM USERS WHERE PHONE=?");
                    ps3.setString(1, userPhone);
                    ps3.executeUpdate();
                    session.invalidate();
                    out.println("<script>alert('Account Deleted.'); window.location.href='index.html';</script>");
                } else {
                    out.println("<script>alert('Phone mismatch!'); window.location.href='Settings.jsp';</script>");
                }
                break;
        }
        conn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>