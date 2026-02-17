<%-- 
    Document   : topnav
    Created on : 12 Apr 2024, 5:33:51 pm
    Author     : nicole
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Top Nav</title>

        <link rel="stylesheet" type="text/css" href="css/bootstrap.min.css">
        <link rel="stylesheet" type="text/css" href="css/style.css">

        <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

    </head>
    <body>

        <nav class="navbar navbar-expand-lg" style="background-color: #db7093;" id="nav_top">
            <div class="container">
                <div class="w-100 d-flex justify-content-between">
                    <a class="navbar-brand" href="#">
                        <img src="${pageContext.request.contextPath}/img/logo.png" width="30px" height="30px" class="d-inline-block align-top" alt="Logo">
                        <img src="${pageContext.request.contextPath}/img/bname.png" width="160px" height="35px" class="d-inline-block align-top" alt="bname">
                    </a>
                </div>
                <div class="w-100 d-flex justify-content-end">
                    <div>
                        <div class="collapse navbar-collapse" id="navbarRightAlignExample">
                            <a class="navbar-brand">
                                <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#exampleModal" style="color: white;">
                                    <img src="${pageContext.request.contextPath}/img/acc.png" width="25px" height="25px" class="d-inline-block align-top" alt="acc"> Sign in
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

    </body>
</html>
