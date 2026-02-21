<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("userPhone") == null) {
        response.sendRedirect("login.html");
    }
%>
<!doctype html>
<html lang="en">


<!-- Mirrored from p.w3layouts.com/demos_new/template_demo/01-06-2021/marketplace-liberty-demo_Free/1099613927/web/about.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 19 Jan 2026 17:59:02 GMT -->
<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>MergeMatrixPro</title>
    <!-- google-fonts -->
    <link
        href="http://fonts.googleapis.com/css2?family=Raleway:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&amp;display=swap"
        rel="stylesheet">
    <!-- //google-fonts -->
    <!-- Font-Awesome-Icons-CSS -->
    <link rel="stylesheet" href="assets/css/fontawesome-all.min.html">
    <!-- Template CSS Style link -->
    <link rel="stylesheet" href="assets/css/style-liberty.css">
</head>

<body>
    <!--header-->
    <header id="site-header" class="fixed-top">
        <div class="container">
            <nav class="navbar navbar-expand-lg stroke px-0">
                <h1>
                    <a class="navbar-brand" href="index.html">
                        <i class="fab fa-mastodon"></i>ergeMatrix<span>Pro</span>
                    </a>
                </h1>
                <!-- if logo is image enable this   
    <a class="navbar-brand" href="#index.html">
        <img src="image-path" alt="Your logo" title="Your logo" style="height:35px;" />
    </a> -->
                <button class="navbar-toggler  collapsed bg-gradient" type="button" data-toggle="collapse"
                    data-target="#navbarTogglerDemo02" aria-controls="navbarTogglerDemo02" aria-expanded="false"
                    aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon fa icon-expand fa-bars"></span>
                    <span class="navbar-toggler-icon fa icon-close fa-times"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarTogglerDemo02">
                    <ul class="navbar-nav ml-lg-auto">

                        <li class="nav-item">
                            <a class="nav-link" href="Profile.jsp">My Profile</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#gotomarketfeed">Go to Market Feed</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#gotofreelancefeed">Go to Freelance Feed</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Logout.jsp">Logout</a>
                        </li>
                        <!-- search button -->
                        <div class="search-right ml-xl-3 ml-1 mr-xl-1">
    <form action="Dashboard.jsp" method="GET" class="search-box position-relative" onsubmit="return handleSearchJump(this);">
        <input type="search" placeholder="Enter Keyword" name="search" id="searchInput"
               value="<%= (request.getParameter("search") != null) ? request.getParameter("search") : "" %>"
               class="search-popup">
        
        <button type="submit" class="btn search-btn"><i class="fa fa-search" aria-hidden="true"></i></button>
        
        <% if (request.getParameter("search") != null && !request.getParameter("search").trim().isEmpty()) { %>
            <a href="Dashboard.jsp" class="clear-search-link" 
               style="position: absolute; right: 45px; top: 50%; transform: translateY(-50%); color: #ff4c4c; font-weight: bold; font-size: 11px;">
               CLEAR
            </a>
        <% } %>
    </form>
</div>
                        <!-- //search button -->
                    </ul>
                </div>
                <!-- //search button -->
                <!-- toggle switch for light and dark theme -->
                <div class="cont-ser-position">
                    <nav class="navigation">
                        <div class="theme-switch-wrapper">
                            <label class="theme-switch" for="checkbox">
                                <input type="checkbox" id="checkbox">
                                <div class="mode-container">
                                    <i class="gg-sun"></i>
                                    <i class="gg-moon"></i>
                                </div>
                            </label>
                        </div>
                    </nav>
                </div>
                <!-- //toggle switch for light and dark theme -->
            </nav>
        </div>
    </header>
    <!--//header-->

    <!-- inner banner -->
    <!-- //inner banner -->
<div style="margin: 8px auto; display: block; text-align:center;">

<!---728x90--->
 
