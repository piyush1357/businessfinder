<%@ page contentType="text/html;charset=UTF-8"
         language="java"
         isELIgnored="true" %>

<%
    String userName =
            (String) session.getAttribute("userName");

    if (userName == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>BizFinder - Smart Nearby Business Finder</title>


    <style>

        /* =========================================================
   GLOBAL
========================================================= */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {

            font-family:
                    "Segoe UI",
                    Arial,
                    Helvetica,
                    sans-serif;

            background:
                    linear-gradient(
                            180deg,
                            #f5f7ff,
                            #eef2ff
                    );

            color: #172554;

            overflow-x: hidden;
        }

        button,
        input {
            font-family: inherit;
        }


        /* =========================================================
   CUSTOM SCROLLBAR
========================================================= */

        ::-webkit-scrollbar {
            width: 10px;
        }

        ::-webkit-scrollbar-track {
            background: #eef2ff;
        }

        ::-webkit-scrollbar-thumb {

            background:
                    linear-gradient(
                            #4169e1,
                            #6739eb
                    );

            border-radius: 20px;
        }


        /* =========================================================
   NAVBAR
========================================================= */

        .navbar {

            position: absolute;

            top: 0;
            left: 0;

            width: 100%;

            min-height: 90px;

            padding: 0 5%;

            display: flex;
            align-items: center;
            justify-content: space-between;

            z-index: 1000;

            color: white;
        }


        .logo {

            display: flex;
            align-items: center;

            gap: 10px;

            color: white;

            text-decoration: none;

            font-size: 28px;

            font-weight: 800;

            letter-spacing: .5px;
        }


        .logo-icon {

            width: 45px;
            height: 45px;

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

            box-shadow:
                    0 8px 25px
                    rgba(82,74,255,.35);

            animation:
                    logoFloat 3s
                    ease-in-out infinite;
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


        .nav-links {

            display: flex;
            align-items: center;

            gap: 23px;
        }


        .nav-links a {

            position: relative;

            color: white;

            text-decoration: none;

            font-size: 15px;

            transition: .25s;
        }


        .nav-links > a:not(.logout-btn)::after {

            content: "";

            position: absolute;

            left: 0;
            bottom: -6px;

            width: 0;
            height: 2px;

            background: #8cb4ff;

            transition: .3s;
        }


        .nav-links > a:hover::after {

            width: 100%;
        }


        .user-name {

            padding:
                    10px 15px;

            border-radius: 12px;

            background:
                    rgba(255,255,255,.12);

            backdrop-filter:
                    blur(12px);

            border:
                    1px solid
                    rgba(255,255,255,.12);

            font-weight: 600;
        }


        .logout-btn {

            padding:
                    11px 18px;

            border-radius: 12px;

            background:
                    rgba(255,255,255,.13);

            border:
                    1px solid
                    rgba(255,255,255,.22);

            transition: .3s;
        }


        .logout-btn:hover {

            background: #ef4444;

            border-color: #ef4444;

            transform:
                    translateY(-2px);
        }


        /* =========================================================
   HERO
========================================================= */

        .hero {

            min-height: 730px;

            position: relative;

            overflow: hidden;

            background:

                    linear-gradient(
                            135deg,
                            rgba(12,7,48,.94),
                            rgba(47,22,110,.90),
                            rgba(30,58,138,.88)
                    ),

                    url(
                    "https://images.unsplash.com/photo-1519501025264-65ba15a82390?auto=format&fit=crop&w=1900&q=85"
                    );

            background-size: cover;

            background-position: center;

            color: white;

            display: flex;

            flex-direction: column;

            align-items: center;

            justify-content: center;

            text-align: center;

            padding:
                    130px 20px 120px;
        }


        /* decorative animated circles */

        .hero-circle {

            position: absolute;

            border-radius: 50%;

            filter: blur(2px);

            opacity: .25;

            pointer-events: none;
        }


        .circle-one {

            width: 300px;
            height: 300px;

            background: #714cff;

            left: -90px;
            top: 130px;

            animation:
                    floatingCircle 7s
                    ease-in-out infinite;
        }


        .circle-two {

            width: 380px;
            height: 380px;

            background: #2d8cff;

            right: -130px;
            bottom: -50px;

            animation:
                    floatingCircle 9s
                    ease-in-out infinite reverse;
        }


        @keyframes floatingCircle {

            0%,
            100% {

                transform:
                        translateY(0)
                        scale(1);
            }

            50% {

                transform:
                        translateY(-25px)
                        scale(1.08);
            }
        }


        .hero-content {

            position: relative;

            z-index: 5;

            width: 100%;

            display: flex;

            flex-direction: column;

            align-items: center;
        }


        .badge {

            padding:
                    11px 24px;

            border-radius: 30px;

            margin-bottom: 25px;

            background:
                    rgba(102,65,235,.22);

            border:
                    1px solid
                    rgba(164,137,255,.45);

            backdrop-filter:
                    blur(15px);

            font-size: 14px;

            font-weight: 700;

            animation:
                    fadeDown .7s
                    ease;
        }


        .hero h1 {

            max-width: 900px;

            font-size:
                    clamp(
                            38px,
                            6vw,
                            66px
                    );

            line-height: 1.06;

            margin-bottom: 20px;

            animation:
                    fadeUp .8s ease;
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


        .hero-subtitle {

            max-width: 760px;

            color: #dedcf3;

            font-size: 19px;

            line-height: 1.7;

            margin-bottom: 35px;

            animation:
                    fadeUp 1s ease;
        }


        @keyframes fadeUp {

            from {

                opacity: 0;

                transform:
                        translateY(25px);
            }

            to {

                opacity: 1;

                transform:
                        translateY(0);
            }
        }


        @keyframes fadeDown {

            from {

                opacity: 0;

                transform:
                        translateY(-20px);
            }

            to {

                opacity: 1;

                transform:
                        translateY(0);
            }
        }


        /* =========================================================
   SEARCH BAR
========================================================= */

        .search-panel {

            width:
                    min(
                            1200px,
                            97%
                    );

            position: relative;

            z-index: 10;
        }


        .search-box {

            width: 100%;

            min-height: 90px;

            display: flex;

            align-items: stretch;

            background:
                    rgba(255,255,255,.98);

            border-radius: 22px;

            color: #1e293b;

            box-shadow:
                    0 25px 60px
                    rgba(5,10,50,.32);

            overflow: hidden;

            animation:
                    searchEnter 1s ease;
        }


        @keyframes searchEnter {

            from {

                opacity: 0;

                transform:
                        translateY(30px)
                        scale(.97);
            }

            to {

                opacity: 1;

                transform:
                        translateY(0)
                        scale(1);
            }
        }


        .search-input {

            flex: 1;

            min-width: 220px;

            display: flex;

            align-items: center;

            gap: 12px;

            padding:
                    15px 20px;

            border-right:
                    1px solid #e5e7eb;
        }


        .input-icon {

            width: 40px;
            height: 40px;

            display: flex;
            align-items: center;
            justify-content: center;

            border-radius: 12px;

            background: #eef2ff;

            font-size: 20px;

            flex-shrink: 0;
        }


        .search-input input[type="text"] {

            width: 100%;

            border: none;

            outline: none;

            background: transparent;

            font-size: 16px;

            color: #172554;
        }


        .search-input input::placeholder {

            color: #94a3b8;
        }


        .location-btn {

            flex-shrink: 0;

            padding:
                    10px 13px;

            border-radius: 10px;

            border:
                    1px solid #c7d2fe;

            background: #eef2ff;

            color: #4f46e5;

            cursor: pointer;

            font-weight: 700;

            transition: .25s;
        }


        .location-btn:hover {

            background: #4f46e5;

            color: white;

            transform:
                    translateY(-2px);
        }


        /* =========================================================
   PROFESSIONAL RADIUS CONTROL
========================================================= */

        .radius-box {

            width: 285px;
            min-width: 285px;

            padding:
                    13px 18px 12px;

            border-right:
                    1px solid #e8eaf4;

            background:
                    linear-gradient(
                            145deg,
                            #ffffff,
                            #fafaff
                    );

            display: flex;

            flex-direction: column;

            justify-content: center;

            gap: 9px;
        }


        .radius-header {

            display: flex;

            align-items: center;

            justify-content: space-between;

            gap: 15px;
        }


        .radius-left {

            display: flex;

            align-items: center;

            gap: 9px;

            min-width: 0;
        }


        .radius-icon {

            width: 35px;
            height: 35px;
            min-width: 35px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 11px;

            background:
                    linear-gradient(
                            135deg,
                            #eef4ff,
                            #eeeaff
                    );

            color: #5b45e8;

            font-size: 17px;

            box-shadow:
                    inset 0 0 0 1px
                    rgba(99,73,230,.05);
        }


        .radius-text {

            display: flex;

            flex-direction: column;

            align-items: flex-start;

            line-height: 1.2;
        }


        .radius-title {

            color: #34425e;

            font-size: 12px;

            font-weight: 800;

            white-space: nowrap;
        }


        .radius-subtitle {

            margin-top: 3px;

            color: #9aa4b7;

            font-size: 9px;

            font-weight: 600;

            white-space: nowrap;
        }


        .radius-value {

            min-width: 61px;

            padding:
                    7px 9px;

            text-align: center;

            border-radius: 10px;

            background:
                    linear-gradient(
                            135deg,
                            #3b82f6,
                            #693bea
                    );

            color: white;

            font-size: 12px;

            font-weight: 800;

            letter-spacing: .2px;

            box-shadow:
                    0 6px 16px
                    rgba(90,64,230,.24);

            transition:
                    transform .2s ease,
                    box-shadow .2s ease;
        }


        .radius-value.pop {

            transform:
                    scale(1.10);

            box-shadow:
                    0 8px 20px
                    rgba(90,64,230,.32);
        }


        .radius-slider-container {

            position: relative;

            width: 100%;

            padding:
                    3px 2px;
        }


        #radius {

            --slider-progress: 21.05%;

            width: 100%;

            height: 6px;

            display: block;

            appearance: none;
            -webkit-appearance: none;

            border: none;

            border-radius: 30px;

            outline: none;

            cursor: pointer;

            background:
                    linear-gradient(
                            90deg,
                            #3b82f6 0%,
                            #6d3de8 var(--slider-progress),
                            #e3e7f0 var(--slider-progress),
                            #e3e7f0 100%
                    );
        }


        #radius::-webkit-slider-thumb {

            appearance: none;
            -webkit-appearance: none;

            width: 21px;
            height: 21px;

            border-radius: 50%;

            border:
                    4px solid white;

            background:
                    linear-gradient(
                            135deg,
                            #397cf3,
                            #7139eb
                    );

            box-shadow:
                    0 2px 8px
                    rgba(45,55,100,.25),
                    0 0 0 3px
                    rgba(102,63,230,.12);

            cursor: grab;

            transition:
                    transform .18s ease,
                    box-shadow .18s ease;
        }


        #radius::-webkit-slider-thumb:hover {

            transform:
                    scale(1.18);

            box-shadow:
                    0 3px 10px
                    rgba(45,55,100,.28),
                    0 0 0 6px
                    rgba(102,63,230,.13);
        }


        #radius::-webkit-slider-thumb:active {

            cursor: grabbing;

            transform:
                    scale(1.08);
        }


        #radius::-moz-range-thumb {

            width: 14px;
            height: 14px;

            border-radius: 50%;

            border:
                    4px solid white;

            background:
                    linear-gradient(
                            135deg,
                            #397cf3,
                            #7139eb
                    );

            box-shadow:
                    0 2px 8px
                    rgba(45,55,100,.25),
                    0 0 0 3px
                    rgba(102,63,230,.12);

            cursor: grab;
        }


        .radius-scale {

            width: 100%;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding:
                    0 1px;

            color: #a0a9bb;

            font-size: 9px;

            font-weight: 600;
        }


        .radius-scale span {

            min-width: 16px;

            text-align: center;

            transition:
                    color .2s ease,
                    transform .2s ease;
        }


        .radius-scale span.active {

            color: #5e42e8;

            font-weight: 800;

            transform:
                    scale(1.08);
        }


        /* =========================================================
   SEARCH BUTTON
========================================================= */

        .search-btn {

            width: 170px;

            border: none;

            color: white;

            cursor: pointer;

            font-size: 17px;

            font-weight: 700;

            background:
                    linear-gradient(
                            135deg,
                            #3b82f6,
                            #6d3de8
                    );

            position: relative;

            overflow: hidden;

            transition: .3s;
        }


        .search-btn::before {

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
                            rgba(255,255,255,.25),
                            transparent
                    );

            transition: .5s;
        }


        .search-btn:hover::before {

            left: 100%;
        }


        .search-btn:hover {

            transform:
                    scale(1.02);
        }


        .search-btn:disabled {

            cursor: not-allowed;

            opacity: .65;
        }


        /* =========================================================
   LOCATION STATUS
========================================================= */

        .location-status {

            display: inline-flex;

            margin-top: 18px;

            padding:
                    9px 16px;

            min-height: 38px;

            align-items: center;

            border-radius: 25px;

            background:
                    rgba(255,255,255,.08);

            border:
                    1px solid
                    rgba(255,255,255,.12);

            backdrop-filter:
                    blur(10px);

            color: #e4e7ff;

            font-size: 14px;

            font-weight: 600;
        }


        /* =========================================================
   MAIN CONTENT
========================================================= */

        .content-wrapper {

            width:
                    min(
                            1260px,
                            94%
                    );

            margin:
                    -55px auto 0;

            position: relative;

            z-index: 20;
        }


        /* =========================================================
   QUICK CATEGORY SECTION
========================================================= */

        .explore-box {

            background: white;

            border-radius: 25px;

            padding: 30px;

            box-shadow:
                    0 15px 45px
                    rgba(56,71,128,.10);
        }


        .section-heading {

            display: flex;

            justify-content: space-between;

            align-items: flex-end;

            gap: 20px;

            margin-bottom: 22px;
        }


        .section-heading h2 {

            font-size: 28px;

            color: #172554;
        }


        .section-heading p {

            margin-top: 6px;

            color: #8290ab;
        }


        .category-grid {

            display: grid;

            grid-template-columns:
        repeat(
            8,
            1fr
        );

            gap: 12px;
        }


        .category {

            min-height: 105px;

            padding: 15px 8px;

            border-radius: 17px;

            border:
                    1px solid #eef2ff;

            background:
                    linear-gradient(
                            145deg,
                            #ffffff,
                            #f8f9ff
                    );

            display: flex;

            flex-direction: column;

            align-items: center;

            justify-content: center;

            gap: 9px;

            cursor: pointer;

            transition: .3s;
        }


        .category:hover {

            transform:
                    translateY(-7px);

            background:
                    linear-gradient(
                            145deg,
                            #eef2ff,
                            #f5f3ff
                    );

            box-shadow:
                    0 12px 25px
                    rgba(79,70,229,.12);
        }


        .category.active {

            color: white;

            background:
                    linear-gradient(
                            135deg,
                            #3b82f6,
                            #6739eb
                    );

            border-color: transparent;
        }


        .category-icon {

            font-size: 30px;

            transition: .3s;
        }


        .category:hover
        .category-icon {

            transform:
                    scale(1.18)
                    rotate(-5deg);
        }


        .category-name {

            font-size: 13px;

            font-weight: 700;

            color: #586b8d;
        }


        .category.active
        .category-name {

            color: white;
        }


        /* =========================================================
   POPULAR BRANDS
========================================================= */

        .brand-section {

            margin-top: 35px;
        }


        .brand-title {

            display: flex;

            align-items: center;

            gap: 8px;

            margin-bottom: 15px;

            color: #334155;

            font-size: 18px;

            font-weight: 700;
        }


        .brand-list {

            display: flex;

            flex-wrap: wrap;

            gap: 10px;
        }


        .brand-chip {

            padding:
                    10px 16px;

            border-radius: 30px;

            border:
                    1px solid #dfe5ff;

            background: #f8f9ff;

            color: #4f46e5;

            cursor: pointer;

            font-weight: 600;

            transition: .25s;
        }


        .brand-chip:hover,
        .brand-chip.active {

            color: white;

            background:
                    linear-gradient(
                            135deg,
                            #4169e1,
                            #6739eb
                    );

            transform:
                    translateY(-3px);

            box-shadow:
                    0 8px 18px
                    rgba(79,70,229,.22);
        }


        /* =========================================================
   RECENT SEARCH
========================================================= */

        .recent-wrapper {

            margin-top: 20px;

            display: none;
        }


        .recent-wrapper.show {

            display: block;
        }


        .recent-title {

            color: #64748b;

            font-size: 14px;

            font-weight: 700;

            margin-bottom: 10px;
        }


        .recent-list {

            display: flex;

            flex-wrap: wrap;

            gap: 8px;
        }


        .recent-chip {

            padding:
                    8px 13px;

            border: none;

            border-radius: 20px;

            background: #f1f5ff;

            color: #53658a;

            cursor: pointer;

            transition: .2s;
        }


        .recent-chip:hover {

            background: #e4e9ff;

            color: #4f46e5;
        }


        /* =========================================================
   RESULT SECTION
========================================================= */

        .results-section {

            margin-top: 75px;

            scroll-margin-top: 20px;
        }


        .result-header {

            display: flex;

            align-items: flex-end;

            justify-content: space-between;

            gap: 20px;

            margin-bottom: 25px;
        }


        .result-header h2 {

            font-size: 36px;

            color: #172554;
        }


        .result-header p {

            margin-top: 8px;

            color: #7184a5;

            line-height: 1.6;
        }


        .result-count {

            margin-top: 8px;

            color: #4f46e5;

            font-weight: 700;
        }


        .result-actions {

            display: flex;

            gap: 10px;
        }


        .sort-select {

            padding:
                    10px 15px;

            border:
                    1px solid #d9e0f5;

            border-radius: 10px;

            background: white;

            color: #405274;

            outline: none;
        }


        /* =========================================================
   RESULTS GRID
========================================================= */

        .listings {

            display: grid;

            grid-template-columns:
        repeat(
            2,
            minmax(0,1fr)
        );

            gap: 24px;
        }


        /* =========================================================
   BUSINESS CARD
========================================================= */

        .business-card {

            position: relative;

            background:
                    linear-gradient(
                            145deg,
                            #ffffff,
                            #fbfcff
                    );

            border:
                    1px solid
                    #edf0fb;

            border-radius: 23px;

            padding: 25px;

            overflow: hidden;

            box-shadow:
                    0 10px 30px
                    rgba(40,60,100,.08);

            transition:
                    transform .3s,
                    box-shadow .3s;

            animation:
                    cardAppear .5s
                    ease both;
        }


        @keyframes cardAppear {

            from {

                opacity: 0;

                transform:
                        translateY(25px);
            }

            to {

                opacity: 1;

                transform:
                        translateY(0);
            }
        }


        .business-card::before {

            content: "";

            position: absolute;

            left: 0;
            top: 0;

            width: 5px;
            height: 100%;

            background:
                    linear-gradient(
                            #4169e1,
                            #6739eb
                    );

            opacity: 0;

            transition: .3s;
        }


        .business-card:hover {

            transform:
                    translateY(-7px);

            box-shadow:
                    0 18px 45px
                    rgba(51,65,140,.15);
        }


        .business-card:hover::before {

            opacity: 1;
        }


        .card-top {

            display: flex;

            align-items: flex-start;

            gap: 15px;
        }


        .business-avatar {

            width: 52px;
            height: 52px;

            flex-shrink: 0;

            display: flex;

            align-items: center;
            justify-content: center;

            border-radius: 16px;

            background:
                    linear-gradient(
                            135deg,
                            #eef2ff,
                            #e8e7ff
                    );

            font-size: 25px;
        }


        .business-main {

            flex: 1;
        }


        .business-category {

            margin-bottom: 6px;

            color: #5b48e8;

            font-size: 12px;

            font-weight: 800;

            letter-spacing: .6px;

            text-transform: uppercase;
        }


        .business-card h3 {

            padding-right: 95px;

            color: #172554;

            font-size: 22px;

            line-height: 1.3;
        }


        .recommend-badge {

            position: absolute;

            top: 20px;
            right: 20px;

            padding:
                    7px 11px;

            border-radius: 20px;

            background: #eaf9ef;

            color: #218447;

            font-size: 11px;

            font-weight: 800;
        }


        .favorite-btn {

            position: absolute;

            right: 20px;
            bottom: 20px;

            width: 42px;
            height: 42px;

            border-radius: 50%;

            border:
                    1px solid #e5e7eb;

            background: white;

            cursor: pointer;

            font-size: 20px;

            transition: .25s;
        }


        .favorite-btn:hover {

            transform:
                    scale(1.1);

            background: #fff1f2;
        }


        .favorite-btn.saved {

            background: #fff1f2;

            border-color: #fecdd3;
        }


        .business-details {

            margin-top: 18px;

            padding-top: 15px;

            border-top:
                    1px solid #eef1f7;
        }


        .business-info {

            margin:
                    9px 0;

            color: #677895;

            line-height: 1.55;

            overflow-wrap: anywhere;
        }


        .business-info-label {

            color: #344766;

            font-weight: 700;
        }


        .distance {

            display: inline-block;

            margin-top: 13px;

            padding:
                    7px 12px;

            border-radius: 20px;

            background: #eef2ff;

            color: #493af2;

            font-size: 13px;

            font-weight: 700;
        }


        /* =========================================================
   CARD BUTTONS
========================================================= */

        .card-buttons {

            display: flex;

            flex-wrap: wrap;

            gap: 9px;

            margin-top: 18px;

            padding-right: 48px;
        }


        .card-btn {

            min-width: 105px;

            flex: 1;

            padding:
                    11px 12px;

            border-radius: 11px;

            border:
                    1px solid #d8e0ff;

            background: white;

            color: #4c3ff0;

            font-weight: 700;

            cursor: pointer;

            transition: .25s;
        }


        .card-btn:hover {

            background: #eef1ff;

            transform:
                    translateY(-2px);
        }


        .primary-btn {

            border: none;

            color: white;

            background:
                    linear-gradient(
                            135deg,
                            #4169e1,
                            #6739eb
                    );
        }


        .primary-btn:hover {

            background:
                    linear-gradient(
                            135deg,
                            #3158ca,
                            #5730cf
                    );
        }


        /* =========================================================
   LOADING
========================================================= */

        .loading-box,
        .message-box {

            grid-column:
                    1 / -1;

            min-height: 230px;

            padding: 45px;

            border-radius: 22px;

            background: white;

            box-shadow:
                    0 10px 30px
                    rgba(40,60,100,.07);

            display: flex;

            flex-direction: column;

            align-items: center;

            justify-content: center;

            text-align: center;

            color: #657897;
        }


        .loading {

            width: 52px;
            height: 52px;

            margin-bottom: 18px;

            border:
                    5px solid #e5e7eb;

            border-top-color: #633bea;

            border-radius: 50%;

            animation:
                    spin .75s
                    linear infinite;
        }


        @keyframes spin {

            to {

                transform:
                        rotate(360deg);
            }
        }


        .searching-dots span {

            display: inline-block;

            animation:
                    dotBounce 1s
                    infinite;
        }


        .searching-dots span:nth-child(2) {
            animation-delay: .15s;
        }


        .searching-dots span:nth-child(3) {
            animation-delay: .30s;
        }


        @keyframes dotBounce {

            0%,
            100% {
                transform:
                        translateY(0);
            }

            50% {
                transform:
                        translateY(-4px);
            }
        }


        /* =========================================================
   STATS
========================================================= */

        .stats {

            width:
                    min(
                            1260px,
                            94%
                    );

            margin:
                    80px auto;

            display: grid;

            grid-template-columns:
        repeat(4,1fr);

            gap: 20px;
        }


        .stat {

            min-height: 160px;

            background: white;

            border-radius: 22px;

            display: flex;

            flex-direction: column;

            align-items: center;

            justify-content: center;

            text-align: center;

            box-shadow:
                    0 10px 30px
                    rgba(50,70,110,.07);

            transition: .3s;
        }


        .stat:hover {

            transform:
                    translateY(-7px);

            box-shadow:
                    0 16px 35px
                    rgba(50,70,110,.12);
        }


        .stat-icon {

            font-size: 28px;

            margin-bottom: 9px;
        }


        .stat h3 {

            color: #4169e1;

            font-size: 30px;

            margin-bottom: 5px;
        }


        .stat p {

            color: #8295b5;
        }


        /* =========================================================
   FOOTER
========================================================= */

        footer {

            margin-top: 80px;

            min-height: 180px;

            padding:
                    40px 6%;

            color: white;

            background:
                    linear-gradient(
                            135deg,
                            #0c1429,
                            #121f42
                    );

            display: flex;

            align-items: center;

            justify-content: space-between;

            gap: 30px;
        }


        .footer-logo {

            display: flex;

            align-items: center;

            gap: 10px;
        }


        .footer-text {

            margin-top: 8px;

            color: #8190ad;

            font-size: 14px;

            line-height: 1.6;
        }


        /* =========================================================
   TOAST
========================================================= */

        .toast {

            position: fixed;

            right: 25px;
            bottom: 25px;

            max-width: 330px;

            padding:
                    14px 18px;

            color: white;

            background:
                    linear-gradient(
                            135deg,
                            #4338ca,
                            #6d3de8
                    );

            border-radius: 13px;

            box-shadow:
                    0 15px 35px
                    rgba(0,0,0,.2);

            opacity: 0;

            transform:
                    translateY(30px);

            pointer-events: none;

            z-index: 5000;

            transition: .3s;
        }


        .toast.show {

            opacity: 1;

            transform:
                    translateY(0);
        }


        /* =========================================================
   RESPONSIVE
========================================================= */

        @media(max-width:1100px) {

            .category-grid {

                grid-template-columns:
            repeat(4,1fr);
            }

        }


        @media(max-width:950px) {

            .search-box {

                flex-direction: column;

                overflow: hidden;
            }


            .search-input {

                width: 100%;

                border-right: none;

                border-bottom:
                        1px solid #e5e7eb;
            }


            .radius-box {

                width: 100%;

                min-width: 100%;

                padding:
                        16px 22px;

                border-right: none;

                border-bottom:
                        1px solid #e5e7eb;
            }


            .search-btn {

                width: 100%;

                min-height: 65px;
            }


            .listings {

                grid-template-columns:
            1fr;
            }


            .stats {

                grid-template-columns:
            repeat(2,1fr);
            }


            .nav-links > a:not(.logout-btn) {

                display: none;
            }

        }


        @media(max-width:650px) {

            .navbar {

                padding:
                        0 18px;
            }


            .logo {

                font-size: 21px;
            }


            .logo-icon {

                width: 38px;
                height: 38px;
            }


            .user-name {

                display: none;
            }


            .hero {

                min-height: 780px;

                padding-top: 120px;
            }


            .hero-subtitle {

                font-size: 16px;
            }


            .content-wrapper {

                width: 95%;
            }


            .explore-box {

                padding: 22px 15px;
            }


            .category-grid {

                grid-template-columns:
            repeat(2,1fr);
            }


            .result-header {

                align-items: flex-start;

                flex-direction: column;
            }


            .result-header h2 {

                font-size: 29px;
            }


            .stats {

                grid-template-columns:
            1fr;
            }


            footer {

                text-align: center;

                flex-direction: column;
            }

        }

    </style>

