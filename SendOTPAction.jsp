<%@page import="java.util.Properties"%>
<%@page import="javax.mail.*"%>
<%@page import="javax.mail.internet.*"%>
<%@page import="java.util.Random"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Get the email from the AJAX request
    String email = request.getParameter("email");
    
    if (email != null && !email.trim().isEmpty()) {
        // 1. Generate a 6-digit random OTP
        Random rand = new Random();
        int otpValue = 100000 + rand.nextInt(900000);
        
        // 2. Store the OTP in the session for verification later
        session.setAttribute("userOTP", String.valueOf(otpValue));
        
        // 3. Email Server Configuration (SMTP)
        final String fromEmail = "mergematrixpro@gmail.com"; // Your Gmail
        final String appPassword = "mergematrixpro1289"; // Your 16-character App Password
        String host = "smtp.gmail.com";

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", host);
        props.put("mail.smtp.port", "587");

        // 4. Create the session and authenticate
        Session mailSession = Session.getInstance(props, new javax.mail.Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, appPassword);
            }
        });

        try {
            // 5. Compose the Message
            Message message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
            message.setSubject("MergeMatrixPro: Email Verification Code");
            
            String htmlContent = "<h2>Welcome to MergeMatrixPro</h2>"
                               + "<p>Your One-Time Password (OTP) for registration is:</p>"
                               + "<h1 style='color: #ff4c4c;'>" + otpValue + "</h1>"
                               + "<p>This code will expire shortly. Do not share this with anyone.</p>";
            
            message.setContent(htmlContent, "text/html");

            // 6. Send the Email
            Transport.send(message);
            
            // Return success to the AJAX call in register.html
            out.print("success"); 
            
        } catch (MessagingException e) {
            e.printStackTrace();
            out.print("error: " + e.getMessage());
        }
    } else {
        out.print("invalid_email");
    }
%>