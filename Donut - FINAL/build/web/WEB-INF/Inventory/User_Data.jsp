<%-- 
    Document   : table
    Created on : 4 May 2024, 5:40:44 am
    Author     : Sean Meceda
--%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>    
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>User Data</title>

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
                    </div>
                </div>
            </nav>
        </div>

        <br><br><br><br><br><br>
        <div class="container-fluid">
            <main role="main" class="col-md-12 ml-sm-auto col-lg-12 px-md-4 pt-4">
                <div class="card mb-3">
                    <div class="card-body">
                        <div>
                            <table class="table table-sm" id="example">
                                <thead>
                                    <tr>
                                        <th scope="col">User Id</th>
                                        <th scope="col">Password</th>
                                        <th scope="col">First Name</th>
                                        <th scope="col">Middle Name</th>
                                        <th scope="col">Last Name</th>
                                        <th scope="col">Account Status</th>
                                        <th scope="col">Login Status</th>
                                        <th scope="col">User Type</th>
                                        <th scope="col">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${userList}" var="emp">
                                        <tr>
                                            <td>${emp.userId}</td>
                                            <td>${emp.password}</td>
                                            <td>${emp.firstName}</td>
                                            <td>${emp.middleName}</td>
                                            <td>${emp.lastName}</td>
                                            <td>${emp.accountStatus}</td>
                                            <td>${emp.loginStatus}</td>
                                            <td>${emp.userType}</td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/User_Data/update/form?userId=${emp.userId}" class="btn btn-sm btn-primary" style="font-weight: bold;">Edit</a>
                                                <a href="${pageContext.request.contextPath}/User_Data/delete?userId=${emp.userId}" class="btn btn-sm btn-primary" style="font-weight: bold;">Delete</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                <div class="form-group col-md-4 text-left mb-3">
                    <a href="${pageContext.request.contextPath}/User_Data/create/form" class="btn btn-primary btn-sm" style="width: 160px; font-weight: bold;">Add User</a>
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

        <script>
                        $(document).ready(function () {
                            $('#example').DataTable({
                                paging: true,
                                searching: true
                            });
                        });
        </script>

    </body>
    <style>
        body {
            background: url(img/4.png) fixed;
        }
        .nav-link {
            font-family: Courier, monospace;
            font-size: 22px;
            font-weight: bold;
            color: #8B4513;
        }
        th, tr {
            text-align: center;
            font-family: Courier, monospace;
        }
        .images {
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            z-index: 1;
        }
        .card {
            border: 4px solid;
            border-color: #db7093;
            border-radius: 20px;
        }
    </style>
</html>