</head>


<body>


<!-- =====================================================
                       NAVBAR
===================================================== -->

<nav class="navbar">

    <a
            class="logo"
            href="<%= request.getContextPath() %>/bizfinder.jsp">

        <span class="logo-icon">
            ⌾
        </span>

        BUSINESS FINDER

    </a>


    <div class="nav-links">

        <a href="#home">
            Home
        </a>

        <a href="#categories">
            Categories
        </a>

        <a href="#results">
            Nearby
        </a>

        <span class="user-name">

            👤 <%= userName %>

        </span>

        <a
                class="logout-btn"
                href="<%= request.getContextPath() %>/LogoutServlet">

            Logout

        </a>

    </div>

</nav>


<!-- =====================================================
                       HERO
===================================================== -->

<section
        class="hero"
        id="home">

    <div class="hero-circle circle-one"></div>

    <div class="hero-circle circle-two"></div>


    <div class="hero-content">

        <div class="badge">

            ✨ FIND SHOPS NEAR YOU
        </div>


        <h1>

            Discover The Best

            <span class="gradient-text">
                Shop Near You
            </span>

        </h1>


        <p class="hero-subtitle">

            Search petrol pumps, cafes, hotels,
            restaurants, malls, mobile shops,
            hospitals, showrooms and famous brands
            around your location.

        </p>


        <!-- =================================================
                           SEARCH
        ================================================= -->

        <div class="search-panel">

            <form
                    class="search-box"
                    id="searchForm">


                <!-- SEARCH -->

                <div class="search-input">

                    <div class="input-icon">
                        🔍
                    </div>

                    <input
                            type="text"
                            id="shopInput"
                            list="businessSuggestions"
                            placeholder="Search KFC, Petrol, Cafe, Tata Motors..."
                            autocomplete="off">

                </div>


                <!-- AREA -->

                <div class="search-input">

                    <div class="input-icon">
                        🎯
                    </div>

                    <input
                            type="text"
                            id="areaInput"
                            placeholder="Enter area or city..."
                            autocomplete="off">

                    <input
                            type="hidden"
                            id="latitude">

                    <input
                            type="hidden"
                            id="longitude">

                    <button
                            type="button"
                            class="location-btn"
                            onclick="getMyLocation()">

                        🎯 Live

                    </button>

                </div>


                <!-- PROFESSIONAL RADIUS -->

                <div class="radius-box">

                    <div class="radius-header">

                        <div class="radius-left">

                            <div class="radius-icon">
                                🚙
                            </div>

                            <div class="radius-text">

                                <span class="radius-title">
                                    Search Radius
                                </span>

                                <span class="radius-subtitle">
                                    Distance around location
                                </span>

                            </div>

                        </div>


                        <div
                                class="radius-value"
                                id="radiusValue">

                            5 KM

                        </div>

                    </div>


                    <div class="radius-slider-container">

                        <input
                                type="range"
                                id="radius"
                                min="1"
                                max="20"
                                step="1"
                                value="5"
                                oninput="updateRadiusLabel(this.value)">

                    </div>


                    <div class="radius-scale">

                        <span data-radius="1">1</span>

                        <span data-radius="5">5</span>

                        <span data-radius="10">10</span>

                        <span data-radius="15">15</span>

                        <span data-radius="20">20</span>

                    </div>

                </div>


                <button
                        type="submit"
                        id="searchButton"
                        class="search-btn">

                    🔍 Search

                </button>

            </form>


            <div
                    id="locationStatus"
                    class="location-status">

                🎯 Use Live Location or enter area manually.

            </div>

        </div>

    </div>

