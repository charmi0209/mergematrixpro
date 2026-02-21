<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Invalidate the session to clear all attributes like userPhone, userName, etc.
    session.invalidate();
    
    // Provide a small alert and redirect back to the home or login page
%>
<script>
    alert("You have been logged out successfully.");
    window.location.href = "index.html";
</script>