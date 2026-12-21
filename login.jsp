<%@ page contentType="text/html;charset=UTF-8"
         language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Get Started | BizFinder</title>


    <style>

        /* =========================================================
                           GLOBAL
        ========================================================= */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;

            font-family:
                    "Segoe UI",
                    Arial,
                    Helvetica,
                    sans-serif;
        }


        html {
            scroll-behavior: smooth;
        }


        body {

            min-height: 100vh;

            color: white;

            background:

                    linear-gradient(
                            135deg,
                            rgba(12,7,48,.95),
                            rgba(47,22,110,.91),
                            rgba(30,58,138,.89)
                    ),

                    url(
                    "https://images.unsplash.com/photo-1519501025264-65ba15a82390?auto=format&fit=crop&w=1900&q=85"
                    );

            background-size: cover;

            background-position: center;

            background-attachment: fixed;

            overflow-x: hidden;
        }


        button,
        input {
            font-family: inherit;
        }



        /* =========================================================
                           BACKGROUND EFFECTS
        ========================================================= */

        .background-effects {

            position: fixed;

            inset: 0;

            pointer-events: none;

            overflow: hidden;

            z-index: 0;
        }


        .circle {

            position: absolute;

            border-radius: 50%;

            filter: blur(4px);

            opacity: .20;
        }


        .circle-one {

            width: 360px;

            height: 360px;

            background: #714cff;

            top: 120px;

            left: -120px;

            animation:
                    floatingCircleOne
                    8s
                    ease-in-out
                    infinite;
        }


        .circle-two {

            width: 420px;

            height: 420px;

            background: #2688ff;

            right: -160px;

            bottom: -80px;

            animation:
                    floatingCircleTwo
                    10s
                    ease-in-out
                    infinite;
        }


        .circle-three {

            width: 210px;

            height: 210px;

            background: #a855f7;

            left: 45%;

            top: -100px;

            animation:
                    floatingCircleOne
                    9s
                    ease-in-out
                    infinite reverse;
        }


        @keyframes floatingCircleOne {

            0%,
            100% {

                transform:
                        translateY(0)
                        translateX(0)
                        scale(1);

            }

            50% {

                transform:
                        translateY(-30px)
                        translateX(20px)
                        scale(1.08);

            }

        }


        @keyframes floatingCircleTwo {

            0%,
            100% {

                transform:
                        translateY(0)
                        scale(1);

            }

            50% {

                transform:
                        translateY(-45px)
                        scale(1.12);

            }

        }



        /* =========================================================
                           NAVBAR
        ========================================================= */

        .navbar {

            position: relative;

            z-index: 100;

            width: 100%;

            height: 90px;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 0 5%;

            background:
                    rgba(6,5,35,.15);

            border-bottom:
                    1px solid
                    rgba(255,255,255,.07);

            backdrop-filter:
                    blur(12px);
        }


        .logo {

            display: flex;

            align-items: center;

            gap: 11px;

            color: white;

            text-decoration: none;

            font-size: 27px;

            font-weight: 900;

            letter-spacing: .6px;
        }


        .logo-icon {

            width: 46px;

            height: 46px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 15px;

            background:

                    linear-gradient(
                            135deg,
                            #60a5fa,
                            #7c3aed
                    );

            color: white;

            font-size: 27px;

            box-shadow:

                    0 8px 25px
                    rgba(82,74,255,.35);

            animation:

                    logoFloat
                    3s
                    ease-in-out
                    infinite;
        }


        @keyframes logoFloat {

            0%,
            100% {

                transform:
                        translateY(0);

            }

            50% {

                transform:
                        translateY(-5px);

            }

        }


        .logo-text span {

            color: #8ebcff;
        }


        .nav-badge {

            padding:
                    10px 17px;

            border-radius: 30px;

            background:
                    rgba(255,255,255,.09);

            border:
                    1px solid
                    rgba(255,255,255,.12);

            color: #e5e7ff;

            font-size: 13px;

            font-weight: 600;

            backdrop-filter:
                    blur(10px);
        }



        /* =========================================================
                           MAIN
        ========================================================= */

        .main-container {

            position: relative;

            z-index: 10;

            width: 100%;

            max-width: 1450px;

            min-height:
                    calc(
                            100vh
                            -
                            165px
                    );

            margin: auto;

            padding:
                    55px 6%
                    70px;

            display: flex;

            align-items: center;

            justify-content:
                    space-between;

            gap: 80px;
        }



        /* =========================================================
                           LEFT CONTENT
        ========================================================= */

        .intro-section {

            flex: 1;

            max-width: 720px;

            animation:
                    introEnter
                    .8s ease;
        }


        @keyframes introEnter {

            from {

                opacity: 0;

                transform:
                        translateX(-40px);

            }

            to {

                opacity: 1;

                transform:
                        translateX(0);

            }

        }


        .badge {

            width:
                    fit-content;

            padding:
                    11px 22px;

            margin-bottom: 25px;

            border-radius: 40px;

            background:
                    rgba(103,61,232,.23);

            border:
                    1px solid
                    rgba(164,137,255,.45);

            backdrop-filter:
                    blur(15px);

            color: white;

            font-size: 14px;

            font-weight: 800;

            letter-spacing: .3px;

            box-shadow:

                    0 8px 30px
                    rgba(103,58,230,.20);
        }


        .intro-section h1 {

            max-width: 690px;

            color: white;

            font-size:
                    clamp(
                            40px,
                            5.5vw,
                            65px
                    );

            line-height: 1.06;

            font-weight: 900;

            margin-bottom: 22px;

            text-shadow:

                    0 5px 25px
                    rgba(0,0,0,.25);
        }


        .gradient-text {

            background:

                    linear-gradient(
                            90deg,
                            #8ec5ff,
                            #a78bfa,
                            #f0abfc
                    );

            -webkit-background-clip:
                    text;

            color: transparent;
        }


        .intro-section > p {

            max-width: 650px;

            margin-bottom: 34px;

            color: #dedcf0;

            font-size: 18px;

            line-height: 1.7;
        }



        /* =========================================================
                           FEATURES
        ========================================================= */

        .features-list {

            list-style: none;

            display: flex;

            flex-direction: column;

            gap: 16px;
        }


        .features-list li {

            display: flex;

            align-items: center;

            gap: 14px;

            color: #f0eff9;

            font-size: 16px;

            font-weight: 500;

            transition: .3s;
        }


        .features-list li:hover {

            transform:
                    translateX(8px);
        }


        .check {

            width: 32px;

            min-width: 32px;

            height: 32px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 50%;

            color: white;

            background:

                    linear-gradient(
                            135deg,
                            #3b82f6,
                            #7c3aed
                    );

            box-shadow:

                    0 5px 18px
                    rgba(80,90,255,.25);

            font-size: 14px;

            font-weight: 900;
        }



        /* =========================================================
                           FORM CARD
        ========================================================= */

        .form-card {

            width: 470px;

            position: relative;

            padding:
                    40px;

            color: #172554;

            border-radius: 27px;

            background:
                    rgba(
                            255,
                            255,
                            255,
                            .97
                    );

            border:
                    1px solid
                    rgba(
                            255,
                            255,
                            255,
                            .50
                    );

            box-shadow:

                    0 30px 80px
                    rgba(4,6,40,.42);

            animation:
                    formEnter
                    .9s ease;

            overflow: hidden;
        }


        @keyframes formEnter {

            from {

                opacity: 0;

                transform:
                        translateX(50px)
                        scale(.96);

            }

            to {

                opacity: 1;

                transform:
                        translateX(0)
                        scale(1);

            }

        }


        .form-card::before {

            content: "";

            position: absolute;

            left: 0;

            top: 0;

            width: 100%;

            height: 5px;

            background:

                    linear-gradient(
                            90deg,
                            #3b82f6,
                            #6739eb,
                            #a855f7
                    );
        }


        .form-icon {

            width: 58px;

            height: 58px;

            margin-bottom: 18px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 18px;

            background:

                    linear-gradient(
                            135deg,
                            #e8efff,
                            #eee9ff
                    );

            color: #5f45ea;

            font-size: 27px;
        }


        .form-card h2 {

            color: #172554;

            font-size: 31px;

            font-weight: 900;

            margin-bottom: 8px;
        }


        .form-card > p {

            color: #7a819c;

            font-size: 15px;

            line-height: 1.5;

            margin-bottom: 28px;
        }



        /* =========================================================
                           ERROR
        ========================================================= */

        .error-message {

            padding:
                    12px 15px;

            margin-bottom: 18px;

            border-radius: 11px;

            color: #b91c1c;

            background: #fef2f2;

            border:
                    1px solid #fecaca;

            font-size: 14px;

            text-align: center;

            animation:
                    errorShake
                    .4s ease;
        }


        @keyframes errorShake {

            0% {
                transform:
                        translateX(0);
            }

            25% {
                transform:
                        translateX(-6px);
            }

            50% {
                transform:
                        translateX(6px);
            }

            75% {
                transform:
                        translateX(-3px);
            }

            100% {
                transform:
                        translateX(0);
            }

        }



        /* =========================================================
                           INPUTS
        ========================================================= */

        .input-group {

            margin-bottom: 19px;
        }


        .input-group label {

            display: block;

            margin-bottom: 8px;

            color: #4b5874;

            font-size: 14px;

            font-weight: 700;
        }


        .input-wrapper {

            position: relative;
        }


        .field-icon {

            position: absolute;

            left: 16px;

            top: 50%;

            transform:
                    translateY(-50%);

            font-size: 18px;

            pointer-events: none;
        }


        .input-group input {

            width: 100%;

            height: 55px;

            padding:
                    0 16px
                    0 48px;

            background: #f7f8fd;

            border:
                    1px solid
                    #dce0ee;

            border-radius: 13px;

            outline: none;

            color: #172554;

            font-size: 15px;

            transition:
                    .25s;
        }


        .input-group input::placeholder {

            color: #a1a9ba;
        }


        .input-group input:hover {

            border-color:
                    #bec8e8;
        }


        .input-group input:focus {

            background: white;

            border-color:
                    #6744ee;

            box-shadow:

                    0 0 0 4px
                    rgba(103,68,238,.10);
        }



        /* =========================================================
                           SUBMIT BUTTON
        ========================================================= */

        .submit-btn {

            width: 100%;

            height: 56px;

            position: relative;

            overflow: hidden;

            border: none;

            border-radius: 13px;

            margin-top: 7px;

            color: white;

            background:

                    linear-gradient(
                            135deg,
                            #3b82f6,
                            #6739eb
                    );

            font-size: 17px;

            font-weight: 800;

            cursor: pointer;

            box-shadow:

                    0 12px 28px
                    rgba(82,72,230,.30);

            transition:
                    .3s;
        }


        .submit-btn::before {

            content: "";

            position: absolute;

            top: 0;

            left: -100%;

            width: 100%;

            height: 100%;

            background:

                    linear-gradient(
                            90deg,
                            transparent,
                            rgba(
                                    255,
                                    255,
                                    255,
                                    .28
                            ),
                            transparent
                    );

            transition: .5s;
        }


        .submit-btn:hover::before {

            left: 100%;
        }


        .submit-btn:hover {

            transform:
                    translateY(-3px);

            box-shadow:

                    0 16px 34px
                    rgba(82,72,230,.42);
        }


        .submit-btn:active {

            transform:
                    translateY(0);
        }


        .secure-text {

            margin-top: 17px;

            display: flex;

            align-items: center;

            justify-content: center;

            gap: 6px;

            color: #98a2b7;

            font-size: 12px;
        }



        /* =========================================================
                           FOOTER
        ========================================================= */

        footer {

            position: relative;

            z-index: 20;

            min-height: 75px;

            padding:
                    0 5%;

            display: flex;

            align-items: center;

            justify-content: space-between;

            background:
                    rgba(5,4,32,.30);

            border-top:
                    1px solid
                    rgba(255,255,255,.07);

            backdrop-filter:
                    blur(12px);

            color: #9999b9;

            font-size: 13px;
        }


        .footer-links {

            display: flex;

            gap: 25px;
        }


        .footer-links a {

            color: #9999b9;

            text-decoration: none;

            transition: .25s;
        }


        .footer-links a:hover {

            color: white;
        }



        /* =========================================================
                           RESPONSIVE
        ========================================================= */

        @media(
        max-width: 1000px
        ) {

            .main-container {

                flex-direction: column;

                text-align: center;

                padding-top: 55px;

                gap: 55px;
            }


            .intro-section {

                max-width: 760px;
            }


            .badge {

                margin-left: auto;

                margin-right: auto;
            }


            .features-list {

                width: fit-content;

                margin: auto;

                text-align: left;
            }


            .form-card {

                width: 100%;

                max-width: 500px;
            }

        }



        @media(
        max-width: 600px
        ) {

            .navbar {

                height: 78px;

                padding:
                        0 18px;
            }


            .logo {

                font-size: 21px;
            }


            .logo-icon {

                width: 39px;

                height: 39px;

                border-radius: 12px;

                font-size: 21px;
            }


            .nav-badge {

                display: none;
            }


            .main-container {

                padding:

                        45px 18px

                        55px;
            }


            .intro-section h1 {

                font-size: 38px;
            }


            .intro-section > p {

                font-size: 16px;
            }


            .features-list li {

                font-size: 14px;
            }


            .form-card {

                padding:
                        30px 22px;
            }


            footer {

                flex-direction: column;

                justify-content: center;

                gap: 12px;

                padding: 20px;

                text-align: center;
            }

        }

    </style>