</section>


<!-- =====================================================
                       DATALIST
===================================================== -->

<datalist id="businessSuggestions">

    <option value="Petrol Pump">
    <option value="Hotel">
    <option value="Cafe">
    <option value="Restaurant">
    <option value="Shopping Mall">
    <option value="Mobile Shop">
    <option value="Mobile Repair">
    <option value="Hospital">
    <option value="Pharmacy">
    <option value="ATM">
    <option value="Bank">
    <option value="Grocery">
    <option value="Car Showroom">
    <option value="Bike Showroom">
    <option value="Cinema">
    <option value="Gym">
    <option value="Salon">
    <option value="Electronics">

    <option value="KFC">
    <option value="McDonalds">
    <option value="Burger King">
    <option value="Dominos">
    <option value="Pizza Hut">
    <option value="Starbucks">
    <option value="Cafe Coffee Day">

    <option value="D Mart">
    <option value="Croma">
    <option value="Reliance Digital">
    <option value="Titan">
    <option value="Tanishq">
    <option value="Zudio">
    <option value="Westside">

    <option value="Royal Enfield">
    <option value="KTM">

    <option value="Tata Motors">
    <option value="Mahindra">
    <option value="Maruti Suzuki">
    <option value="BMW">
    <option value="Mercedes Benz">
    <option value="Audi">
    <option value="Hyundai">
    <option value="Kia">
    <option value="Toyota">

