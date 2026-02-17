<%-- 
    Document   : contact
    Created on : 7 Apr 2024, 2:50:32 pm
    Author     : Sean Meceda
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Contact</title>

        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/stylecontact.css">

        <script type="text/javascript" src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>


    </head>
    <body>

        <jsp:include page="topnav.jsp"></jsp:include>

            <nav class="navbar navbar-expand-lg navbar shadow navbar-container">
                <div class="container d-flex justify-content-between align-items-center">
                    <div class="align-self-center collapse navbar-collapse flex-fill  d-lg-flex justify-content-lg-between" id="templatemo_main_nav">
                        <div class="flex-fill">
                            <ul class="nav navbar-nav d-flex justify-content-between mx-lg-auto">
                                <li class="nav-item">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/Home_Donut">Home</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/About_Donut" style="margin-right: 500px;">About</a>
                                </li>
                                <div class="images">
                                    <center>
                                        <img src="img/donutmid.png" alt="Image" class="img-responsive">
                                    </center><br>
                                </div>
                                <li class="nav-item">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/Shop_Donut">Shop</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="${pageContext.request.contextPath}/Contact_Donut">Contact</a>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </nav>
            <section class="container tm-contact-main">
                <div class="googlemaps"><center>
                        <iframe src="https://www.google.com/maps/d/u/0/embed?mid=1xoATDtlavKRENmV5UJRSJDfI054NOoQ&ehbc=2E312F&noprof=1" width="840" height="480"></iframe></center>
                </div><br>
                <div class="row">
                    <div class="contact-form-container">
                        <h2 class="contact-title">Contact Us</h2>
                        <p class="contact-description">Please contact us here for any inquiries! Our lines are always open for our customers.</p>
                        <form action="#" method="post" class="tm-contact-form">
                            <div class="col-lg-5 col-md-5 contact-form-left">
                                <div class="form-group">
                                    <input type="text" id="contact_name" class="form-control" placeholder="NAME" />
                                </div>
                                <div class="form-group">
                                    <input type="email" id="contact_email" class="form-control" placeholder="EMAIL" />
                                </div>
                                <div class="form-group">
                                    <input type="text" id="contact_subject" class="form-control" placeholder="SUBJECT" />
                                </div>                
                            </div>
                            <div class="col-lg-7 col-md-7 contact-form-right">
                                <div class="form-group margin-bottom-0">
                                    <textarea id="contact_message" class="form-control" rows="6" placeholder="MESSAGE"></textarea>
                                </div>
                            </div>
                            <div class="col-lg-12 col-md-12 submit-btn-container">
                                <button type="submit" name="submit" class="btn text-uppercase templatemo-submit-btn">Send Message</button>  
                            </div>                        
                        </form>
                    </div>
                </div>
            </section>
        <jsp:include page="footer.jsp"></jsp:include>
    </body>

    <style>
        .nav-link {
            font-family: Courier, monospace;
            font-size: 22px;
            font-weight: bold;
            color: #8B4513;
        }

        body {
            background-image: url("img/1.png");
            background-size: cover;
        }

        .images {
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            z-index: 1;
        }

        @media (max-width: 768px) {
            .images {
                left: 10px;
                transform: none;
            }
        }
    </style>

</html>