</head>



<body>


<!-- =========================================================
                   BACKGROUND ANIMATION
========================================================= -->

<div class="background-effects">

    <div class="circle circle-one"></div>

    <div class="circle circle-two"></div>

    <div class="circle circle-three"></div>

</div>



<!-- =========================================================
                         NAVBAR
========================================================= -->

<nav class="navbar">


    <a href="getstarted.jsp"
       class="logo">


        <span class="logo-icon">

            ⌾

        </span>


        <div class="logo-text">

            Business<span>FINDER</span>

        </div>


    </a>



    <div class="nav-badge">

        📍 Smart Local Business Finder

    </div>


</nav>



<!-- =========================================================
                         MAIN
========================================================= -->

<main class="main-container">


    <!-- =====================================================
                         LEFT CONTENT
    ====================================================== -->

    <div class="intro-section">


        <div class="badge">

            ✨ Find Shop Near You

        </div>



        <h1>

            Find What You Need,
            <span class="gradient-text">

                Near You

            </span>

        </h1>



        <p>

            Connect with local customers who love exploring
            and supporting businesses like yours.
            Discover businesses quickly and easily in your area.

        </p>



        <!-- =================================================
                          ORIGINAL FEATURES
        ================================================= -->

        <ul class="features-list">


            <li>

                <span class="check">
                    ✓
                </span>

                List your shop or service in seconds

            </li>



            <li>

                <span class="check">
                    ✓
                </span>

                Target customers by precise area and category

            </li>



            <li>

                <span class="check">
                    ✓
                </span>

                Build trust with customer ratings and reviews

            </li>



            <li>

                <span class="check">
                    ✓
                </span>

                Help customers find nearby businesses

            </li>


        </ul>


    </div>



    <!-- =====================================================
                           FORM CARD
    ====================================================== -->

    <div class="form-card">


        <div class="form-icon">

            👤

        </div>


        <h2>

            Get Started

        </h2>


        <p>

            Enter your information to continue to BizFinder

        </p>



        <!-- =================================================
                             ERROR
        ================================================= -->

        <%

            String error =
                    request.getParameter("error");

            if (error != null) {

        %>


        <div class="error-message">


            <%

                if (
                        "empty".equals(error)
                ) {

            %>


            ⚠ Please fill all fields.


            <%

            }

            else if (
                    "database".equals(error)
            ) {

            %>


            ❌ Database connection failed.


            <%

            }

            else if (
                    "save".equals(error)
            ) {

            %>


            ❌ User information could not be saved.


            <%

                }

            %>


        </div>


        <%

            }

        %>



        <!-- =================================================
                          ORIGINAL FORM
        ================================================= -->

        <form

                id="getStartedForm"

                action="<%= request.getContextPath() %>/LoginServlet"

                method="POST">



            <!-- NAME -->

            <div class="input-group">


                <label for="name">

                    Full Name

                </label>


                <div class="input-wrapper">


                    <span class="field-icon">

                        👤

                    </span>


                    <input

                            type="text"

                            id="name"

                            name="name"

                            placeholder="Enter your full name"

                            required>


                </div>


            </div>



            <!-- MOBILE -->

            <div class="input-group">


                <label for="mobile">

                    Mobile Number

                </label>


                <div class="input-wrapper">


                    <span class="field-icon">

                        📱

                    </span>


                    <input

                            type="tel"

                            id="mobile"

                            name="mobile"

                            placeholder="Enter mobile number"

                            pattern="[0-9]{10}"

                            maxlength="10"

                            required>


                </div>


            </div>



            <!-- EMAIL -->

            <div class="input-group">


                <label for="email">

                    Email Address

                </label>


                <div class="input-wrapper">


                    <span class="field-icon">

                        ✉️

                    </span>


                    <input

                            type="email"

                            id="email"

                            name="email"

                            placeholder="Enter email address"

                            required>


                </div>


            </div>



            <!-- BUTTON -->

            <button

                    type="submit"

                    id="submitButton"

                    class="submit-btn">

                Continue to Business Finder →

            </button>



            <div class="secure-text">

                🔒 Your information is securely processed

            </div>


        </form>


    </div>