</datalist>


<!-- =====================================================
                    MAIN CONTENT
===================================================== -->

<main class="content-wrapper">


    <!-- =================================================
                       CATEGORIES
    ================================================= -->

    <section
            class="explore-box"
            id="categories">


        <div class="section-heading">

            <div>

                <h2>
                    Explore Nearby
                </h2>

                <p>
                    Choose what you want to find around you.
                </p>

            </div>

        </div>


        <div
                class="category-grid"
                id="categoryList">
        </div>


        <!-- POPULAR BRANDS -->

        <div class="brand-section">

            <div class="brand-title">

                ⭐ Popular Brands & Showrooms

            </div>

            <div
                    class="brand-list"
                    id="brandList">
            </div>

        </div>


        <!-- RECENT SEARCH -->

        <div
                class="recent-wrapper"
                id="recentWrapper">

            <div class="recent-title">

                🕘 Recent Searches

            </div>

            <div
                    class="recent-list"
                    id="recentList">
            </div>

        </div>


    </section>


    <!-- =================================================
                         RESULTS
    ================================================= -->

    <section
            class="results-section"
            id="results">


        <div class="result-header">

            <div>

                <h2>
                    Nearby Businesses
                </h2>

                <p id="resultSubtitle">

                    Search for shops, restaurants,
                    services or famous brands near you.

                </p>

                <div
                        class="result-count"
                        id="resultCount">
                </div>

            </div>


            <div class="result-actions">

                <select
                        class="sort-select"
                        id="sortSelect"
                        onchange="sortCurrentResults()">

                    <option value="nearest">
                        Nearest First
                    </option>

                    <option value="name">
                        Name A-Z
                    </option>

                </select>

            </div>

        </div>


        <div
                class="listings"
                id="businessResults">

            <div class="message-box">

                <div style="font-size:50px;margin-bottom:15px;">
                    🔎
                </div>

                <strong>
                    Start searching
                </strong>

                <br><br>

                Search a business or choose
                one of the categories above.

            </div>

        </div>


    </section>

</main>


<!-- =====================================================
                         STATS
===================================================== -->

