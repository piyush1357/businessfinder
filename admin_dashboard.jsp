<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>BizFinder Admin Dashboard</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {

            font-family: Arial, sans-serif;

            background:
                    linear-gradient(
                            135deg,
                            #eef2ff,
                            #f8fafc
                    );

            min-height: 100vh;
        }


        /* =============================
           NAVBAR
        ============================= */

        .navbar {

            background:
                    linear-gradient(
                            135deg,
                            #0f172a,
                            #1e3a8a
                    );

            color: white;

            padding: 18px 45px;

            display: flex;
            justify-content: space-between;
            align-items: center;

            box-shadow:
                    0 4px 15px rgba(0,0,0,0.2);
        }


        .logo {

            font-size: 27px;

            font-weight: bold;
        }


        .logo span {
            color: #60a5fa;
        }


        .nav-links {

            display: flex;
            gap: 12px;
        }


        .nav-links a {

            text-decoration: none;

            color: white;

            padding: 10px 17px;

            border-radius: 8px;

            background: #2563eb;

            transition: 0.3s;
        }


        .nav-links a:hover {

            background: #3b82f6;

            transform: translateY(-2px);
        }


        /* =============================
           CONTAINER
        ============================= */

        .container {

            max-width: 1350px;

            margin: 40px auto;

            padding: 0 25px;
        }


        .heading {

            margin-bottom: 30px;
        }


        .heading h1 {

            color: #0f172a;

            font-size: 34px;
        }


        .heading p {

            margin-top: 8px;

            color: #64748b;
        }


        /* =============================
           DASHBOARD CARDS
        ============================= */

        .cards {

            display: grid;

            grid-template-columns:
        repeat(3, 1fr);

            gap: 22px;

            margin-bottom: 35px;
        }


        .card {

            background: white;

            padding: 28px;

            border-radius: 18px;

            box-shadow:
                    0 8px 25px
                    rgba(0,0,0,0.08);

            transition: 0.3s;

            position: relative;

            overflow: hidden;
        }


        .card:hover {

            transform:
                    translateY(-7px);

            box-shadow:
                    0 14px 30px
                    rgba(0,0,0,0.13);
        }


        .card::before {

            content: "";

            position: absolute;

            width: 6px;

            height: 100%;

            left: 0;

            top: 0;

            background: #2563eb;
        }


        .card-title {

            color: #64748b;

            font-size: 16px;

            font-weight: bold;

            margin-bottom: 15px;
        }


        .card-number {

            color: #1d4ed8;

            font-size: 39px;

            font-weight: bold;
        }


        .card-subtitle {

            color: #94a3b8;

            margin-top: 9px;

            font-size: 14px;
        }


        /* =============================
           SEARCH
        ============================= */

        .search-box {

            background: white;

            padding: 20px;

            border-radius: 15px 15px 0 0;

            display: flex;

            justify-content: space-between;

            align-items: center;
        }


        .search-box h2 {

            color: #172554;
        }


        .search-box input {

            width: 300px;

            padding: 11px 15px;

            border: 1px solid #cbd5e1;

            border-radius: 8px;

            outline: none;

            font-size: 14px;
        }


        .search-box input:focus {

            border-color: #2563eb;
        }


        /* =============================
           TABLE
        ============================= */

        .table-box {

            background: white;

            border-radius: 0 0 15px 15px;

            box-shadow:
                    0 8px 25px
                    rgba(0,0,0,0.08);

            overflow-x: auto;
        }


        table {

            width: 100%;

            border-collapse: collapse;
        }


        thead {

            background:
                    linear-gradient(
                            135deg,
                            #1e40af,
                            #2563eb
                    );

            color: white;
        }


        th {

            padding: 16px;

            text-align: left;

            font-size: 14px;
        }


        td {

            padding: 16px;

            border-bottom:
                    1px solid #e2e8f0;

            color: #334155;
        }


        tbody tr {

            transition: 0.2s;
        }


        tbody tr:hover {

            background: #eff6ff;
        }


        /* =============================
           BADGES
        ============================= */

        .login-badge {

            display: inline-block;

            background: #dbeafe;

            color: #1d4ed8;

            padding: 7px 14px;

            border-radius: 20px;

            font-weight: bold;
        }


        .active-badge {

            display: inline-block;

            background: #dcfce7;

            color: #15803d;

            padding: 7px 14px;

            border-radius: 20px;

            font-size: 13px;

            font-weight: bold;
        }


        /* =============================
           RESPONSIVE
        ============================= */

        @media(max-width:900px) {

            .cards {

                grid-template-columns:
            1fr;
            }

            .search-box {

                flex-direction: column;

                gap: 15px;

                align-items: stretch;
            }

            .search-box input {

                width: 100%;
            }
        }

    </style>