</main>



<!-- =========================================================
                         FOOTER
========================================================= -->

<footer>


    <div>

        © <%= java.time.Year.now().getValue() %>
        BizFinder Directory.
        All rights reserved.

    </div>



    <div class="footer-links">


        <a href="#">

            Privacy

        </a>


        <a href="#">

            Terms

        </a>


        <a href="#">

            Support

        </a>


    </div>


</footer>



<!-- =========================================================
                       JAVASCRIPT
========================================================= -->

<script>


    /* =====================================================
                    MOBILE NUMBER VALIDATION
    ===================================================== */

    const mobileInput =
        document.getElementById(
            "mobile"
        );


    mobileInput.addEventListener(
        "input",
        function() {


            /*
             * Only allow numbers.
             */

            this.value =
                this.value.replace(
                    /[^0-9]/g,
                    ""
                );


            /*
             * Maximum 10 digits.
             */

            if (
                this.value.length > 10
            ) {

                this.value =
                    this.value.substring(
                        0,
                        10
                    );

            }

        }
    );



    /* =====================================================
                     FORM ANIMATION
    ===================================================== */

    const form =
        document.getElementById(
            "getStartedForm"
        );


    const submitButton =
        document.getElementById(
            "submitButton"
        );


    form.addEventListener(
        "submit",
        function(event) {


            const name =
                document
                    .getElementById(
                        "name"
                    )
                    .value
                    .trim();


            const mobile =
                document
                    .getElementById(
                        "mobile"
                    )
                    .value
                    .trim();


            const email =
                document
                    .getElementById(
                        "email"
                    )
                    .value
                    .trim();



            /*
             * Browser already has required validation,
             * but this gives an extra safety check.
             */

            if (
                name === ""

                ||

                mobile === ""

                ||

                email === ""
            ) {

                event.preventDefault();

                return;
            }



            if (
                mobile.length !== 10
            ) {

                event.preventDefault();


                alert(
                    "Please enter a valid 10 digit mobile number."
                );


                return;
            }



            /*
             * Show small loading animation.
             */

            submitButton.disabled =
                true;


            submitButton.innerHTML =

                "Opening BizFinder...";


            submitButton.style.opacity =
                ".75";

        }
    );



    /* =====================================================
                    INPUT FOCUS ANIMATION
    ===================================================== */

    const inputs =
        document.querySelectorAll(
            ".input-group input"
        );


    inputs.forEach(
        function(input) {


            input.addEventListener(
                "focus",
                function() {


                    this
                        .parentElement
                        .parentElement
                        .style
                        .transform =
                        "translateX(3px)";


                }
            );


            input.addEventListener(
                "blur",
                function() {


                    this
                        .parentElement
                        .parentElement
                        .style
                        .transform =
                        "translateX(0)";


                }
            );


        }
    );


</script>


</body>

</html>