<section class="stats">

    <div class="stat">

        <div class="stat-icon">
            🎯
        </div>

        <h3>
            GPS
        </h3>

        <p>
            Live Location Search
        </p>

    </div>


    <div class="stat">

        <div class="stat-icon">
            🚙
        </div>

        <h3>
            1–20 KM
        </h3>

        <p>
            Adjustable Radius
        </p>

    </div>


    <div class="stat">

        <div class="stat-icon">
            🏪
        </div>

        <h3>
            20+
        </h3>

        <p>
            Business Categories
        </p>

    </div>


    <div class="stat">

        <div class="stat-icon">
            ⭐
        </div>

        <h3>
            Brands
        </h3>

        <p>
            Famous Shops & Showrooms
        </p>

    </div>

</section>


<!-- =====================================================
                         FOOTER
===================================================== -->

<footer>

    <div>

        <div class="footer-logo">

            <h2>
                ⌾ Business Finder
            </h2>

        </div>

        <p class="footer-text">

            Smart nearby business discovery platform.

        </p>

    </div>


    <div class="footer-text">

        © <%= java.time.Year.now().getValue() %>
        BizFinder

        <br>

        Map data © OpenStreetMap contributors

    </div>

</footer>


<!-- TOAST -->

<div
        class="toast"
        id="toast">
</div>


