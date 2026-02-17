<%-- 
    Document   : signup
    Created on : 12 Apr 2024, 6:41:25 pm
    Author     : nicole
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registration form</title>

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

        <div class="container-fluid" id="tableform" style="padding-top: 30px; padding-bottom: 30px;">
            <h3 style="text-align: center; font-weight: bold; font-family: Courier,monospace; font-size: 35px;">REGISTER USER</h3>
            <main role="main" class="col-md-12 ml-sm-auto col-lg-12 px-md-4 pt-4">
                <div class="card mb-3">
                    <div class="card-body">
                        <div class="form-row">
                            <div class="form-group col-md-12 text-left mb-3">
                                <form id="signupForm" onsubmit="return validateForm()">
                                    <div>
                                        <label for="username" id="required">Username:</label>
                                        <input type="text" id="username" name="username" required>
                                        <span class="error" id="usernameError"></span>
                                    </div>
                                    <div>
                                        <label for="password" id="required">Password:</label>
                                        <input type="password" id="password" name="password" required>
                                        <span class="error" id="passwordError"></span>
                                    </div>
                                    <div>
                                        <label for="confirmPassword" id="required">Confirm Password:</label>
                                        <input type="password" id="confirmPassword" name="confirmPassword" required>
                                        <span class="error" id="confirmPasswordError"></span>
                                    </div>
                                    <div>
                                        <label for="firstName" id="required">First Name:</label>
                                        <input type="text" id="firstName" name="firstName" required>
                                        <span class="error" id="firstNameError"></span>
                                    </div>
                                    <div>
                                        <label for="middleName">Middle Name:</label>
                                        <input type="text" id="middleName" name="middleName">
                                        <span class="error" id="middleNameError"></span>
                                    </div>
                                    <div>
                                        <label for="lastName" id="required">Last Name:</label>
                                        <input type="text" id="lastName" name="lastName" required>
                                        <span class="error" id="lastNameError"></span>
                                    </div>
                                    <div>
                                        <label for="address" id="required">Complete Address:</label>
                                        <input type="text" id="address" name="address" required>
                                        <span class="error" id="addressError"></span>
                                    </div>
                                    <div>
                                        <label for="birthday" id="required">Birthday:</label>
                                        <input type="text" id="birthday" name="birthday" placeholder="MM-DD-YYYY" required>
                                        <span class="error" id="birthdayError"></span>
                                    </div>
                                    <div>
                                        <label for="mobile" id="required">Mobile number:</label>
                                        <input type="text" id="mobile" name="mobile" required>
                                        <span class="error" id="mobileError"></span>
                                    </div>
                                    <button type="submit" class="btn btn-primary btn-outline-primary">Sign Up</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>

        <div class="modal fade" id="successModal" tabindex="-1" role="dialog" aria-labelledby="successModalLabel" aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="successModalLabel">Success!</h5>
                    </div>
                    <div class="modal-body">
                        You have successfully created an account.
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" onclick="window.location.href = '${pageContext.request.contextPath}/Home_Donut';" data-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>

        <jsp:include page="footer.jsp"></jsp:include>

        <script type="text/javascript">

            function validateForm() {
                var isValid = true;

                var username = document.getElementById("username").value;
                var usernamePattern = /^[a-zA-Z0-9]{4,12}$/;
                var usernameError = document.getElementById("usernameError");
                if (!usernamePattern.test(username)) {
                    isValid = false;
                    usernameError.textContent = "Username must be alphanumeric and between 4 to 12 characters.";
                } else {
                    usernameError.textContent = "";
                }

                var password = document.getElementById("password").value;
                var passwordPattern = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,16}$/;
                var passwordError = document.getElementById("passwordError");
                if (!passwordPattern.test(password)) {
                    isValid = false;
                    passwordError.textContent = "Password must be alphanumeric, 8 to 16 characters, with at least one uppercase letter, one lowercase letter, one number, and one special character.";
                } else {
                    passwordError.textContent = "";
                }

                var confirmPassword = document.getElementById("confirmPassword").value;
                var confirmPasswordError = document.getElementById("confirmPasswordError");
                if (confirmPassword !== password) {
                    isValid = false;
                    confirmPasswordError.textContent = "Passwords do not match.";
                } else {
                    confirmPasswordError.textContent = "";
                }

                var firstName = document.getElementById("firstName").value;
                var firstNamePattern = /^[a-zA-Z\s]+$/;
                var firstNameError = document.getElementById("firstNameError");
                if (!firstNamePattern.test(firstName)) {
                    isValid = false;
                    firstNameError.textContent = "First Name must contain only characters.";
                } else {
                    firstNameError.textContent = "";
                }

                var lastName = document.getElementById("lastName").value;
                var lastNamePattern = /^[a-zA-Z\s]{2,}$/;
                var lastNameError = document.getElementById("lastNameError");
                if (!lastNamePattern.test(lastName)) {
                    isValid = false;
                    lastNameError.textContent = "Last Name must contain only characters and be at least 2 characters long.";
                } else {
                    lastNameError.textContent = "";
                }

                var address = document.getElementById("address").value;
                var addressPattern = /^[a-zA-Z0-9\s,'-.]*$/;
                var addressError = document.getElementById("addressError");
                if (!addressPattern.test(address)) {
                    isValid = false;
                    addressError.textContent = "Address must be alphanumeric.";
                } else {
                    addressError.textContent = "";
                }

                var birthday = document.getElementById("birthday").value;
                var birthdayPattern = /^(0?[1-9]|1[0-2])-(0?[1-9]|[12]\d|3[01])-(19|20)\d{2}$/;
                var birthdayError = document.getElementById("birthdayError");
                if (!birthdayPattern.test(birthday)) {
                    isValid = false;
                    birthdayError.textContent = "Birthday must be in MM-DD-YYYY format.";
                } else {
                    birthdayError.textContent = "";
                }

                var mobile = document.getElementById("mobile").value;
                var mobilePattern = /^\d{11}$/;
                var mobileError = document.getElementById("mobileError");
                if (!mobilePattern.test(mobile)) {
                    isValid = false;
                    mobileError.textContent = "Mobile number must be numeric and 11 digits long.";
                } else {
                    mobileError.textContent = "";
                }

                if (isValid) {
                    $('#successModal').modal('show');
                }

                return false;
            }
        </script>
    </body>

    <style>
        .nav-link {
            font-family: Courier, monospace;
            font-size: 22px;
            font-weight: bold;
            color: #8B4513;
        }

        body {
            background: url(img/bgsign.png) no-repeat fixed;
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
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            margin-top: 20px;
            font-family: Courier, monospace;
            font-size: 40px;
            font-weight: bold;
            color: #8B4513;
        }

        form {
            width: 400px;
            margin: 0 auto;
        }

        label {
            display: block;
            margin-top: 10px;
            font-size: 15px;
            font-family: Courier, monospace;
        }
        .card {
            background-image: url(${pageContext.request.contextPath}/img/5.png);
            border: 4px solid;
            border-color: white;
            border-radius: 20px;
        }
        
        #tableform {
            width: 600px;
        }

        input[type="text"],
        input[type="password"],
        input[type="date"] {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        #required::after {
            content: ' *';
            color: red;
        }

        button {
            width: 100%;
            padding: 10px;
            margin-top: 20px;
            background-color: #db7093;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .error {
            color: red;
        }

    </style>
</html>
