<%@ page contentType="text/html;charset=UTF-8"
         language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>BizFinder | Local Business Directory</title>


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


        html,
        body {
            width: 100%;
            min-height: 100%;
        }


        body {

            background: #08052c;

            color: white;

            overflow-x: hidden;
        }


        /* =========================================================
                           HERO
        ========================================================= */

        .hero {

            width: 100%;

            min-height: 100vh;

            position: relative;

            overflow: hidden;

            background:

                    linear-gradient(
                            135deg,
                            rgba(12,7,48,.95),
                            rgba(36,18,95,.90),
                            rgba(28,55,130,.86)
                    ),

                    url(
                    "<%= request.getContextPath() %>/image/images.jpg"
                    );

            background-size: cover;

            background-position: center;

            background-repeat: no-repeat;
        }


        /* =========================================================
                       ANIMATED BACKGROUND
        ========================================================= */

        .hero::before {

            content: "";

            position: absolute;

            width: 520px;
            height: 520px;

            left: -180px;
            top: 100px;

            border-radius: 50%;

            background:
                    rgba(108,76,255,.20);

            filter:
                    blur(90px);

            animation:
                    glowMoveOne
                    8s
                    ease-in-out
                    infinite;

            pointer-events: none;
        }


        .hero::after {

            content: "";

            position: absolute;

            width: 500px;
            height: 500px;

            right: -170px;
            bottom: -130px;

            border-radius: 50%;

            background:
                    rgba(45,132,255,.20);

            filter:
                    blur(100px);

            animation:
                    glowMoveTwo
                    10s
                    ease-in-out
                    infinite;

            pointer-events: none;
        }


        @keyframes glowMoveOne {

            0%,
            100% {

                transform:
                        translate(0,0)
                        scale(1);
            }

            50% {

                transform:
                        translate(40px,-35px)
                        scale(1.1);
            }

        }


        @keyframes glowMoveTwo {

            0%,
            100% {

                transform:
                        translate(0,0)
                        scale(1);
            }

            50% {

                transform:
                        translate(-35px,-40px)
                        scale(1.12);
            }

        }


        /* =========================================================
                           FLOATING SHAPES
        ========================================================= */

        .floating-shape {

            position: absolute;

            border-radius: 50%;

            background:
                    rgba(255,255,255,.05);

            border:
                    1px solid
                    rgba(255,255,255,.08);

            pointer-events: none;

            z-index: 1;
        }


        .shape-one {

            width: 80px;
            height: 80px;

            top: 20%;
            right: 18%;

            animation:
                    floatShape
                    6s
                    ease-in-out
                    infinite;
        }


        .shape-two {

            width: 45px;
            height: 45px;

            left: 9%;
            bottom: 17%;

            animation:
                    floatShape
                    8s
                    ease-in-out
                    infinite reverse;
        }


        .shape-three {

            width: 110px;
            height: 110px;

            right: 7%;
            top: 35%;

            animation:
                    floatShape
                    9s
                    ease-in-out
                    infinite;
        }


        @keyframes floatShape {

            0%,
            100% {

                transform:
                        translateY(0)
                        rotate(0deg);
            }

            50% {

                transform:
                        translateY(-25px)
                        rotate(15deg);
            }

        }


        /* =========================================================
                           NAVBAR
        ========================================================= */

        .navbar {

            width: 100%;

            height: 90px;

            padding:
                    0 6%;

            display: flex;

            align-items: center;

            justify-content: space-between;

            position: relative;

            z-index: 100;

            background:
                    rgba(6,5,38,.18);

            border-bottom:
                    1px solid
                    rgba(255,255,255,.08);

            backdrop-filter:
                    blur(12px);
        }


        /* =========================================================
                           LOGO
        ========================================================= */

        .logo {

            display: flex;

            align-items: center;

            gap: 12px;

            text-decoration: none;

            color: white;

            font-size: 27px;

            font-weight: 900;

            letter-spacing: 1px;
        }


        .logo-icon {

            width: 46px;
            height: 46px;

            border-radius: 15px;

            display: flex;

            align-items: center;

            justify-content: center;

            position: relative;

            background:

                    linear-gradient(
                            135deg,
                            #60a5fa,
                            #7c3aed
                    );

            box-shadow:
                    0 8px 25px
                    rgba(82,74,255,.35);

            animation:
                    logoFloat
                    3s
                    ease-in-out
                    infinite;
        }


        .logo-icon::before {

            content: "";

            width: 18px;
            height: 18px;

            border:
                    3px solid white;

            border-radius: 50%;
        }


        .logo-icon::after {

            content: "";

            position: absolute;

            width: 7px;
            height: 7px;

            background: white;

            border-radius: 50%;

            right: 9px;
            bottom: 8px;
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


        .logo span {

            background:

                    linear-gradient(
                            90deg,
                            #ffffff,
                            #b6c9ff
                    );

            -webkit-background-clip:
                    text;

            color: transparent;
        }


        /* =========================================================
                           NAV LINKS
        ========================================================= */

        .nav-links {

            display: flex;

            align-items: center;

            gap: 34px;
        }


        .nav-links a {

            position: relative;

            color:
                    rgba(255,255,255,.88);

            text-decoration: none;

            font-size: 15px;

            font-weight: 600;

            transition: .25s;
        }


        .nav-links a::after {

            content: "";

            position: absolute;

            left: 0;
            bottom: -8px;

            width: 0;
            height: 2px;

            background:

                    linear-gradient(
                            90deg,
                            #60a5fa,
                            #8b5cf6
                    );

            transition: .3s;
        }


        .nav-links a:hover {

            color: #9db8ff;
        }


        .nav-links a:hover::after {

            width: 100%;
        }


        .nav-links .active {

            color: #9db8ff;
        }


        /* LOGIN NAV BUTTON */

        .nav-login {

            padding:
                    10px 18px;

            border-radius: 11px;

            border:
                    1px solid
                    rgba(255,255,255,.17);

            background:
                    rgba(255,255,255,.07);

            backdrop-filter:
                    blur(10px);
        }


        .nav-login:hover {

            background:
                    rgba(255,255,255,.14);
        }


        /* =========================================================
                           HERO CONTAINER
        ========================================================= */

        .hero-container {

            width:
                    min(1280px,90%);

            min-height:
                    calc(100vh - 90px);

            margin: auto;

            position: relative;

            z-index: 10;

            display: flex;

            align-items: center;
        }


        .hero-content {

            max-width: 800px;

            padding:
                    70px 0
                    100px;

            animation:
                    contentEnter
                    .9s ease;
        }


        @keyframes contentEnter {

            from {

                opacity: 0;

                transform:
                        translateY(35px);
            }

            to {

                opacity: 1;

                transform:
                        translateY(0);
            }

        }


        /* =========================================================
                           BADGE
        ========================================================= */

        .badge {

            display: inline-flex;

            align-items: center;

            gap: 10px;

            padding:
                    10px 19px;

            margin-bottom: 28px;

            border-radius: 30px;

            background:
                    rgba(100,81,220,.24);

            border:
                    1px solid
                    rgba(148,139,255,.45);

            backdrop-filter:
                    blur(10px);

            color: #e0ddff;

            font-size: 13px;

            font-weight: 800;

            letter-spacing: .8px;

            box-shadow:

                    0 8px 25px
                    rgba(76,60,210,.16);
        }


        .badge-dot {

            width: 8px;
            height: 8px;

            border-radius: 50%;

            background: #76a2ff;

            box-shadow:
                    0 0 15px
                    #6386ff;

            animation:
                    pulseDot
                    1.5s
                    infinite;
        }


        @keyframes pulseDot {

            0%,
            100% {

                transform:
                        scale(1);

                opacity: 1;
            }

            50% {

                transform:
                        scale(1.5);

                opacity: .6;
            }

        }


        /* =========================================================
                           MAIN TITLE
        ========================================================= */

        .main-title {

            font-size:
                    clamp(
                            52px,
                            6vw,
                            84px
                    );

            line-height: 1.02;

            letter-spacing: -2px;

            font-weight: 900;

            margin-bottom: 27px;

            max-width: 850px;

            text-shadow:

                    0 7px 30px
                    rgba(0,0,0,.24);
        }


        .gradient-text {

            display: block;

            background:

                    linear-gradient(
                            90deg,
                            #75a0ff,
                            #a179ff,
                            #d38bff
                    );

            -webkit-background-clip:
                    text;

            -webkit-text-fill-color:
                    transparent;

            background-clip:
                    text;
        }


        /* =========================================================
                           DESCRIPTION
        ========================================================= */

        .subtitle {

            max-width: 660px;

            margin-bottom: 36px;

            color: #d7daeb;

            font-size: 19px;

            line-height: 1.7;
        }


        /* =========================================================
                           FEATURE DECORATION
        ========================================================= */

        .features {

            display: flex;

            flex-wrap: wrap;

            gap: 11px;

            margin-bottom: 38px;
        }


        .feature-dot {

            width: 46px;
            height: 5px;

            border-radius: 10px;

            background:

                    linear-gradient(
                            90deg,
                            #5c86ff,
                            #8856f4
                    );

            opacity: .75;
        }


        .feature-dot:nth-child(2) {

            width: 75px;
        }


        .feature-dot:nth-child(3) {

            width: 32px;
        }


        /* =========================================================
                           BUTTONS
        ========================================================= */

        .action-row {

            display: flex;

            align-items: center;

            flex-wrap: wrap;

            gap: 18px;
        }


        .get-started-btn {

            min-width: 235px;

            min-height: 59px;

            padding:
                    0 28px;

            display: inline-flex;

            align-items: center;

            justify-content: center;

            gap: 14px;

            border-radius: 14px;

            position: relative;

            overflow: hidden;

            background:

                    linear-gradient(
                            135deg,
                            #3b82f6,
                            #6739eb
                    );

            color: white;

            text-decoration: none;

            font-size: 16px;

            font-weight: 800;

            letter-spacing: .4px;

            box-shadow:

                    0 13px 35px
                    rgba(76,72,235,.36);

            transition:
                    transform .3s,
                    box-shadow .3s;
        }


        .get-started-btn::before {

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
                            rgba(255,255,255,.27),
                            transparent
                    );

            transition: .55s;
        }


        .get-started-btn:hover::before {

            left: 100%;
        }


        .get-started-btn:hover {

            transform:
                    translateY(-4px);

            box-shadow:

                    0 18px 42px
                    rgba(76,72,235,.50);
        }


        .arrow {

            font-size: 22px;

            transition: .25s;
        }


        .get-started-btn:hover
        .arrow {

            transform:
                    translateX(6px);
        }


        /* =========================================================
                           BOTTOM TEXT
        ========================================================= */

        .bottom-text {

            margin-top: 36px;

            max-width: 650px;

            color: #a5aec7;

            font-size: 14px;

            line-height: 1.7;
        }


        /* =========================================================
                           FLOATING CARD
        ========================================================= */

        .preview-card {

            position: absolute;

            right: 5%;

            bottom: 70px;

            width: 325px;

            padding: 23px;

            border-radius: 20px;

            background:
                    rgba(255,255,255,.10);

            border:
                    1px solid
                    rgba(255,255,255,.16);

            backdrop-filter:
                    blur(18px);

            box-shadow:

                    0 20px 55px
                    rgba(0,0,0,.28);

            z-index: 12;

            animation:
                    cardFloat
                    4s
                    ease-in-out
                    infinite;
        }


        @keyframes cardFloat {

            0%,
            100% {

                transform:
                        translateY(0);
            }

            50% {

                transform:
                        translateY(-10px);
            }

        }


        .preview-title {

            color: #bcc7e4;

            font-size: 13px;

            margin-bottom: 14px;

            font-weight: 600;
        }


        .preview-business {

            display: flex;

            align-items: center;

            gap: 14px;
        }


        .preview-icon {

            width: 50px;
            height: 50px;

            min-width: 50px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 14px;

            background:

                    linear-gradient(
                            135deg,
                            #527cff,
                            #7c4cff
                    );

            font-size: 24px;

            box-shadow:

                    0 7px 20px
                    rgba(82,76,255,.30);
        }


        .preview-business h3 {

            font-size: 16px;

            margin-bottom: 4px;
        }


        .preview-business p {

            color: #bdc6df;

            font-size: 12px;

            line-height: 1.5;
        }


        .preview-distance {

            margin-top: 16px;

            display: inline-block;

            padding:
                    7px 11px;

            border-radius: 20px;

            background:
                    rgba(100,135,255,.15);

            color: #b9caff;

            font-size: 12px;

            font-weight: 700;
        }


        /* =========================================================
                           SMALL SCROLL MARK
        ========================================================= */

        .scroll-mark {

            position: absolute;

            left: 50%;

            bottom: 22px;

            transform:
                    translateX(-50%);

            z-index: 20;

            color:
                    rgba(255,255,255,.55);

            font-size: 12px;

            text-align: center;

            animation:
                    scrollBounce
                    2s
                    infinite;
        }


        .scroll-mark span {

            display: block;

            margin-top: 5px;

            font-size: 19px;
        }


        @keyframes scrollBounce {

            0%,
            100% {

                transform:
                        translateX(-50%)
                        translateY(0);
            }

            50% {

                transform:
                        translateX(-50%)
                        translateY(7px);
            }

        }


        /* =========================================================
                           RESPONSIVE TABLET
        ========================================================= */

        @media(max-width:1050px) {

            .preview-card {

                display: none;
            }


            .hero-content {

                max-width: 760px;
            }

        }


        /* =========================================================
                           MOBILE
        ========================================================= */

        @media(max-width:700px) {

            .navbar {

                height: 75px;

                padding:
                        0 5%;
            }


            .logo {

                font-size: 21px;
            }


            .logo-icon {

                width: 38px;
                height: 38px;

                border-radius: 12px;
            }


            .nav-links {

                display: none;
            }


            .hero-container {

                width: 90%;

                min-height:
                        calc(
                                100vh
                                -
                                75px
                        );
            }


            .hero-content {

                width: 100%;

                padding:
                        70px 0
                        85px;

                text-align: center;
            }


            .badge {

                margin-left: auto;

                margin-right: auto;

                font-size: 11px;
            }


            .main-title {

                font-size:
                        clamp(
                                42px,
                                12vw,
                                58px
                        );

                letter-spacing: -1px;
            }


            .subtitle {

                font-size: 16px;

                margin-left: auto;

                margin-right: auto;
            }


            .features {

                justify-content: center;
            }


            .action-row {

                flex-direction: column;

                align-items: stretch;
            }


            .get-started-btn {

                width: 100%;
            }


            .bottom-text {

                text-align: center;

                margin-left: auto;

                margin-right: auto;
            }


            .scroll-mark {

                display: none;
            }

        }

    </style>