</div>
    <!-- about block -->
    <section class="w3l-servicesblock py-5">
        <div class="container py-lg-5 py-4">
            <div class="row pt-xl-5 pt-lg-0 pt-5 pb-xl-4 align-items-center">
                <div class="col-lg-6 position-relative home-block-3-left">
                    <div class="position-relative">
                        <img src="assets/images/home2.jpg" alt="" class="img-fluid radius-image">
                    </div>
                </div>
                <div class="col-xl-5 col-lg-6 offset-xl-1 mt-lg-0 mt-5">
                    <h3 class="title-style">Freelance Frameworks & Marketplace Services</h3>
                    <p class="mt-lg-4 mt-3 mb-sm-5 mb-4">Post your ad for free and connect instantly with skilled freelancers, agencies, and clients looking for your services. 
  Showcase your expertise, build your reputation, and grow your business in a trusted marketplace designed to empower professionals.</p>
                    <div class="two-grids mt-md-0 mt-md-5 mt-4">
                        <div class="grids_info">
                            <i class="fas fa-user-clock primary-clr-bg"></i>
                            <div class="detail">
                                <h4><a href="PostAd.jsp">Freelancer<i class="fas fa-arrow-right" style="margin-left:6px;"></i></a></h4>
                                <p>Post an advertisement and be a part of a thriving community of professionals. </p>
                            </div>
                        </div>
                        <div class="grids_info mt-sm-5 mt-4">
                            <i class="fas fa-laptop-house green-clr-bg"></i>
                            <div class="detail">
                                <h4><a href="PostAd.jsp">Post an Ad to Marketplace<i class="fas fa-arrow-right" style="margin-left:6px;"></i></a></h4>
                                <p>Share or Sell your products with ease and reach the right audience.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- //about block -->
<div style="margin: 8px auto; display: block; text-align:center;">

<!---728x90--->
 
</div>
    <!-- stats -->

    <!-- //stats -->
<div style="margin: 8px auto; display: block; text-align:center;">

<!---728x90--->
 
</div>
    <!-- team -->

    <!-- team -->
    <section class="w3l-grids-block-5 py-5" id="gotomarketfeed">
        <div class="container py-md-5 py-4">
            <div class="title-heading-w3 mx-auto text-center mb-sm-5 mb-4 pb-xl-4" style="max-width:600px">
                <h3 class="title-style mb-2">Market Feed</h3>

            </div>
            <div class="row justify-content-center">
                
                
                
                <%
    String search = request.getParameter("search");
    // Base query
    String productSql = "SELECT * FROM PRODUCT_POSTS WHERE STATUS = 'Active'";

    // If searching, append using AND (not WHERE)
    if (search != null && !search.trim().isEmpty()) {
        productSql += " AND (LOWER(PRODUCT_NAME) LIKE ? "
                   + " OR LOWER(CONDITION) LIKE ? "
                   + " OR LOWER(DESCRIPTION) LIKE ? "
                   + " OR LOWER(PLACE) LIKE ?)";
    }

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB","scet","scet");
        
        // Use PreparedStatement to fix syntax and handle special characters like (')
        PreparedStatement psProd = con.prepareStatement(productSql);
        
        if (search != null && !search.trim().isEmpty()) {
            String queryTerm = "%" + search.toLowerCase() + "%";
            psProd.setString(1, queryTerm);
            psProd.setString(2, queryTerm);
            psProd.setString(3, queryTerm);
            psProd.setString(4, queryTerm);
        }
        
        ResultSet rs = psProd.executeQuery();
        boolean hasProducts = false;
        while(rs.next()){ 
            hasProducts = true;
%>
                <div class="col-lg-4 col-md-6 mt-md-0 mt-5">
                    <div class="blog-card-single">
                        <div class="grids5-info">
                            <div class="blog-info">
                                <%
                                    String condition = rs.getString(3); // Retrieves "Brand New", "Used", etc.
                                    String badgeClass = "badge-info"; // Default blue

                                    if ("Brand New".equalsIgnoreCase(condition)) {
                                        badgeClass = "badge-success"; // Green for new
                                    } else if ("Used".equalsIgnoreCase(condition)) {
                                        badgeClass = "badge-warning"; // Yellow/Orange for used
                                    } else if ("Refurbished".equalsIgnoreCase(condition)) {
                                        badgeClass = "badge-primary"; // Theme Red for refurbished
                                    }
                                %>
                                <span class="badge <%=badgeClass%>" style="padding: 5px 10px; border-radius: 4px; font-size: 12px;">
                                    <i class="fas fa-tag mr-1"></i> <%=condition%>
                                </span>
                                <h4><a href="#"><%=rs.getString(2)%></a></h4>
                                <p><%=rs.getString(4)%></p><br>
                                <div class="d-flex align-items-center justify-content-between mb-3">
                                    <a class="d-flex align-items-center" href="#blog" title="23k followers">
                                        <i class="fas fa-user"></i><span class="small ml-2"><%=rs.getString(7)%></span>
                                    </a>
                                    
                                    <p class="date-text"><i class="far fa-calendar-alt mr-1"></i><%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(rs.getTimestamp(10)) %></p>
                                    <p class="date-text"><i class="fas fa-map-marker-alt mr-1"></i><%=rs.getString(5)%></p>
                                </div>
                                <button class="btn btn-style btn-primary mt-3" 
                                        onclick="openContactModal('<%=rs.getString("PHONE")%>', '<%=rs.getString("FULLNAME")%>', '<%=rs.getString("PRODUCT_NAME")%>')">
                                    Contact Seller
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <% 
        } // End of while loop
        if(!hasProducts) { 
            out.println("<div class='col-12'><p class='text-center'>No products found matching your search.</p></div>"); 
        }
        
        rs.close(); 
        psProd.close(); // CHANGE 'st.close()' TO 'psProd.close()'
        con.close();
    } catch(Exception e) { 
        out.println("<p style='color:red;'>Product Error: " + e.getMessage() + "</p>"); 
    }