</head>


<body>


<!-- ==========================
     NAVBAR
========================== -->

<div class="navbar">

    <div class="logo">

        Buiness<span>Finder</span>
        Admin

    </div>


    <div class="nav-links">

        <a href=" Business Finde.jsp">
            Home
        </a>

        <a href="AdminDashboard">
            Refresh
        </a>

    </div>

</div>



<div class="container">


    <!-- ==========================
         HEADING
    ========================== -->

    <div class="heading">

        <h1>
            📊 Admin Dashboard
        </h1>

        <p>
            Manage and monitor BizFinder
            user login activity.
        </p>

    </div>



    <!-- ==========================
         CARDS
    ========================== -->

    <div class="cards">


        <div class="card">

            <div class="card-title">

                👥 TOTAL USERS

            </div>

            <div class="card-number">

                <%= request.getAttribute(
                        "totalUsers"
                ) %>

            </div>

            <div class="card-subtitle">

                Unique registered users

            </div>

        </div>



        <div class="card">

            <div class="card-title">

                🔐 TOTAL LOGINS

            </div>

            <div class="card-number">

                <%= request.getAttribute(
                        "totalLogins"
                ) %>

            </div>

            <div class="card-subtitle">

                Total login attempts saved

            </div>

        </div>



        <div class="card">

            <div class="card-title">

                📈 AVERAGE LOGINS

            </div>

            <div class="card-number">

                <%

                    Object usersObj =
                            request.getAttribute("totalUsers");

                    Object loginObj =
                            request.getAttribute("totalLogins");

                    int usersCount =
                            usersObj != null
                                    ? (Integer) usersObj
                                    : 0;

                    int loginCount =
                            loginObj != null
                                    ? (Integer) loginObj
                                    : 0;

                    double average =
                            usersCount == 0
                                    ? 0
                                    : (double) loginCount /
                                    usersCount;

                %>

                <%= String.format(
                        "%.1f",
                        average
                ) %>

            </div>

            <div class="card-subtitle">

                Login per user

            </div>

        </div>


    </div>



    <!-- ==========================
         USER LIST
    ========================== -->

    <div class="search-box">

        <h2>
            👤 User Login Details
        </h2>


        <input
                type="text"
                id="searchInput"
                placeholder="Search name, email or mobile..."
                onkeyup="searchUser()"
        >

    </div>



    <div class="table-box">

        <table id="userTable">


            <thead>

            <tr>

                <th>ID</th>

                <th>Name</th>

                <th>Mobile</th>

                <th>Email</th>

                <th>Login Count</th>

                <th>Last Login</th>

                <th>Status</th>

            </tr>

            </thead>


            <tbody>


            <%

                List<Map<String,Object>> userList =
                        (List<Map<String,Object>>)
                                request.getAttribute(
                                        "userList"
                                );

                if (userList != null
                        && !userList.isEmpty()) {

                    for (
                            Map<String,Object> user :
                            userList
                    ) {

            %>


            <tr>

                <td>

                    <%= user.get("id") %>

                </td>


                <td>

                    <strong>

                        <%= user.get("name") %>

                    </strong>

                </td>


                <td>

                    <%= user.get("mobile") %>

                </td>


                <td>

                    <%= user.get("email") %>

                </td>


                <td>

        <span class="login-badge">

            <%= user.get(
                    "loginCount"
            ) %>

            Times

        </span>

                </td>


                <td>

                    <%

                        Object lastLogin =
                                user.get("lastLogin");

                        if (lastLogin != null) {

                    %>

                    <%= lastLogin %>

                    <%

                    } else {

                    %>

                    No Login Time

                    <%

                        }

                    %>

                </td>


                <td>

        <span class="active-badge">

            ● Active

        </span>

                </td>

            </tr>


            <%

                }

            } else {

            %>


            <tr>

                <td
                        colspan="7"
                        style="
            text-align:center;
            padding:35px;
        "
                >

                    No user data found.

                </td>

            </tr>


            <%

                }

            %>


            </tbody>

        </table>

    </div>

</div>



<script>

    /* ==================================
       SEARCH USERS
    ================================== */

    function searchUser() {

        let input =
            document
                .getElementById(
                    "searchInput"
                )
                .value
                .toLowerCase();


        let table =
            document
                .getElementById(
                    "userTable"
                );


        let rows =
            table
                .getElementsByTagName(
                    "tr"
                );


        for (
            let i = 1;
            i < rows.length;
            i++
        ) {

            let text =
                rows[i]
                    .innerText
                    .toLowerCase();


            if (
                text.includes(
                    input
                )
            ) {

                rows[i]
                    .style
                    .display = "";

            } else {

                rows[i]
                    .style
                    .display = "none";

            }

        }

    }

</script>


</body>

</html>