<%-- 
    Document   : inventoryupdate
    Created on : 23 Jun 2024, 4:36:47 pm
    Author     : nicole
--%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Inventory</title>

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.5.2/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdn.datatables.net/1.10.24/css/dataTables.bootstrap4.min.css">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">

        <script type="text/javascript" src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    </head>
    <body>
        <jsp:include page="../Navigation/topnav.jsp" />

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
                                        <img src="${pageContext.request.contextPath}/img/donutmid.png" alt="Image" class="img-responsive">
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
        </div>

        <div class="container-fluid" id="tableform" style="padding-top: 180px;">
            <h3 style="text-align: center; font-weight: bold; font-family: Courier,monospace; font-size: 35px;">EDIT PRODUCT DETAILS</h3>
            <main role="main" class="col-md-12 ml-sm-auto col-lg-12 px-md-4 pt-4"">
                <div class="card mb-3">
                    <div class="card-body">
                        <c:if test="${not empty successMessage}">
                            <div class="alert alert-success alert-dismissible fade show" role="alert" style="padding-right: 0px;">
                                ${successMessage}
                                <a href="${pageContext.request.contextPath}/inventory"  class="btn btn-sm btn-primary" style="margin-left: 180px; width: 120px;">View Changes</a>
                            </div>
                        </c:if>
                        <div class="form-row">
                            <div class="form-group col-md-12 text-left mb-3">
                                <form method="POST" action="${pageContext.request.contextPath}/inventory/update" id="inventoryForm" onsubmit="return formValidation()">                                    <div class="mb-1 row">
                                        <label for="productId" class="col-sm-3 col-form-label">Product ID</label>
                                        <div class="col-sm-9">
                                            <input type="text" class="form-control form-control-sm" id="productId"
                                                   value="<c:out value='${inventoryDetails.productId}'/>" name="productId" readonly>
                                        </div>
                                    </div>
                                    <div class="mb-1 row">
                                        <label for="productName" class="col-sm-3 col-form-label">Product Name</label>
                                        <div class="col-sm-9">
                                            <input type="text" class="form-control form-control-sm" id="productName"
                                                   value="<c:out value='${inventoryDetails.productName}'/>" name="productName">
                                        </div>
                                    </div>
                                    <div class="mb-1 row">
                                        <label for="productVariation" class="col-sm-3 col-form-label">Product Variation</label>
                                        <div class="col-sm-9">
                                            <input type="text" class="form-control form-control-sm" id="productVariation"
                                                   value="<c:out value='${inventoryDetails.productVariation}'/>" name="productVariation">
                                        </div>
                                    </div>
                                    <div class="mb-1 row">
                                        <label for="price" class="col-sm-3 col-form-label">Price</label>
                                        <div class="col-sm-9">
                                            <input type="text" class="form-control form-control-sm" id="price"
                                                   value="<c:out value='${inventoryDetails.price}'/>" name="price">
                                        </div>
                                    </div>
                                    <div class="mb-1 row">
                                        <label for="stocks" class="col-sm-3 col-form-label">Stocks</label>
                                        <div class="col-sm-9">
                                            <input type="text" class="form-control form-control-sm" id="stocks"
                                                   value="<c:out value='${inventoryDetails.stocks}'/>" name="stocks">
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-center" style="margin-top: 30px;">
                                        <button type="submit" class="btn btn-sm btn-primary" style="width: 180px; font-weight: bold;">Save Changes</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
        <br><br><br><br>

        <jsp:include page="../Navigation/footer.jsp" />

        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.3/umd/popper.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.5.2/js/bootstrap.min.js"></script>
        <script src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.min.js"></script>
        <script src="https://cdn.datatables.net/1.10.24/js/dataTables.bootstrap4.min.js"></script>

    </body>
    <style>
        body {
            background: url(${pageContext.request.contextPath}/img/4.png) fixed;
            background-size: cover;
        }
        .nav-link {
            font-family: Courier, monospace;
            font-size: 22px;
            font-weight: bold;
            color: #8B4513;
            transition: color 0.3s ease;
        }

        .images {
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            z-index: 1;
        }
        .card {
            background-image: url(${pageContext.request.contextPath}/img/5.png);
            border: 4px solid;
            border-color: white;
            border-radius: 20px;
        }
        #tableform {
            width: 700px;
        }
        .form-control-sm {
            border-radius: 5px;
            font-size: 14px;
        }
        .alert {
            font-family: Arial, sans-serif;
            font-size: 14px;
        }
    </style>
</html>