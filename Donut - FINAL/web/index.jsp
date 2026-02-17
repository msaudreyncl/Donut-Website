<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Home</title>

        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">

        <script type="text/javascript" src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

    </head>
    <body>

        <jsp:include page="topnav.jsp" />

        <div id="container">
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
            <div id="carouselExampleIndicators" class="carousel slide">
                <div class="carousel-indicators">
                    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1" aria-label="Slide 2"></button>
                    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2" aria-label="Slide 3"></button>
                </div>
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <img src="img/1.png" class="d-block w-100" alt="1">
                        <div class="carousel-caption d-none d-md-block position-absolute top-50 start-50 translate-middle">
                            <div class="container">
                                <div class="text-center"><br><br><br>
                                    <img src="img/bname.png" alt="bname" class="img-responsive" style="width: 450px; height: 100px;"><br><br>
                                    <h6 style="color: #8B4513">From classic favorites to innovative creations, each bite is a blissful experience.</h6><br>
                                    <a href="${pageContext.request.contextPath}/Shop_Donut" class="btn p-3 px-xl-4 py-xl-3" style="background-color: #db7093; font-weight: bold;">Order Now</a>
                                    <a href="#menu" class="btn p-3 px-xl-4 py-xl-3" style="border-color: white; font-weight: bold;">View Menu</a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="carousel-item">
                        <img src="img/2.png" class="d-block w-100" alt="2">
                        <div class="carousel-caption d-none d-md-block position-absolute top-50 start-50 translate-middle">
                            <div class="container">
                                <div class="text-center"><br><br><br>
                                    <img src="img/bname.png" alt="bname" class="img-responsive" style="width: 450px; height: 100px;"><br><br>
                                    <h6 style="color: #8B4513">Whether you're treating yourself or sharing with friends, our donuts are sure to sweeten any moment.</h6><br>
                                    <a href="shop.jsp" class="btn p-3 px-xl-4 py-xl-3" style="background-color: #db7093; font-weight: bold;">Order Now</a>
                                    <a href="#menu" class="btn p-3 px-xl-4 py-xl-3" style="border-color: white; font-weight: bold;">View Menu</a>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="carousel-item">
                        <img src="img/3.png" class="d-block w-100" alt="3">
                        <div class="carousel-caption d-none d-md-block position-absolute top-50 start-50 translate-middle">
                            <div class="container">
                                <div class="text-center"><br><br><br>
                                    <img src="img/bname.png" alt="bname" class="img-responsive" style="width: 450px; height: 100px;"><br><br>
                                    <h6 style="color: #8B4513">Our freshly made treats are handcrafted with love and care, offering a delectable range of flavors to satisfy every craving.</h6><br>
                                    <a href="shop.jsp" class="btn p-3 px-xl-4 py-xl-3" style="background-color: #db7093; font-weight: bold;">Order Now</a>
                                    <a href="#menu" class="btn p-3 px-xl-4 py-xl-3" style="border-color: white; font-weight: bold;">View Menu</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Previous</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Next</span>
                </button>
            </div>
        </div>

        <section class="ftco-section" id="menu">
            <br><br><br><br><br>
            <center><h2 class="mb-4" style="font-family: Courier, monospace; font-weight: bold; color: #8B4513; padding-bottom: 50px;">Our Menu</h2></center>
        </div>
        <div class="container">
            <div class="row">
                <div class="col-md-6 mb-5 pb-3">
                    <h3 class="mb-5 heading-pricing ftco-animate">Donut flavors</h3>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/sugardonut.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Sugar donut</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 30</span>
                            </div>
                            <div class="d-block">
                                <p>Fluffy sugar-coated delight</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/chocosprink.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Chocolate Sprinkled</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 40</span>
                            </div>
                            <div class="d-block">
                                <p>Decadent chocolate bliss</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/sbsprink.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Strawberry Sprinkled</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 40</span>
                            </div>
                            <div class="d-block">
                                <p>Sweet strawberry temptation</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/bavcream.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Bavarian Cream</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 40</span>
                            </div>
                            <div class="d-block">
                                <p>Luscious Bavarian indulgence</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/boston.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Boston Cream</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 40</span>
                            </div>
                            <div class="d-block">
                                <p>Classic Boston delight</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/cookiesncream.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Cookies n' Cream</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 40</span>
                            </div>
                            <div class="d-block">
                                <p>Creamy cookie dream</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/chocorasp.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Chocolate Raspberry</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 40</span>
                            </div>
                            <div class="d-block">
                                <p>Rich chocolate with a tangy twist</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/blueberry.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Blueberry</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 40</span>
                            </div>
                            <div class="d-block">
                                <p>Juicy burst of blueberry bliss</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/matchamochi.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Matcha Mochi</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 40</span>
                            </div>
                            <div class="d-block">
                                <p>Green tea delight with chewy mochi</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/cbutternut.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Choco Butternut</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 60</span>
                            </div>
                            <div class="d-block">
                                <p>Decadent chocolate coated with nutty goodness</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/cremebule.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Crème brûlée</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 60</span>
                            </div>
                            <div class="d-block">
                                <p>Smooth custard, caramelized perfection</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/oreocc.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Oreo Cheesecake</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 60</span>
                            </div>
                            <div class="d-block">
                                <p>Oreo-infused creamy indulgence</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/redvelvet.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Red Velvet</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 60</span>
                            </div>
                            <div class="d-block">
                                <p>Velvety smooth, crimson delight</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/smores.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Smores</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 60</span>
                            </div>
                            <div class="d-block">
                                <p>Campfire treat in every bite</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/sansrival.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Sansrival</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 60</span>
                            </div>
                            <div class="d-block">
                                <p>Buttery layers of nutty bliss</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-6 mb-5 pb-3">
                    <h3 class="mb-5 heading-pricing ftco-animate">Coffees</h3>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/blackcoffee.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Black Coffee</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 120</span>
                            </div>
                            <div class="d-block">
                                <p>Just coffee</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/americano.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Americano</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 125</span>
                            </div>
                            <div class="d-block">
                                <p>Espresso and Water</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/cappuccino.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Cappucino</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 130</span>
                            </div>
                            <div class="d-block">
                                <p>Espresso, Steamed milk. and Foam</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/latte.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Latte</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 130</span>
                            </div>
                            <div class="d-block">
                                <p>Espresso and Steamed milk</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/macchiato.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Macchiato</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 150</span>
                            </div>
                            <div class="d-block">
                                <p>Espresso and Foam</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/caramelmacchiato.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Caramel Macchiato</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 170</span>
                            </div>
                            <div class="d-block">
                                <p>Vanilla syrup, Steamed milk, Espresso, and Caramel sauce</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/esalpukatkopi.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Es Alpukat Kopi</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 180</span>
                            </div>
                            <div class="d-block">
                                <p>Brewed coffee, Avocado, Condensed milk, Fresh milk, and Vanilla extract</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/yogurtcoffee.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Yogurt Coffee</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 170</span>
                            </div>
                            <div class="d-block">
                                <p>Brewed coffee, Yogurt, and Condensed milk</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/mochacola.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Mocha Cola</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 180</span>
                            </div>
                            <div class="d-block">
                                <p>Brewed coffee, Cola, Chocolate milk, and Whipped cream</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/eiskaffee.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Eiskaffee</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 190</span>
                            </div>
                            <div class="d-block">
                                <p>Brewed coffee, Vanilla ice cream, Whipped cream, Chocolate syrup, and Wafer cookie</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/kaffelemonad.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Kaffelemonad</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 170</span>
                            </div>
                            <div class="d-block">
                                <p>Brewed coffee, Lemon juice, and Sugar syrup</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/appleicedcoffee.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Apple Iced Coffee</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 180</span>
                            </div>
                            <div class="d-block">
                                <p>Espresso, Apple syrup, Apple juice, and Apple slice</p>
                            </div>
                        </div>
                    </div>
                    <div class="pricing-entry d-flex ftco-animate">
                        <div class="img" style="background-image: url(img/minticedcoffee.jpg);"></div>
                        <div class="desc pl-3">
                            <div class="d-flex text align-items-center">
                                <h3><span>Mint Iced Coffee</span></h3>
                                <span class="price" style="font-weight: bold">&#8369; 180</span>
                            </div>
                            <div class="d-block">
                                <p>Espresso, Fresh mint leaves, Condensed milk, Sugar, Vanilla bean</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <jsp:include page="footer.jsp" />

    <style>
        .nav-link {
            font-family: Courier, monospace;
            font-size: 22px;
            font-weight: bold;
            color: #8B4513;
        }

        #menu {
            background: url(img/4.png) no-repeat fixed;
        }

        #container {
            position: relative;
            width: 100%;
        }

        .navbar-container {
            position: absolute;
            top: 0;
            width: 100%;
            z-index: 1000;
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
        .pricing-entry .text .price {
            width: 80px;
            color: white;
            text-align: center;
            background: #db7093;
            font-size: 16px;
        }

        .carousel-control-prev-icon {
            background-image: url("img/left-a.png");
        }

        .carousel-control-next-icon {
            background-image: url("img/right-a.png");
        }

        .carousel slide-icon {
            background-image: url("img/indicator.png");
        }

        .carousel-indicators button {
            background-image: url("img/indicator.png");
            width: 10px;
            height: 10px;
            border: none;
        }
    </style>
</html>
