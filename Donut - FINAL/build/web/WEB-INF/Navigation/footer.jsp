<%-- 
    Document   : footer
    Created on : 19 Apr 2024, 9:47:51 am
    Author     : nicole
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="http://maxcdn.bootstrapcdn.com/font-awesome/4.2.0/css/font-awesome.min.css">
    <link href="http://fonts.googleapis.com/css?family=Cookie" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/stylefooter.css">
</head>

<body>
    <footer class="footer-distributed">
        <div class="footer-left">
            <h3><span> <img src="${pageContext.request.contextPath}/img/bnamefooter.png"></span></h3>
         <div class="footer-icons">
                <a href="https://www.facebook.com"><i class="fa fa-facebook"></i></a>
                <a href="https://www.instagram.com"><i class="fa fa-instagram"></i></a>
                <a href="https://www.twitter.com"><i class="fa fa-twitter"></i></a>
            </div>
            <p class="footer-links">
                <a href="${pageContext.request.contextPath}/Home_Donut">Home</a>
                |
                <a href="${pageContext.request.contextPath}/About_Donut">About</a>
                |
                <a href="${pageContext.request.contextPath}/Shop_Donut">Shop</a>
                |
                <a href="${pageContext.request.contextPath}/Contact_Donut">Contact</a>
            </p>
        </div>
        <div class="footer-center">
            <div>
                <i class="fa fa-map-marker"></i>
                <p>379 Pureza, Sta. Mesa, Manila</p>
            </div>

            <div>
                <i class="fa fa-phone"></i>
                <p>09987654321</p>
            </div>
            <div>
                <i class="fa fa-envelope"></i>
                <p><a href="https://www.gmail.com">inquiries@donutking.com</a></p>
            </div>
        </div>
        <div class="footer-right">
            <p class="footer-company-about">
                <span>Store Hours</span>
               <strong>Monday - Sunday<br>
                10:00 AM - 9:00 PM </strong>
            </p>
            <br>
            <p class="footer-company-about">
                <span>About the company</span>
                <strong>Every bite is a delightful experience! Whether you're craving a sweet breakfast or a midday snack, Donut King has something delicious waiting for you.
            </p>
        </div>
    </footer>

</body>

</html>

        