<script>



    var selectedCategory = "";

    var searchInProgress = false;

    var locationMode = "manual";

    var currentResults = [];

    var currentUserLat = null;

    var currentUserLon = null;


    /* =========================================================
   CATEGORY DATA
========================================================= */

    var categoryData = [

        {
            icon: "⛽",
            name: "Petrol",
            search: "Petrol Pump"
        },

        {
            icon: "🏨",
            name: "Hotel",
            search: "Hotel"
        },

        {
            icon: "☕",
            name: "Cafe",
            search: "Cafe"
        },

        {
            icon: "🍔",
            name: "Food",
            search: "Restaurant"
        },

        {
            icon: "🛍️",
            name: "Mall",
            search: "Shopping Mall"
        },

        {
            icon: "📱",
            name: "Mobile",
            search: "Mobile Shop"
        },

        {
            icon: "🏥",
            name: "Hospital",
            search: "Hospital"
        },

        {
            icon: "💊",
            name: "Medical",
            search: "Pharmacy"
        },

        {
            icon: "🏧",
            name: "ATM",
            search: "ATM"
        },

        {
            icon: "🛒",
            name: "Grocery",
            search: "Grocery"
        },

        {
            icon: "🚗",
            name: "Car",
            search: "Car Showroom"
        },

        {
            icon: "🏍️",
            name: "Bike",
            search: "Bike Showroom"
        },

        {
            icon: "🎬",
            name: "Cinema",
            search: "Cinema"
        },

        {
            icon: "🏋️",
            name: "Gym",
            search: "Gym"
        },

        {
            icon: "✂️",
            name: "Salon",
            search: "Salon"
        },

        {
            icon: "💻",
            name: "Electronics",
            search: "Electronics"
        }

    ];


    /* =========================================================
   BRAND DATA
========================================================= */

    var brandData = [

        "KFC",

        "McDonalds",

        "Burger King",

        "Dominos",

        "Pizza Hut",

        "Starbucks",

        "Cafe Coffee Day",

        "D Mart",

        "Croma",

        "Reliance Digital",

        "Titan",

        "Tanishq",

        "Zudio",

        "Westside",

        "Royal Enfield",

        "KTM",

        "Tata Motors",

        "Mahindra",

        "Maruti Suzuki",

        "BMW",

        "Mercedes Benz",

        "Audi",

        "Hyundai",

        "Kia",

        "Toyota"
    ];


    /* =========================================================
   CREATE CATEGORY + BRAND BUTTONS
========================================================= */

    function createQuickOptions() {

        var categoryList =
            document.getElementById(
                "categoryList"
            );


        categoryData.forEach(
            function(item) {

                var category =
                    document.createElement(
                        "div"
                    );


                category.className =
                    "category";


                category.innerHTML =

                    '<div class="category-icon">'
                    +
                    item.icon
                    +
                    '</div>'

                    +

                    '<div class="category-name">'
                    +
                    item.name
                    +
                    '</div>';


                category.onclick =
                    function() {

                        selectQuickSearch(
                            item.search,
                            this
                        );
                    };


                categoryList.appendChild(
                    category
                );

            }
        );


        var brandList =
            document.getElementById(
                "brandList"
            );


        brandData.forEach(
            function(brand) {

                var button =
                    document.createElement(
                        "button"
                    );


                button.type =
                    "button";


                button.className =
                    "brand-chip";


                button.innerText =
                    brand;


                button.onclick =
                    function() {

                        selectQuickSearch(
                            brand,
                            this
                        );
                    };


                brandList.appendChild(
                    button
                );

            }
        );

    }


    /* =========================================================
   QUICK SEARCH SELECT
========================================================= */

    function selectQuickSearch(
        value,
        element
    ) {

        document
            .getElementById(
                "shopInput"
            )
            .value =
            value;


        selectedCategory =
            value;


        clearActiveQuickButtons();


        if (element) {

            element
                .classList
                .add(
                    "active"
                );
        }


        showToast(
            "Selected: " + value
        );

    }


    /* =========================================================
   CLEAR ACTIVE
========================================================= */

    function clearActiveQuickButtons() {

        var active =
            document.querySelectorAll(
                ".category.active, .brand-chip.active"
            );


        active.forEach(
            function(item) {

                item
                    .classList
                    .remove(
                        "active"
                    );

            }
        );

    }


    /* =========================================================
   FORM
========================================================= */

    document
        .getElementById(
            "searchForm"
        )
        .addEventListener(
            "submit",
            function(event) {

                event.preventDefault();

                startSearch();

            }
        );


    /* =========================================================
   AREA MANUAL INPUT
========================================================= */

    document
        .getElementById(
            "areaInput"
        )
        .addEventListener(
            "input",
            function() {

                locationMode =
                    "manual";


                document
                    .getElementById(
                        "latitude"
                    )
                    .value = "";


                document
                    .getElementById(
                        "longitude"
                    )
                    .value = "";

            }
        );


    /* =========================================================
   PROFESSIONAL RADIUS SLIDER
========================================================= */

    function updateRadiusLabel(
        value
    ) {

        var slider =
            document.getElementById(
                "radius"
            );


        var valueBox =
            document.getElementById(
                "radiusValue"
            );


        var currentValue =
            parseInt(
                value
            );


        var minimum =
            parseInt(
                slider.min
            );


        var maximum =
            parseInt(
                slider.max
            );


        /* UPDATE KM VALUE */

        valueBox.innerText =
            currentValue
            +
            " KM";


        /* UPDATE BLUE/PURPLE PROGRESS */

        var percentage =

            (
                (
                    currentValue
                    -
                    minimum
                )

                /

                (
                    maximum
                    -
                    minimum
                )
            )

            *
            100;


        slider.style.setProperty(

            "--slider-progress",

            percentage + "%"
        );


        /* VALUE BADGE ANIMATION */

        valueBox
            .classList
            .remove(
                "pop"
            );


        void valueBox.offsetWidth;


        valueBox
            .classList
            .add(
                "pop"
            );


        setTimeout(

            function() {

                valueBox
                    .classList
                    .remove(
                        "pop"
                    );

            },

            180
        );


        /* HIGHLIGHT NEAREST SCALE LABEL */

        var labels =
            document.querySelectorAll(
                ".radius-scale span"
            );


        var closestLabel =
            null;


        var smallestDifference =
            Infinity;


        labels.forEach(

            function(label) {

                label
                    .classList
                    .remove(
                        "active"
                    );


                var number =
                    parseInt(
                        label.getAttribute(
                            "data-radius"
                        )
                    );


                var difference =
                    Math.abs(
                        currentValue
                        -
                        number
                    );


                if (
                    difference
                    <
                    smallestDifference
                ) {

                    smallestDifference =
                        difference;


                    closestLabel =
                        label;

                }

            }

        );


        if (closestLabel) {

            closestLabel
                .classList
                .add(
                    "active"
                );

        }

    }


    /* =========================================================
   LIVE LOCATION
========================================================= */

    function getMyLocation() {

        var status =
            document.getElementById(
                "locationStatus"
            );


        var areaInput =
            document.getElementById(
                "areaInput"
            );


        if (!navigator.geolocation) {

            status.innerText =
                "❌ Browser does not support Live Location.";

            return;
        }


        if (!window.isSecureContext) {

            status.innerText =
                "❌ Open using localhost or HTTPS.";

            return;
        }


        status.innerText =
            "📍 Detecting your location...";


        areaInput.value =
            "Detecting location...";


        navigator.geolocation
            .getCurrentPosition(

                function(position) {

                    var latitude =
                        position.coords.latitude;


                    var longitude =
                        position.coords.longitude;


                    currentUserLat =
                        latitude;


                    currentUserLon =
                        longitude;


                    locationMode =
                        "live";


                    document
                        .getElementById(
                            "latitude"
                        )
                        .value =
                        latitude;


                    document
                        .getElementById(
                            "longitude"
                        )
                        .value =
                        longitude;


                    areaInput.value =
                        "Current Location";


                    status.innerText =

                        "✅ GPS detected successfully";


                    reverseGeocode(
                        latitude,
                        longitude
                    );

                },


                function(error) {

                    document
                        .getElementById(
                            "latitude"
                        )
                        .value = "";


                    document
                        .getElementById(
                            "longitude"
                        )
                        .value = "";


                    areaInput.value = "";


                    if (error.code === 1) {

                        status.innerText =
                            "❌ Location permission blocked.";

                    }

                    else if (
                        error.code === 2
                    ) {

                        status.innerText =
                            "❌ Location unavailable.";

                    }

                    else {

                        status.innerText =
                            "❌ Location detection failed.";
                    }

                },

                {

                    enableHighAccuracy:
                        true,

                    timeout:
                        20000,

                    maximumAge:
                        0

                }

            );

    }


    /* =========================================================
   REVERSE GEOCODE
========================================================= */

    async function reverseGeocode(
        latitude,
        longitude
    ) {

        var status =
            document.getElementById(
                "locationStatus"
            );


        try {

            var url =

                "https://nominatim.openstreetmap.org/reverse"

                + "?format=jsonv2"

                + "&lat="
                + encodeURIComponent(
                    latitude
                )

                + "&lon="
                + encodeURIComponent(
                    longitude
                )

                + "&zoom=16"

                + "&addressdetails=1";


            var response =
                await fetch(url);


            var data =
                await response.json();


            var address =
                data.address || {};


            var area =

                address.suburb

                ||

                address.neighbourhood

                ||

                address.village

                ||

                address.town

                ||

                address.city

                ||

                address.city_district

                ||

                "Current Location";


            document
                .getElementById(
                    "areaInput"
                )
                .value =
                area;


            status.innerText =
                "✅ Live Location: "
                + area;


            showToast(
                "📍 Location detected: "
                + area
            );

        }

        catch (error) {

            status.innerText =
                "✅ GPS Location detected.";

        }

    }


    /* =========================================================
   START SEARCH
========================================================= */

    async function startSearch() {

        if (searchInProgress) {

            return;
        }


        var searchButton =
            document.getElementById(
                "searchButton"
            );


        var searchText =
            document
                .getElementById(
                    "shopInput"
                )
                .value
                .trim();


        var areaText =
            document
                .getElementById(
                    "areaInput"
                )
                .value
                .trim();


        var latitude =
            document
                .getElementById(
                    "latitude"
                )
                .value;


        var longitude =
            document
                .getElementById(
                    "longitude"
                )
                .value;


        var radius =
            parseInt(

                document
                    .getElementById(
                        "radius"
                    )
                    .value
            );


        var status =
            document.getElementById(
                "locationStatus"
            );


        if (searchText === "") {

            status.innerText =
                "❌ Enter shop, service or brand.";

            showToast(
                "Please enter something to search."
            );

            return;
        }


        searchInProgress =
            true;


        searchButton.disabled =
            true;


        searchButton.innerText =
            "Searching...";


        showLoading();


        try {


            if (

                locationMode === "manual"

                ||

                latitude === ""

                ||

                longitude === ""
            ) {


                if (

                    areaText === ""

                    ||

                    areaText ===
                    "Current Location"

                    ||

                    areaText ===
                    "Detecting location..."
                ) {

                    throw new Error(
                        "Enter area or use Live Location."
                    );
                }


                status.innerText =
                    "📍 Finding "
                    + areaText
                    + "...";


                var coordinates =
                    await geocodeArea(
                        areaText
                    );


                latitude =
                    coordinates.lat;


                longitude =
                    coordinates.lon;


                document
                    .getElementById(
                        "latitude"
                    )
                    .value =
                    latitude;


                document
                    .getElementById(
                        "longitude"
                    )
                    .value =
                    longitude;

            }


            currentUserLat =
                parseFloat(
                    latitude
                );


            currentUserLon =
                parseFloat(
                    longitude
                );


            status.innerText =

                "🔎 Searching "

                + searchText

                + " within "

                + radius

                + " KM";


            saveRecentSearch(
                searchText
            );


            var businesses =
                await searchNearbyBusinesses(

                    currentUserLat,

                    currentUserLon,

                    radius,

                    searchText
                );


            displayBusinesses(

                businesses,

                currentUserLat,

                currentUserLon,

                radius,

                searchText
            );


            status.innerText =
                "✅ Search completed";


        }

        catch (error) {


            console.error(
                error
            );


            showMessage(
                "❌ "
                + error.message
            );


            status.innerText =
                "❌ "
                + error.message;

        }

        finally {


            searchInProgress =
                false;


            searchButton.disabled =
                false;


            searchButton.innerText =
                "🔍 Search";

        }

    }


    /* =========================================================
   GEOCODE AREA
========================================================= */

    async function geocodeArea(
        area
    ) {

        var url =

            "https://nominatim.openstreetmap.org/search"

            + "?format=jsonv2"

            + "&limit=1"

            + "&countrycodes=in"

            + "&q="

            + encodeURIComponent(
                area
            );


        var response =
            await fetch(url);


        if (!response.ok) {

            throw new Error(
                "Area search failed."
            );
        }


        var data =
            await response.json();


        if (
            !data
            ||
            data.length === 0
        ) {

            throw new Error(
                "Area not found."
            );
        }


        return {

            lat:
                parseFloat(
                    data[0].lat
                ),

            lon:
                parseFloat(
                    data[0].lon
                )

        };

    }


    /* =========================================================
   CALL SERVLET
========================================================= */

    async function searchNearbyBusinesses(

        latitude,

        longitude,

        radiusKM,

        searchText

    ) {

        var url =

            "<%= request.getContextPath() %>"

            + "/NearbyBusinessServlet"

            + "?latitude="

            + encodeURIComponent(
                latitude
            )

            + "&longitude="

            + encodeURIComponent(
                longitude
            )

            + "&radius="

            + encodeURIComponent(
                radiusKM
            )

            + "&search="

            + encodeURIComponent(
                searchText
            );


        var response =
            await fetch(

                url,

                {

                    method:
                        "GET",

                    headers: {

                        "Accept":
                            "application/json"
                    },

                    cache:
                        "no-store"
                }

            );


        var responseText =
            await response.text();


        var data;


        try {

            data =
                JSON.parse(
                    responseText
                );

        }

        catch (error) {

            throw new Error(

                "Server returned invalid data."
            );
        }


        if (!response.ok) {

            console.error(
                data
            );

            return [];
        }


        if (
            data.error
        ) {

            console.error(
                data.error
            );

            return [];
        }


        if (
            !Array.isArray(
                data.elements
            )
        ) {

            return [];
        }


        return data.elements;

    }


    function displayBusinesses(

        businesses,

        userLat,

        userLon,

        radius,

        searchText

    ) {

        var results = [];


        businesses.forEach(
            function(business) {

                var tags =
                    business.tags || {};


                var lat =
                    null;


                var lon =
                    null;


                if (

                    business.lat != null

                    &&

                    business.lon != null
                ) {

                    lat =
                        business.lat;

                    lon =
                        business.lon;
                }

                else if (
                    business.center
                ) {

                    lat =
                        business.center.lat;

                    lon =
                        business.center.lon;
                }


                if (
                    lat == null
                    ||
                    lon == null
                ) {

                    return;
                }


                var distance =
                    calculateDistance(

                        userLat,

                        userLon,

                        parseFloat(lat),

                        parseFloat(lon)
                    );


                if (
                    distance <= radius
                ) {

                    results.push({

                        tags:
                        tags,

                        latitude:
                            parseFloat(lat),

                        longitude:
                            parseFloat(lon),

                        distance:
                        distance

                    });

                }

            }
        );


        currentResults =
            results;


        sortCurrentResults(
            false,
            searchText,
            radius
        );

    }


    /* =========================================================
   SORT
========================================================= */

    function sortCurrentResults(

        scroll,

        searchText,

        radius

    ) {

        if (scroll === undefined) {

            scroll = true;
        }


        var sortType =
            document
                .getElementById(
                    "sortSelect"
                )
                .value;


        if (
            sortType === "name"
        ) {

            currentResults.sort(
                function(a,b) {

                    var nameA =
                        getBusinessName(
                            a.tags
                        )
                            .toLowerCase();


                    var nameB =
                        getBusinessName(
                            b.tags
                        )
                            .toLowerCase();


                    return nameA.localeCompare(
                        nameB
                    );

                }
            );

        }

        else {

            currentResults.sort(
                function(a,b) {

                    return (
                        a.distance
                        -
                        b.distance
                    );

                }
            );

        }


        renderCurrentResults(
            searchText,
            radius,
            scroll
        );

    }


    /* =========================================================
   RENDER RESULTS
========================================================= */

    function renderCurrentResults(

        searchText,

        radius,

        scroll
    ) {

        var container =
            document.getElementById(
                "businessResults"
            );


        var resultCount =
            document.getElementById(
                "resultCount"
            );


        var subtitle =
            document.getElementById(
                "resultSubtitle"
            );


        container.innerHTML = "";


        if (
            currentResults.length === 0
        ) {

            container.innerHTML =

                '<div class="message-box">'

                +

                '<div style="font-size:55px;margin-bottom:15px;">'
                +
                '📭'
                +
                '</div>'

                +

                '<strong>No nearby businesses found</strong>'

                +

                '<br><br>'

                +

                'Try increasing the radius or searching another category.'

                +

                '</div>';


            resultCount.innerText =
                "0 businesses found";


            subtitle.innerText =
                "No matching place was found in this area.";


            return;
        }


        subtitle.innerText =

            "Best nearby results sorted using your selected preference.";


        resultCount.innerText =

            currentResults.length

            + " businesses found";


        currentResults.forEach(
            function(item,index) {

                createBusinessCard(

                    container,

                    item,

                    index
                );

            }
        );


        if (scroll) {

            document
                .getElementById(
                    "results"
                )
                .scrollIntoView({

                    behavior:
                        "smooth",

                    block:
                        "start"

                });
        }

    }


    /* =========================================================
   BUSINESS NAME
========================================================= */

    function getBusinessName(
        tags
    ) {

        return (

            tags.name

            ||

            tags["name:en"]

            ||

            tags.brand

            ||

            tags.operator

            ||

            "Unnamed Business"
        );

    }


    /* =========================================================
   CREATE BUSINESS CARD
========================================================= */

    function createBusinessCard(

        container,

        item,

        index

    ) {

        var tags =
            item.tags || {};


        var name =
            getBusinessName(
                tags
            );


        var category =

            tags.shop

            ||

            tags.amenity

            ||

            tags.tourism

            ||

            tags.healthcare

            ||

            tags.leisure

            ||

            "Local Business";


        var phone =

            tags.phone

            ||

            tags["contact:phone"]

            ||

            tags.mobile

            ||

            tags["contact:mobile"]

            ||

            "";


        var website =

            tags.website

            ||

            tags["contact:website"]

            ||

            tags.url

            ||

            "";


        var openingHours =

            tags.opening_hours

            ||

            "";


        var operator =

            tags.brand

            ||

            tags.operator

            ||

            "";


        var address =
            buildAddress(
                tags
            );


        if (
            address ===
            "Address not available"
        ) {

            var searchedArea =
                document
                    .getElementById(
                        "areaInput"
                    )
                    .value
                    .trim();


            address =
                searchedArea !== ""
                    ?
                    searchedArea
                    :
                    "Nearby Area";
        }


        var card =
            document.createElement(
                "div"
            );


        card.className =
            "business-card";


        card.style.animationDelay =
            (
                index * 0.06
            )
            + "s";


        if (index === 0) {

            var recommend =
                document.createElement(
                    "div"
                );


            recommend.className =
                "recommend-badge";


            recommend.innerText =
                "⭐ Nearest";


            card.appendChild(
                recommend
            );
        }


        var top =
            document.createElement(
                "div"
            );


        top.className =
            "card-top";


        var avatar =
            document.createElement(
                "div"
            );


        avatar.className =
            "business-avatar";


        avatar.innerText =
            getCategoryIcon(
                category
            );


        top.appendChild(
            avatar
        );


        var main =
            document.createElement(
                "div"
            );


        main.className =
            "business-main";


        var categoryDiv =
            document.createElement(
                "div"
            );


        categoryDiv.className =
            "business-category";


        categoryDiv.innerText =
            formatCategory(
                category
            );


        main.appendChild(
            categoryDiv
        );


        var title =
            document.createElement(
                "h3"
            );


        title.innerText =
            name;


        main.appendChild(
            title
        );


        top.appendChild(
            main
        );


        card.appendChild(
            top
        );


        var details =
            document.createElement(
                "div"
            );


        details.className =
            "business-details";


        addInfo(
            details,
            "📍",
            "Address",
            address
        );


        if (
            operator !== ""
            &&
            operator !== name
        ) {

            addInfo(
                details,
                "🏢",
                "Brand",
                operator
            );
        }


        if (phone !== "") {

            addInfo(
                details,
                "📞",
                "Phone",
                phone
            );
        }


        if (
            openingHours !== ""
        ) {

            addInfo(
                details,
                "🕒",
                "Hours",
                openingHours
            );
        }


        card.appendChild(
            details
        );


        var distance =
            document.createElement(
                "div"
            );


        distance.className =
            "distance";


        distance.innerText =

            "📏 "

            + item.distance.toFixed(2)

            + " KM away";


        card.appendChild(
            distance
        );


        var buttons =
            document.createElement(
                "div"
            );


        buttons.className =
            "card-buttons";


        createButton(

            buttons,

            "📍 Map",

            "primary-btn",

            function() {

                openMap(
                    item.latitude,
                    item.longitude
                );

            }

        );


        createButton(

            buttons,

            "🧭 Directions",

            "",

            function() {

                openDirections(
                    item.latitude,
                    item.longitude
                );

            }

        );


        if (phone !== "") {

            createButton(

                buttons,

                "📞 Call",

                "",

                function() {

                    var firstPhone =

                        String(phone)
                            .split(";")[0]
                            .trim();


                    window.location.href =
                        "tel:"
                        + firstPhone;

                }

            );
        }


        if (
            website !== ""
        ) {

            createButton(

                buttons,

                "🌐 Website",

                "",

                function() {

                    openWebsite(
                        website
                    );

                }

            );
        }


        card.appendChild(
            buttons
        );


        /* FAVORITE */

        var favoriteButton =
            document.createElement(
                "button"
            );


        favoriteButton.type =
            "button";


        favoriteButton.className =
            "favorite-btn";


        var favorite =
            isFavorite(
                name
            );


        if (favorite) {

            favoriteButton.classList.add(
                "saved"
            );

            favoriteButton.innerText =
                "❤️";

        }

        else {

            favoriteButton.innerText =
                "🤍";
        }


        favoriteButton.onclick =
            function() {

                toggleFavorite(

                    name,

                    address,

                    item.latitude,

                    item.longitude,

                    favoriteButton
                );

            };


        card.appendChild(
            favoriteButton
        );


        container.appendChild(
            card
        );

    }


    /* =========================================================
   ADD INFO
========================================================= */

    function addInfo(

        parent,

        icon,

        label,

        value

    ) {

        var line =
            document.createElement(
                "div"
            );


        line.className =
            "business-info";


        var labelSpan =
            document.createElement(
                "span"
            );


        labelSpan.className =
            "business-info-label";


        labelSpan.innerText =
            icon
            + " "
            + label
            + ": ";


        var valueSpan =
            document.createElement(
                "span"
            );


        valueSpan.innerText =
            value;


        line.appendChild(
            labelSpan
        );


        line.appendChild(
            valueSpan
        );


        parent.appendChild(
            line
        );

    }


    /* =========================================================
   CREATE BUTTON
========================================================= */

    function createButton(

        container,

        text,

        extraClass,

        clickHandler

    ) {

        var button =
            document.createElement(
                "button"
            );


        button.type =
            "button";


        button.className =
            "card-btn "
            + extraClass;


        button.innerText =
            text;


        button.onclick =
            clickHandler;


        container.appendChild(
            button
        );

    }


    /* =========================================================
   CATEGORY ICON
========================================================= */

    function getCategoryIcon(
        category
    ) {

        var text =
            String(category)
                .toLowerCase();


        if (
            text.includes("fuel")
        ) return "⛽";


        if (
            text.includes("restaurant")
            ||
            text.includes("fast_food")
        ) return "🍔";


        if (
            text.includes("cafe")
        ) return "☕";


        if (
            text.includes("hotel")
        ) return "🏨";


        if (
            text.includes("mobile")
        ) return "📱";


        if (
            text.includes("hospital")
            ||
            text.includes("clinic")
            ||
            text.includes("pharmacy")
        ) return "🏥";


        if (
            text.includes("car")
        ) return "🚗";


        if (
            text.includes("motorcycle")
        ) return "🏍️";


        if (
            text.includes("supermarket")
            ||
            text.includes("convenience")
        ) return "🛒";


        if (
            text.includes("electronics")
        ) return "💻";


        return "🏪";

    }


    /* =========================================================
   ADDRESS
========================================================= */

    function buildAddress(
        tags
    ) {

        if (!tags) {

            return "Address not available";
        }


        if (
            tags["addr:full"]
        ) {

            return tags["addr:full"];
        }


        var address = [];


        function add(value) {

            if (
                value
                &&
                address.indexOf(value)
                === -1
            ) {

                address.push(
                    value
                );
            }

        }


        add(
            tags["addr:housename"]
        );

        add(
            tags["addr:housenumber"]
        );

        add(
            tags["addr:street"]
        );

        add(
            tags["addr:place"]
        );

        add(
            tags["addr:neighbourhood"]
        );

        add(
            tags["addr:suburb"]
        );

        add(
            tags["addr:city"]
        );

        add(
            tags["addr:district"]
        );

        add(
            tags["addr:state"]
        );

        add(
            tags["addr:postcode"]
        );


        if (
            address.length > 0
        ) {

            return address.join(
                ", "
            );
        }


        return "Address not available";

    }


    /* =========================================================
   DISTANCE
========================================================= */

    function calculateDistance(

        lat1,

        lon1,

        lat2,

        lon2

    ) {

        var earthRadius =
            6371;


        var dLat =
            toRadians(
                lat2 - lat1
            );


        var dLon =
            toRadians(
                lon2 - lon1
            );


        var a =

            Math.sin(dLat / 2)
            *
            Math.sin(dLat / 2)

            +

            Math.cos(
                toRadians(lat1)
            )

            *

            Math.cos(
                toRadians(lat2)
            )

            *

            Math.sin(dLon / 2)

            *

            Math.sin(dLon / 2);


        var c =

            2

            *

            Math.atan2(

                Math.sqrt(a),

                Math.sqrt(
                    1 - a
                )
            );


        return (
            earthRadius
            *
            c
        );

    }


    function toRadians(
        value
    ) {

        return (

            value

            *

            Math.PI

            /

            180
        );

    }


    /* =========================================================
   MAP
========================================================= */

    function openMap(

        latitude,

        longitude

    ) {

        var url =

            "https://www.openstreetmap.org/"

            + "?mlat="

            + latitude

            + "&mlon="

            + longitude

            + "#map=18/"

            + latitude

            + "/"

            + longitude;


        window.open(
            url,
            "_blank"
        );

    }


    /* =========================================================
   DIRECTIONS
========================================================= */

    function openDirections(

        destinationLatitude,

        destinationLongitude

    ) {

        var url =

            "https://www.google.com/maps/dir/?api=1"

            + "&destination="

            + encodeURIComponent(

                destinationLatitude
                +
                ","
                +
                destinationLongitude
            );


        if (
            currentUserLat != null
            &&
            currentUserLon != null
        ) {

            url +=

                "&origin="

                +

                encodeURIComponent(

                    currentUserLat
                    +
                    ","
                    +
                    currentUserLon
                );
        }


        url +=
            "&travelmode=driving";


        window.open(
            url,
            "_blank"
        );

    }


    /* =========================================================
   WEBSITE
========================================================= */

    function openWebsite(
        url
    ) {

        if (!url) {

            return;
        }


        var finalURL =
            url;


        if (

            !finalURL.startsWith(
                "http://"
            )

            &&

            !finalURL.startsWith(
                "https://"
            )
        ) {

            finalURL =
                "https://"
                + finalURL;
        }


        window.open(
            finalURL,
            "_blank"
        );

    }


    /* =========================================================
   LOADING
========================================================= */

    function showLoading() {

        document
            .getElementById(
                "resultCount"
            )
            .innerText = "";


        document
            .getElementById(
                "resultSubtitle"
            )
            .innerText =
            "Finding the best nearby businesses...";


        document
            .getElementById(
                "businessResults"
            )
            .innerHTML =

            '<div class="loading-box">'

            +

            '<div class="loading"></div>'

            +

            '<strong>Searching nearby places'

            +

            '<span class="searching-dots">'

            +

            '<span>.</span>'

            +

            '<span>.</span>'

            +

            '<span>.</span>'

            +

            '</span>'

            +

            '</strong>'

            +

            '<br>'

            +

            'Please wait while BizFinder checks nearby businesses.'

            +

            '</div>';

    }


    /* =========================================================
   MESSAGE
========================================================= */

    function showMessage(
        message
    ) {

        document
            .getElementById(
                "resultCount"
            )
            .innerText = "";


        document
            .getElementById(
                "resultSubtitle"
            )
            .innerText =
            "Search could not be completed.";


        document
            .getElementById(
                "businessResults"
            )
            .innerHTML =

            '<div class="message-box">'

            +

            escapeHTML(
                message
            )

            +

            '</div>';

    }


    /* =========================================================
   RECENT SEARCHES
========================================================= */

    function saveRecentSearch(
        value
    ) {

        var searches =

            JSON.parse(

                localStorage.getItem(
                    "bizfinderRecent"
                )

                ||

                "[]"
            );


        searches =
            searches.filter(
                function(item) {

                    return (
                        item.toLowerCase()
                        !==
                        value.toLowerCase()
                    );

                }
            );


        searches.unshift(
            value
        );


        searches =
            searches.slice(
                0,
                6
            );


        localStorage.setItem(

            "bizfinderRecent",

            JSON.stringify(
                searches
            )
        );


        loadRecentSearches();

    }


    /* =========================================================
   LOAD RECENT
========================================================= */

    function loadRecentSearches() {

        var searches =

            JSON.parse(

                localStorage.getItem(
                    "bizfinderRecent"
                )

                ||

                "[]"
            );


        var wrapper =
            document.getElementById(
                "recentWrapper"
            );


        var list =
            document.getElementById(
                "recentList"
            );


        list.innerHTML = "";


        if (
            searches.length === 0
        ) {

            wrapper.classList.remove(
                "show"
            );

            return;
        }


        wrapper.classList.add(
            "show"
        );


        searches.forEach(
            function(value) {

                var button =
                    document.createElement(
                        "button"
                    );


                button.type =
                    "button";


                button.className =
                    "recent-chip";


                button.innerText =
                    "🔎 "
                    + value;


                button.onclick =
                    function() {

                        document
                            .getElementById(
                                "shopInput"
                            )
                            .value =
                            value;


                        window.scrollTo({

                            top: 250,

                            behavior:
                                "smooth"

                        });

                    };


                list.appendChild(
                    button
                );

            }
        );

    }


    /* =========================================================
   FAVORITES
========================================================= */

    function getFavorites() {

        return JSON.parse(

            localStorage.getItem(
                "bizfinderFavorites"
            )

            ||

            "[]"
        );

    }


    function isFavorite(
        name
    ) {

        var favorites =
            getFavorites();


        return favorites.some(
            function(item) {

                return (
                    item.name === name
                );

            }
        );

    }


    function toggleFavorite(

        name,

        address,

        latitude,

        longitude,

        button

    ) {

        var favorites =
            getFavorites();


        var index =
            favorites.findIndex(
                function(item) {

                    return (
                        item.name
                        ===
                        name
                    );

                }
            );


        if (
            index >= 0
        ) {

            favorites.splice(
                index,
                1
            );


            button.innerText =
                "🤍";


            button.classList.remove(
                "saved"
            );


            showToast(
                "Removed from favourites"
            );

        }

        else {

            favorites.push({

                name:
                name,

                address:
                address,

                latitude:
                latitude,

                longitude:
                longitude

            });


            button.innerText =
                "❤️";


            button.classList.add(
                "saved"
            );


            showToast(
                "❤️ Added to favourites"
            );

        }


        localStorage.setItem(

            "bizfinderFavorites",

            JSON.stringify(
                favorites
            )
        );

    }


    /* =========================================================
   TOAST
========================================================= */

    var toastTimer;


    function showToast(
        message
    ) {

        var toast =
            document.getElementById(
                "toast"
            );


        toast.innerText =
            message;


        toast.classList.add(
            "show"
        );


        clearTimeout(
            toastTimer
        );


        toastTimer =
            setTimeout(
                function() {

                    toast.classList.remove(
                        "show"
                    );

                },
                2500
            );

    }


    /* =========================================================
   FORMAT
========================================================= */

    function formatCategory(
        value
    ) {

        return String(value)
            .replace(
                /_/g,
                " "
            );

    }


    /* =========================================================
   SECURITY
========================================================= */

    function escapeHTML(
        value
    ) {

        return String(value)

            .replace(
                /&/g,
                "&amp;"
            )

            .replace(
                /</g,
                "&lt;"
            )

            .replace(
                />/g,
                "&gt;"
            )

            .replace(
                /"/g,
                "&quot;"
            )

            .replace(
                /'/g,
                "&#039;"
            );

    }


    /* =========================================================
   INITIAL PAGE LOAD
========================================================= */

    createQuickOptions();

    loadRecentSearches();


    /* Initialize professional radius slider */

    updateRadiusLabel(

        document
            .getElementById(
                "radius"
            )
            .value

    );

</script>


</body>
</html>