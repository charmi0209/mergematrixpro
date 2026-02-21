<%
    String enteredOtp = request.getParameter("otp");
    String sessionOtp = (String) session.getAttribute("userOTP");

    if (enteredOtp != null && enteredOtp.equals(sessionOtp)) {
        out.print("valid"); // Sent back to AJAX to unlock the form
    } else {
        out.print("invalid");
    }
%>