</head>


<body>


<!-- =========================================================
                         HERO
========================================================= -->

<section
        class="hero"
        id="home">


    <!-- DECORATION -->

    <div class="floating-shape shape-one"></div>

    <div class="floating-shape shape-two"></div>

    <div class="floating-shape shape-three"></div>


    <!-- =====================================================
                         NAVBAR
    ====================================================== -->

    <nav class="navbar">


        <a
                href="<%= request.getContextPath() %>/getstarted.jsp"
                class="logo">


            <div class="logo-icon">
            </div>


            <span>
                Business Finder
            </span>


        </a>



        <div class="nav-links">


            <a
                    href="#home"
                    class="active">

                Home

            </a>


            <a href="#features">

                Features

            </a>


            <a
                    href="<%= request.getContextPath() %>/login.jsp"
                    class="nav-login">

                Login

            </a>


            <a href="#contact">

                Contact

            </a>


        </div>


    </nav>



    <!-- =====================================================
                       HERO CONTENT
    ====================================================== -->

    <div class="hero-container">


        <div class="hero-content">


            <!-- BADGE -->

            <div class="badge">

                <span class="badge-dot">
                </span>

                FIND SHOPS NEAR YOU

            </div>



            <!-- ORIGINAL TITLE -->

            <h1 class="main-title">

                Discover Businesses

                <span class="gradient-text">

                    Near You.

                </span>

            </h1>



            <!-- ORIGINAL DESCRIPTION -->

            <p class="subtitle">

                Find nearby shops, medical stores,
                salons, repair services, restaurants
                and more using your live location
                and smart radius search.

            </p>



            <!-- VISUAL DIVIDERS -->

            <div
                    class="features"
                    id="features">

                <div class="feature-dot">
                </div>

                <div class="feature-dot">
                </div>

                <div class="feature-dot">
                </div>

            </div>



            <!-- ORIGINAL BUTTON -->

            <div class="action-row">


                <a
                        href="<%= request.getContextPath() %>/login.jsp"
                        class="get-started-btn">

                    GET STARTED

                    <span class="arrow">

                        →

                    </span>

                </a>


            </div>



            <!-- ORIGINAL BOTTOM TEXT -->

            <p
                    class="bottom-text"
                    id="contact">

                Search local businesses faster with
                Busines finder. Discover nearby services,
                compare distance and open business
                locations directly on the map.

            </p>


        </div>


    </div>



    <!-- =====================================================
                         FLOATING CARD
    ====================================================== -->

    <div class="preview-card">


        <div class="preview-title">

            🎯 Nearby discovery preview

        </div>


        <div class="preview-business">


            <div class="preview-icon">

                🎯

            </div>


            <div>

                <h3>

                    Find Nearby Businesses

                </h3>

                <p>

                    Search shops and services
                    around your location.

                </p>

            </div>


        </div>


        <div class="preview-distance">

            Live Location • Smart Radius

        </div>


    </div>



    <div class="scroll-mark">

        Explore BizFinder

        <span>
            ↓
        </span>

    </div>


