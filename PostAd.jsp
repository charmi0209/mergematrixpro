<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("userPhone") == null) {
        response.sendRedirect("login.html");
    }
%>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>MergeMatrixPro - Post Ad</title>
    <link href="http://fonts.googleapis.com/css2?family=Raleway:wght@300;400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style-liberty.css">
    
    <style>
        /* Forces new elements to match the existing input style exactly [cite: 15, 16] */
        .form-style-w3ls select, 
        .form-style-w3ls textarea {
            font-size: 16px;
            color: #444;
            vertical-align: middle;
            outline: none;
            width: 100%;
            background: #fff;
            border: 1px solid #eee;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 6px;
            font-family: 'Raleway', sans-serif;
            transition: 0.3s;
        }

        /* Matches the focus color to your primary red theme  */
        .form-style-w3ls select:focus, 
        .form-style-w3ls textarea:focus {
            border-color: var(--primary);
        }

        /* Standardizes height and prevents manual resizing of description box [cite: 15] */
        .form-style-w3ls textarea {
            height: 120px;
            resize: none;
        }

        /* Ensures the dropdown height and arrow look professional [cite: 22, 23] */
        .form-style-w3ls select {
            height: 55px;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23ff4c4c' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 15px;
        }
    </style>
</head>

<body>
    <header id="site-header" class="fixed-top">
        <div class="container">
            <nav class="navbar navbar-expand-lg stroke px-0">
                <h1>
                    <a class="navbar-brand" href="index.html">
                        <i class="fab fa-mastodon"></i>ergeMatrix<span>Pro</span>
                    </a>
                </h1>
                <div class="collapse navbar-collapse" id="navbarTogglerDemo02">
                    <ul class="navbar-nav ml-lg-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="Dashboard.jsp">Go to Dashboard</a>
                        </li>
                    </ul>
                </div>
            </nav>
        </div>
    </header>

    <section class="inner-banner py-5"></section>

    <div class="w3l-faq-block py-5">
        <div class="container py-lg-5">
            <div class="row justify-content-center">
                <div class="col-lg-5 col-md-6 mb-lg-0 mb-5">
                    <div class="banner-form-w3">
                        <form action="PostFreelanceAction.jsp" method="post">
                            <h3 class="title-style">Freelance <span>Post</span></h3>
                            <div class="form-style-w3ls mt-4">
                                <input placeholder="Service Name" name="service" type="text" required="">
                                <select name="category" required>
                                    <option value="" disabled selected>Select Category</option>
                                    <option value="IT">IT & Software</option>
                                    <option value="Design">Design & Creative</option>
                                    <option value="Marketing">Digital Marketing</option>
                                </select>
                                <textarea name="description" placeholder="Describe your service details..." required></textarea>
                                <input placeholder="Place or City" name="place" type="text" required="">
                                <input placeholder="Price per Service" name="price" type="text" required="">
                                <input placeholder="Full Name" name="fullname" type="text" required="">
                                <input placeholder="Email ID" name="email" type="email" required="">
                                <input placeholder="Phone Number" name="phone" type="text" required="">
                                <button type="submit" class="btn btn-style w-100">Post Freelance Ad</button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="col-lg-5 col-md-6">
                    <div class="banner-form-w3">
                        <form action="PostProductAction.jsp" method="post">
                            <h3 class="title-style">Sell a <span>Product</span></h3>
                            <div class="form-style-w3ls mt-4">
                                <input placeholder="Product Name" name="productname" type="text" required="">
                                <select name="productcondition" required>
                                    <option value="" disabled selected>Condition</option>
                                    <option value="Brand New">Brand New</option>
                                    <option value="Used">Used</option>
                                    <option value="Refurbished">Refurbished</option>
                                </select>
                                <textarea name="description" placeholder="Product features and condition details..." required></textarea>
                                <input placeholder="Place or City" name="place" type="text" required="">
                                <input placeholder="Expecting Price" name="price" type="text" required="">
                                <input placeholder="Full Name" name="fullname" type="text" required="">
                                <input placeholder="Email ID" name="email" type="email" required="">
                                <input placeholder="Phone Number" name="phone" type="text" required="">
                                <button type="submit" class="btn btn-style w-100">Post Product Ad</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="w3l-footer-29-main">
        <div class="container py-lg-4 text-center">
            <p class="copy-footer-29">© 2026 MergeMatrixPro. Design by Batch_4_CSE_Java_NIVUNALabs</p>
        </div>
    </footer>

    <script src="assets/js/jquery-3.3.1.min.js"></script>
    <script src="assets/js/bootstrap.min.js"></script>
</body>
</html>