%>
                
                
                
            </div>
            <!-- pagination -->
            <div class="pagination-style text-center mt-5">
                <ul>
                    <li> <a href="#none" class="not-allowed" disabled="">
                            <span class="fa fa-angle-double-left" aria-hidden="true"></span>
                        </a>
                    </li>
                    <li><a class="active" href="#page">1</a></li>
                    <li>
                        <a href="#page">2</a>
                    </li>
                    <li>
                        <a href="#page">3</a>
                    </li>
                    <li>
                        <a href="#page"><span class="fa fa-angle-double-right" aria-hidden="true"></span>
                        </a>
                    </li>
                </ul>
            </div>
            <!-- //pagination -->
        </div>
    </section>
        <section class="w3l-grids-block-5 py-5" id="gotofreelancefeed">
        <div class="container py-md-5 py-4">
            <div class="title-heading-w3 mx-auto text-center mb-sm-5 mb-4 pb-xl-4" style="max-width:600px">
                <h3 class="title-style mb-2">Freelancers</h3>

            </div>
            <div class="row justify-content-center">
                
                
                
               <%
    // Base query already has one WHERE
    String freelanceSql = "SELECT * FROM FREELANCE_POSTS WHERE STATUS = 'Active'";

    // If searching, append using AND (not WHERE)
    if (search != null && !search.trim().isEmpty()) {
        freelanceSql += " AND (LOWER(SERVICE_NAME) LIKE ? "
                    + " OR LOWER(CATEGORY) LIKE ? "
                    + " OR LOWER(DESCRIPTION) LIKE ? "
                    + " OR LOWER(PLACE) LIKE ? "
                    + " OR LOWER(PRICE) LIKE ?)";
    }

    try {
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/MergeMatrixPro_DB","scet","scet");
        
        // Use PreparedStatement (ps) instead of Statement (st)
        PreparedStatement ps = con.prepareStatement(freelanceSql);

        if (search != null && !search.trim().isEmpty()) {
            String queryTerm = "%" + search.toLowerCase() + "%";
            // Fill all 5 '?' placeholders with the search term
            for(int i=1; i<=5; i++) {
                ps.setString(i, queryTerm);
            }
        }

        ResultSet rs = ps.executeQuery();

        boolean hasFreelancers = false;
        while(rs.next()){ 
            hasFreelancers = true;
%>
                
                
                <div class="col-lg-4 col-md-6 mt-md-0 mt-5">
                    <div class="blog-card-single">
                        <div class="grids5-info">
                            <div class="blog-info">
                                <h5><a href="blog-single.html" class="green-clr-bg"><%=rs.getString(3)%></a></h5>
                                <h4><a href="blog-single.html"><%=rs.getString(2)%></a></h4>
                                <p><%=rs.getString(4)%></p><br>
                                <div class="d-flex align-items-center justify-content-between mb-3">
                                    <a class="d-flex align-items-center" href="#blog" title="23k followers">
                                        <i class="fas fa-user"></i><span class="small ml-2"><%=rs.getString(7)%></span>
                                    </a>
                                    <p class="date-text"><i class="far fa-calendar-alt mr-1"></i><%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(rs.getTimestamp(10)) %></p>
                                    <p class="date-text"><i class="fas fa-map-marker-alt mr-1"></i><%=rs.getString(5)%></p>
                                </div>
                                <button class="btn btn-style btn-primary mt-3" 
                                        onclick="openContactModal('<%=rs.getString("PHONE")%>', '<%=rs.getString("FULLNAME")%>', '<%=rs.getString("SERVICE_NAME")%>')">
                                    Contact Freelancer
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <% 
                        }
                        if(!hasFreelancers) { out.println("<p class='text-center'>No freelancers found matching your search.</p>"); }
                        rs.close(); ps.close(); con.close();
                    } catch(Exception e) { out.println(e.getMessage()); }
                %>
                
                

            </div>
            <!-- pagination -->
            <div class="pagination-style text-center mt-5">
                <ul>
                    <li> <a href="#none" class="not-allowed" disabled="">
                            <span class="fa fa-angle-double-left" aria-hidden="true"></span>
                        </a>
                    </li>
                    <li><a class="active" href="#page">1</a></li>
                    <li>
                        <a href="#page">2</a>
                    </li>
                    <li>
                        <a href="#page">3</a>
                    </li>
                    <li>
                        <a href="#page"><span class="fa fa-angle-double-right" aria-hidden="true"></span>
                        </a>
                    </li>
                </ul>
            </div>
            <!-- //pagination -->
        </div>
    </section>
    <!-- testimonials section -->

    <!-- //testimonials section -->

    <!-- footer -->
    <footer class="w3l-footer-29-main">
        <div class="footer-29 py-5">
            <div class="container py-lg-4">
                <div class="row footer-top-29">

                    <div class="col-lg-3 footer-contact-list mt-lg-0 mt-md-5 mt-4">
                        <!-- copyright -->
                        <p class="copy-footer-29 mt-4">© 2026 <a>MergeMatrixPro</a>. Design by <a>Batch_7_CSE_Java</a>_NIVUNALabs</p>
                    </div>
                </div>
            </div>
        </div>
    </footer>
    <!-- //footer -->

    <!-- Js scripts -->
    <!-- move top -->
    <button onclick="topFunction()" id="movetop" title="Go to top">
        <span class="fas fa-level-up-alt" aria-hidden="true"></span>
    </button>
    <script>
        // When the user scrolls down 20px from the top of the document, show the button
        window.onscroll = function () {
            scrollFunction()
        };

        function scrollFunction() {
            if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
                document.getElementById("movetop").style.display = "block";
            } else {
                document.getElementById("movetop").style.display = "none";
            }
        }

        // When the user clicks on the button, scroll to the top of the document
        function topFunction() {
            document.body.scrollTop = 0;
            document.documentElement.scrollTop = 0;
        }
    </script>
    <!-- //move top -->

    <!-- common jquery plugin -->
    <script src="assets/js/jquery-3.3.1.min.js"></script>
    <!-- //common jquery plugin -->

    <!-- theme switch js (light and dark)-->
    <script src="assets/js/theme-change.js"></script>
    <!-- //theme switch js (light and dark)-->

    <!-- counter for stats -->
    <script src="assets/js/counter.js"></script>
    <!-- //counter for stats -->

    <script src="assets/js/owl.carousel.js"></script>
    <!-- script for testimonials -->
    <script>
        $(document).ready(function () {
            $('.owl-testimonial').owlCarousel({
                loop: true,
                margin: 0,
                nav: true,
                responsiveClass: true,
                autoplay: true,
                autoplayTimeout: 5000,
                autoplaySpeed: 1000,
                autoplayHoverPause: false,
                responsive: {
                    0: {
                        items: 1,
                        nav: false
                    },
                    480: {
                        items: 1,
                        nav: false
                    },
                    667: {
                        items: 1,
                        nav: true
                    },
                    1000: {
                        items: 1,
                        nav: true
                    }
                }
            })
        })
    </script>
    <!-- //script for testimonials -->

    <!-- MENU-JS -->
    <script>
        $(window).on("scroll", function () {
            var scroll = $(window).scrollTop();

            if (scroll >= 80) {
                $("#site-header").addClass("nav-fixed");
            } else {
                $("#site-header").removeClass("nav-fixed");
            }
        });

        //Main navigation Active Class Add Remove
        $(".navbar-toggler").on("click", function () {
            $("header").toggleClass("active");
        });
        $(document).on("ready", function () {
            if ($(window).width() > 991) {
                $("header").removeClass("active");
            }
            $(window).on("resize", function () {
                if ($(window).width() > 991) {
                    $("header").removeClass("active");
                }
            });
        });
    </script>
    <!-- //MENU-JS -->

    <!-- disable body scroll which navbar is in active -->
    <script>
        $(function () {
            $('.navbar-toggler').click(function () {
                $('body').toggleClass('noscroll');
            })
        });
    </script>
    <!-- //disable body scroll which navbar is in active -->

    <!-- bootstrap -->
    <script src="assets/js/bootstrap.min.js"></script>
    <!-- //bootstrap -->
    <!-- //Js scripts -->
