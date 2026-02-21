<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Retrieving data from PostAd.jsp form fields [cite: 121, 124, 126]
    String productName = request.getParameter("productname");
    String condition = request.getParameter("productcondition");
    String description = request.getParameter("description");
    String place = request.getParameter("place");
    String price = request.getParameter("price");
    String fullname = request.getParameter("fullname");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB", "scet", "scet");
        
        String sql = "INSERT INTO PRODUCT_POSTS (PRODUCT_NAME, CONDITION, DESCRIPTION, PLACE, PRICE, FULLNAME, EMAIL, PHONE, STATUS) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, productName);
        ps.setString(2, condition);
        ps.setString(3, description);
        ps.setString(4, place);
        ps.setString(5, price);
        ps.setString(6, fullname);
        ps.setString(7, email);
        ps.setString(8, phone);
        ps.setString(9, "Active");
        
        int row = ps.executeUpdate();
        if (row > 0) {
            out.println("<script>alert('Product Ad Posted Successfully!'); window.location.href='Dashboard.jsp';</script>");
        } else {
            out.println("<script>alert('Failed to post ad. Try again.'); window.location.href='PostAd.jsp';</script>");
        }
        conn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>