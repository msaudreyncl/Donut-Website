<%--
    Document   : about
    Created on : 9 Apr 2024, 11:54:26 am
    Author     : iiann
--%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>About</title>

        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">

        <script type="text/javascript" src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

    </head>
    <body>

        <jsp:include page="topnav.jsp"></jsp:include>

            <div id="container">
                <nav class="navbar navbar-expand-lg navbar shadow navbar-container">
                    <div class="container d-flex justify-content-between align-items-center">
                        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#templatemo_main_nav" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                            <span class="navbar-toggler-icon"></span>
                        </button>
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
                            <div class="navbar align-self-center d-flex">
                                <div class="d-lg-none flex-sm-fill mt-3 mb-4 col-7 col-sm-auto pr-3">
                                    <div class="input-group">
                                        <input type="text" class="form-control" id="inputMobileSearch" placeholder="Search ...">
                                        <div class="input-group-text">
                                            <i class="fa fa-fw fa-search"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </nav>
            </div>
            <section style="padding-top: 200px;">
                <div class="text-center pt-2">
                    <div class="col-lg-8 m-auto">
                        <h1 style="background-color: white; padding: 20px; border-radius: 70px;">MEET OUR TEAM</h1>
                        <p>
                            Donut King's owners and bakers share a passion for crafting delicious treats. Led by dedicated owners, our skilled bakers work tirelessly to create mouthwatering donuts and pastries. Together, we're committed to bringing joy to every bite and making every visit memorable.
                        </p>
                    </div>
                </div>
                <div class="container">
                    <div class="row justify-content-center">
                        <div class="col-10 col-md-3 p-3 mt-3 text-center">
                            <img src="img/owner1.png" class="rounded-circle img-fluid border" style="width: 200px; height: 200px; margin: auto;">
                            <h5 class="mt-3 mb-3">Sean Meceda</h5>
                            <p></p>
                        </div>
                        <div class="col-10 col-md-3 p-3 mt-3 text-center">
                            <img src="img/owner2.jpg" class="rounded-circle img-fluid border" style="width: 200px; height: 200px; margin: auto;">
                            <h5 class="mt-3 mb-3">Audrey Mesa</h5>
                            <p></p>
                        </div>
                        <div class="col-10 col-md-3 p-3 mt-3 text-center">
                            <img src="img/owner3.jpg" class="rounded-circle img-fluid border" style="width: 200px; height: 200px; margin: auto;">
                            <h5 class="mt-3 mb-3">Ian Mendoza</h5>
                            <p></p><br><br>
                        </div>
                    </div>
                </div>
            </section>
            <section style="background-image: url(img/5.png);">
                <div class="container">
                    <div class="row align-items-center py-5">
                        <div class="col-md-8 text-black">
                            <h1>About Us</h1>
                            <p style="text-align: justify;">
                                Donut King: Where every bite is a delightful experience! Indulge in our freshly baked donuts, crafted with a passion for flavor and quality. Explore our website to discover a variety of irresistible treats, from classic favorites to innovative creations. Whether you're craving a sweet breakfast or a midday snack, Donut King has something delicious waiting for you. Join us on a journey of taste and satisfaction, where every visit is a memorable treat.
                            </p>
                        </div>
                        <div class="col-md-4">
                            <img src="img/donutabout.png">
                        </div>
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

        h1 {
            font-family: Courier, monospace;
            font-size: 35px;
            font-weight: bold;
            color: black;
        }

        body {
            background-image: url(img/bgabout.png);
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