<script defer src="https://static.cloudflareinsights.com/beacon.min.js/vcd15cbe7772f49c399c6a5babf22c1241717689176015" integrity="sha512-ZpsOmlRQV6y907TI0dKBHq9Md29nnaEIPlkf84rnaERnq6zvWvPUqr2ft8M1aS28oN72PdrCzSjY4U6VaAw1EQ==" data-cf-beacon='{"version":"2024.11.0","token":"ec75ad4155f144c68847bd31482c9a15","r":1,"server_timing":{"name":{"cfCacheStatus":true,"cfEdge":true,"cfExtPri":true,"cfL4":true,"cfOrigin":true,"cfSpeedBrain":true},"location_startswith":null}}' crossorigin="anonymous"></script>
<script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'9c083905d8afbd92',t:'MTc2ODg0NTUzMw=='};var a=document.createElement('script');a.src='../../../../../../cdn-cgi/challenge-platform/h/b/scripts/jsd/d251aa49a8a3/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script>

<div class="modal fade" id="contactModal" tabindex="-1" role="dialog" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content" style="border-radius: 15px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.2);">
            <div class="modal-header" style="background: var(--primary); color: white; border-radius: 15px 15px 0 0;">
                <h5 class="modal-title" id="modalTitle">Message to Seller</h5>
                <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form action="SendMessageAction.jsp" method="post">
                <div class="modal-body p-4">
                    <input type="hidden" id="receiverPhone" name="receiverPhone">
                    <input type="hidden" id="postTitle" name="postTitle">

                    <div class="form-group">
                        <label class="font-weight-bold">To: <span id="receiverName" style="color: var(--primary);"></span></label>
                        <textarea name="message" class="form-control" rows="4" placeholder="Type your message here..." required style="border-radius: 10px; border: 1px solid #eee; padding: 15px; resize: none;"></textarea>
                    </div>
                </div>
                <div class="modal-footer border-0 p-4">
                    <button type="submit" class="btn btn-style w-100">Send Message</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function openContactModal(phone, name, postName) {
    // Correctly target the hidden fields and text labels
    document.getElementById('receiverPhone').value = phone;
    document.getElementById('postTitle').value = postName;
    
    // Use jQuery (since your project uses it) to set text and show modal
    $('#receiverName').text(name);
    $('#modalTitle').text("Inquiry for: " + postName);
    $('#contactModal').modal('show');
}
</script>

<script>
function handleSearchJump(form) {
    var searchVal = form.search.value.toLowerCase();
    
    // Define keywords that belong to Freelancing
    // You can add more keywords here like 'service', 'logo', 'fix', etc.
    var freelanceKeywords = ['design', 'web', 'developer', 'writer', 'video', 'editing', 'tutor', 'plumber', 'electrician'];
    
    var isFreelance = freelanceKeywords.some(keyword => searchVal.includes(keyword));

    if (isFreelance) {
        form.action = "Dashboard.jsp#gotofreelancefeed";
    } else {
        form.action = "Dashboard.jsp#gotomarketfeed";
    }
    return true; // Allows the form to submit
}
</script>

</body>


<!-- Mirrored from p.w3layouts.com/demos_new/template_demo/01-06-2021/marketplace-liberty-demo_Free/1099613927/web/about.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 19 Jan 2026 17:59:04 GMT -->
</html>
