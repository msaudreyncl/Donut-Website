<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Shop</title>

        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">

        <script type="text/javascript" src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

    </head>
    <body>
        <nav class="navbar navbar-expand-lg" style="background-color: #db7093;" id="nav_top">
            <div class="container">
                <div class="w-100 d-flex justify-content-between">
                    <a class="navbar-brand" href="#">
                        <img src="img/logo.png" width="30px" height="30px" class="d-inline-block align-top" alt="Logo">
                        <img src="img/bname.png" width="160px" height="35px" class="d-inline-block align-top" alt="bname">
                    </a>
                </div>
                <div class="col-auto">
                    <button class="btn btn-link nav-link" onclick="window.location.href = '${pageContext.request.contextPath}/inventory';" style="border: 1px solid white; color: white;">Inventory</button>
                </div>
                <div class="w-100 d-flex justify-content-end">
                    <div>
                        <div class="collapse navbar-collapse" id="navbarRightAlignExample">
                            <a class="navbar-brand">
                                <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#exampleModal" style="color: white;">
                                    <img src="img/acc.png" width="25px" height="25px" class="d-inline-block align-top" alt="acc"> Sign in
                                </button>
                            </a>
                            <div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                <div class="modal-dialog" role="document">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h5 class="modal-title" id="ModalLabel">Sign in</h5>
                                        </div>
                                        <div class="modal-body">
                                            <form id="userForm">
                                                <input type="text" id="numorun" name="numorun" placeholder="Mobile number or username" required>
                                                <br>
                                                <input type="password" id="password" name="password" placeholder="Password" required>
                                                <div class="d-flex align-items-center">
                                                    <p class="mb-0">Don't have an account?</p>
                                                    <a href="${pageContext.request.contextPath}/Customer_Signup" style="padding-left: 5px;">Sign up</a>
                                                </div>
                                            </form>
                                        </div>
                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                                            <a href="${pageContext.request.contextPath}/Home_Donut"><button type="button" class="btn btn-primary">Proceed</button></a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </nav>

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
                                    <img src="img/midcircle.png" alt="midcircle" class="img-responsive">
                                    <div id="cart">
                                        <a href="#cartdeets"><img src="img/cart.png" alt="cart" class="img-fluid position-absolute top-50 start-50 translate-middle"><small>0</small></span></a>
                                    </div>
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


        <section class="ftco-menu mb-5 pb-5">
            <div class="container">
                <div class="row d-md-flex">
                    <div class="col-lg-12 ftco-animate p-md-5">
                        <div class="row">
                            <div class="col-md-12 nav-link-wrap mb-5"><br><br><br>
                                <div class="nav ftco-animate nav-pills justify-content-center" id="v-pills-tab"  role="tablist"  aria-orientation="vertical">
                                    <a class="nav-link active" id="v-pills-1-tab" data-toggle="pill" href="#v-pills-1" role="tab" aria-controls="v-pills-1" aria-selected="true">Singles</a>
                                    <a class="nav-link" id="v-pills-2-tab" data-toggle="pill" href="#v-pills-2" role="tab" aria-controls="v-pills-2" aria-selected="false">Boxes</a>
                                    <a class="nav-link" id="v-pills-3-tab" data-toggle="pill" href="#v-pills-3" role="tab" aria-controls="v-pills-3" aria-selected="false">Coffees</a>
                                </div>
                            </div>
                            <div class="col-md-12 d-flex align-items-center">
                                <div class="tab-content ftco-animate" id="v-pills-tabContent">
                                    <div class="tab-pane fade show active" id="v-pills-1" role="tabpanel" aria-labelledby="v-pills-1-tab">
                                        <div class="row">
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/sugardonut.jpg);"></a>
                                                    <div class="text">
                                                        <h3>Sugar donut</h3>
                                                        <strong><span class="price">&#8369; 30</span></strong><br>
                                                        <button onclick="addToCart('Sugar donut', 30)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/chocosprink.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Chocolate sprinkled</h3>
                                                        <strong><span class="price">&#8369; 40</span></strong><br>
                                                        <button onclick="addToCart('Chocolate Sprinkled', 40)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/sbsprink.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Strawberry sprinkled</h3>
                                                        <strong><span class="price">&#8369; 40</span></strong><br>
                                                        <button onclick="addToCart('Strawberry Sprinkled', 40)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/boston.jpg);"></a>
                                                    <div class="text">
                                                        <h3>Boston Cream</h3>
                                                        <strong><span class="price">&#8369; 40</span></strong><br>
                                                        <button onclick="addToCart('Boston Cream', 40)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/bavcream.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Bavarian Cream</h3>
                                                        <strong><span class="price">&#8369; 40</span></strong><br>
                                                        <button onclick="addToCart('Bavarian Cream', 40)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/cookiesncream.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Cookies n' cream</h3>
                                                        <strong><span class="price">&#8369; 40</span></strong><br>
                                                        <button onclick="addToCart('Cookies n cream', 40)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/chocorasp.jpg);"></a>
                                                    <div class="text">
                                                        <h3>Chocolate Raspberry</h3>
                                                        <strong><span class="price">&#8369; 40</span></strong><br>
                                                        <button onclick="addToCart('Chocolate Raspberry', 40)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/blueberry.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Blueberry</h3>
                                                        <strong><span class="price">&#8369; 40</span></strong><br>
                                                        <button onclick="addToCart('Blueberry', 40)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/matchamochi.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Matcha Mochi</h3>
                                                        <strong><span class="price">&#8369; 40</span></strong><br>
                                                        <button onclick="addToCart('Matcha Mochi', 40)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/cbutternut.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Choco Butternut</h3>
                                                        <strong><span class="price">&#8369; 60</span></strong><br>
                                                        <button onclick="addToCart('Choco Butternut', 60)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/cremebule.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Crème brûlée</h3>
                                                        <strong><span class="price">&#8369; 60</span></strong><br>
                                                        <button onclick="addToCart('Crème brûlée', 60)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/oreocc.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Oreo cheesecake</h3>
                                                        <strong><span class="price">&#8369; 60</span></strong><br>
                                                        <button onclick="addToCart('Oreo Cheesecake', 60)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/redvelvet.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Red velvet</h3>
                                                        <strong><span class="price">&#8369; 60</span></strong><br>
                                                        <button onclick="addToCart('Red Velvet', 60)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/smores.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Smores</h3>
                                                        <strong><span class="price">&#8369; 60</span></strong><br>
                                                        <button onclick="addToCart('Smores', 60)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/sansrival.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Sansrival</h3>
                                                        <strong><span class="price">&#8369; 60</span></strong><br>
                                                        <button onclick="addToCart('Sansrival', 60)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="tab-pane fade" id="v-pills-2" role="tabpanel" aria-labelledby="v-pills-2-tab">
                                        <div class="row">
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/dozen1.jpg);"></a>
                                                    <div class="text">
                                                        <h3>Classic king size</h3>
                                                        <p>12 pcs. CLASSIC FLAVORS</p><br><br>
                                                        <strong><span class="price">&#8369; 450</span></strong><br>
                                                        <button onclick="addToCart('Classic king size', 450)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/dozen2.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Premium king size</h3>
                                                        <p>6 pcs. CLASSIC FLAVORS + 6 pcs. PREMIUM FLAVORS</p><br>
                                                        <strong><span class="price">&#8369; 570</span></strong><br>
                                                        <button onclick="addToCart('Premium king size', 570)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/halfdozen1.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Classic queen size</h3>
                                                        <p>6 pcs. CLASSIC FLAVORS</p><br><br>
                                                        <strong><span class="price">&#8369; 210</span></strong><br>
                                                        <button onclick="addToCart('Classic queen size', 210)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/halfdozen2.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Premium queen size</h3>
                                                        <p>3 pcs. CLASSIC FLAVORS + 3 pcs. PREMIUM FLAVORS</p><br/>
                                                        <strong><span class="price">&#8369; 270</span></strong><br>
                                                        <button onclick="addToCart('Premium queen size', 270)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="tab-pane fade" id="v-pills-3" role="tabpanel" aria-labelledby="v-pills-3-tab">
                                        <div class="row">
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/blackcoffee.jpg);"></a>
                                                    <div class="text">
                                                        <h3>Black Coffee</h3>
                                                        <p>Just coffee</p><br>
                                                        <strong><span class="price">&#8369; 120</span></strong><br>
                                                        <button onclick="addToCart('Black Coffee', 120)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/americano.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Americano</h3>
                                                        <p>Espresso and Water</p><br>
                                                        <strong><span class="price">&#8369; 125</span></strong><br>
                                                        <button onclick="addToCart('Americano', 125)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/cappuccino.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Cappuccino</h3>
                                                        <p>Espresso, Steamed milk. and Foam</p><br>
                                                        <strong><span class="price">&#8369; 130</span></strong><br>
                                                        <button onclick="addToCart('Cappuccino', 130)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/latte.jpg);"></a>
                                                    <div class="text">
                                                        <h3>Latte</h3>
                                                        <p>Espresso and Steamed milk</p><br>
                                                        <strong><span class="price">&#8369; 120</span></strong><br>
                                                        <button onclick="addToCart('Latte', 120)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/macchiato.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Macchiato</h3>
                                                        <p>Espresso and Foam</p><br>
                                                        <strong><span class="price">&#8369; 125</span></strong><br>
                                                        <button onclick="addToCart('Macchiato', 125)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/caramelmacchiato.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Caramel Macchiato</h3>
                                                        <p>Vanilla syrup, Steamed milk, Espresso, and Caramel sauce</p>
                                                        <strong><span class="price">&#8369; 130</span></strong><br>
                                                        <button onclick="addToCart('Caramel Macchiato', 130)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/esalpukatkopi.jpg);"></a>
                                                    <div class="text">
                                                        <h3>Es Alpukat Kopi</h3>
                                                        <p>Brewed coffee, Avocado, Condensed milk, Fresh milk, and Vanilla extract</p>
                                                        <strong><span class="price">&#8369; 180</span></strong><br>
                                                        <button onclick="addToCart('Es Alpukat Kopi', 180)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/yogurtcoffee.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Yogurt Coffee</h3>
                                                        <p>Brewed coffee, Yogurt, and Condensed milk</p><br>
                                                        <strong><span class="price">&#8369; 170</span></strong><br>
                                                        <button onclick="addToCart('Yogurt Coffee', 170)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/mochacola.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Mocha Cola</h3>
                                                        <p>Brewed coffee, Cola, Chocolate milk, and Whipped cream</p>
                                                        <strong><span class="price">&#8369; 180</span></strong><br>
                                                        <button onclick="addToCart('Mocha Cola', 180)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/eiskaffee.jpg);"></a>
                                                    <div class="text">
                                                        <h3>Eiskaffee</h3>
                                                        <p>Brewed coffee, Vanilla ice cream, Whipped cream, Chocolate syrup, and Wafer cookie</p>
                                                        <strong><span class="price">&#8369; 180</span></strong><br>
                                                        <button onclick="addToCart('Eiskaffee', 180)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/kaffelemonad.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Kaffelemonad</h3>
                                                        <p>Brewed coffee, Lemon juice, and Sugar syrup</p><br>
                                                        <strong><span class="price">&#8369; 170</span></strong><br>
                                                        <button onclick="addToCart('Kaffelemonad', 170)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/appleicedcoffee.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Apple Iced Coffee</h3>
                                                        <p>Espresso, Apple syrup, Apple juice, and Apple slice</p>
                                                        <strong><span class="price">&#8369; 180</span></strong><br>
                                                        <button onclick="addToCart('Apple Iced Coffee', 180)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-4 text-center">
                                                <div class="menu-wrap">
                                                    <a href="#" class="menu-img img mb-4" style="background-image: url(img/minticedcoffee.jpg)"></a>
                                                    <div class="text">
                                                        <h3>Mint Iced Coffee</h3>
                                                        <p>Espresso, Fresh mint leaves, Condensed milk, Sugar, Vanilla bean</p>
                                                        <strong><span class="price">&#8369; 180</span></strong><br>
                                                        <button onclick="addToCart('Mint Iced Coffee', 180)" class="btn btn-primary btn-outline-primary">Add to Cart</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="ftco-section ftco-cart" id="cartdeets">
            <div class="container">
                <div class="row justify-content-center mb-5 pb-3">
                    <div class="col-md-7 heading-section ftco-animate text-center">
                        <h2 class="mb-4" style="font-family: Courier, monospace; font-weight: bold; color: #8B4513;">Cart Details</h2>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-12 ftco-animate">
                        <div class="cart-list" id="cart-items-container">
                            <table class="table" id="cart-table">
                                <thead class="thead-primary">
                                    <tr class="text-center">
                                        <th>&nbsp;</th>
                                        <th>&nbsp;</th>
                                        <th>Product</th>
                                        <th>Price</th>
                                        <th>Quantity</th>
                                        <th>Total</th>
                                    </tr>
                                </thead>
                                <tbody id="cart-table-body">
                                    <tr class="text-center">
                                        <td class="product-remove"><a href="#" class="text-dark text-decoration-none"><span class="icon-close">x</span></a></td>

                                        <td class="image-prod"><div class="img" style="background-image:url(img/sugardonut.jpg);"></div></td>

                                        <td class="product-name"><h3>Sugar Donut</h3></td>

                                        <td class="price">&#8369; 0</td>

                                        <td class="quantity">0</td>

                                        <td class="total">&#8369; 0</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                <div class="row justify-content-end">
                    <div class="col col-lg-3 col-md-6 mt-5 cart-wrap ftco-animate">
                        <div class="cart-total mb-3">
                            <h3>Cart Total</h3>
                            <p class="d-flex">
                                <span>Subtotal</span>
                                <span id="subtotal">&#8369; 0</span>
                            </p>
                            <p class="d-flex">
                                <span>Delivery</span>
                                <span>&#8369; 10</span>
                            </p>
                            <hr style="color: #db7093">
                            <p class="d-flex total-price">
                                <span>Overall Total</span>
                                <span id="total">&#8369; 0</span>
                            </p>
                        </div>
                        <p class="text-center"><a href="#" class="btn btn-primary py-3 px-4">Proceed to Checkout</a></p>
                    </div>
                </div>
            </div>
        </section>
        <br><br><br>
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
            background: url("img/4.png") no-repeat fixed;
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