</section>



<script>

    /* =========================================================
              SMALL NAVBAR ACTIVE LINK EFFECT
    ========================================================= */

    const navLinks =
        document.querySelectorAll(
            ".nav-links a"
        );


    navLinks.forEach(
        function(link) {


            link.addEventListener(
                "click",
                function() {


                    navLinks.forEach(
                        function(item) {

                            item.classList.remove(
                                "active"
                            );

                        }
                    );


                    /*
                     * Login navigates to another page,
                     * so active styling is mainly useful
                     * for section links.
                     */

                    if (
                        this.getAttribute("href")
                            .startsWith("#")
                    ) {

                        this.classList.add(
                            "active"
                        );

                    }

                }
            );

        }
    );


    /* =========================================================
               MOUSE PARALLAX FOR FLOATING SHAPES
    ========================================================= */

    document.addEventListener(
        "mousemove",
        function(event) {


            const x =
                (
                    event.clientX
                    /
                    window.innerWidth
                    -
                    .5
                );


            const y =
                (
                    event.clientY
                    /
                    window.innerHeight
                    -
                    .5
                );


            const shapeOne =
                document.querySelector(
                    ".shape-one"
                );


            const shapeTwo =
                document.querySelector(
                    ".shape-two"
                );


            if (shapeOne) {

                shapeOne.style.marginLeft =
                    (
                        x * 12
                    )
                    +
                    "px";


                shapeOne.style.marginTop =
                    (
                        y * 12
                    )
                    +
                    "px";

            }


            if (shapeTwo) {

                shapeTwo.style.marginLeft =
                    (
                        x * -8
                    )
                    +
                    "px";


                shapeTwo.style.marginTop =
                    (
                        y * -8
                    )
                    +
                    "px";

            }

        }
    );

</script>


</body>

</html>