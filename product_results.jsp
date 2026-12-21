<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="bizfolder.Product" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Product Results | BizFinder</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f8;
        }

        /* Header */
        .header {
            background: #1f2937;
            color: white;
            padding: 20px;
            text-align: center;
        }

        .header h1 {
            margin: 0;
        }

        /* Search Box */
        .search-box {
            max-width: 700px;
            margin: 30px auto;
            display: flex;
            padding: 0 20px;
        }

        .search-box input {
            flex: 1;
            padding: 14px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 8px 0 0 8px;
            outline: none;
        }

        .search-box button {
            padding: 14px 25px;
            border: none;
            background: #2563eb;
            color: white;
            font-size: 16px;
            cursor: pointer;
            border-radius: 0 8px 8px 0;
        }

        .search-box button:hover {
            background: #1d4ed8;
        }

        /* Result heading */
        .result-title {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        /* Product container */
        .products {
            max-width: 1200px;
            margin: auto;
            padding: 20px;

            display: grid;

            grid-template-columns:
                    repeat(auto-fit, minmax(250px, 1fr));

            gap: 25px;
        }

        /* Product card */
        .card {
            background: white;
            padding: 18px;

            border-radius: 12px;

            box-shadow:
                    0 3px 12px rgba(0,0,0,0.12);

            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);

            box-shadow:
                    0 6px 18px rgba(0,0,0,0.18);
        }

        /* Product image */
        .card img {
            width: 100%;
            height: 200px;
            object-fit: contain;
            margin-bottom: 15px;
        }

        .card h3 {
            color: #222;
            margin: 10px 0;
        }

        .brand {
            color: #666;
        }

        .category {
            color: #777;
        }

        .price {
            color: #16a34a;
            font-size: 22px;
            font-weight: bold;
            margin-top: 10px;
        }

        .rating {
            color: #e69500;
            font-size: 17px;
            margin-top: 8px;
        }

        .description {
            color: #555;
            font-size: 14px;
            line-height: 1.5;
        }

        /* Error */
        .message {
            text-align: center;
            font-size: 20px;
            color: #555;
            margin-top: 40px;
        }

        .back {
            text-align: center;
            margin: 30px;
        }

        .back a {
            text-decoration: none;
            background: #1f2937;
            color: white;
            padding: 12px 20px;
            border-radius: 7px;
        }

    </style>

</head>

<body>

<div class="header">

    <h1>BizFinder Product Search</h1>

</div>


<!-- Search again -->

<form class="search-box"
      action="ProductSearchServlet"
      method="get">

    <input
            type="text"
            name="search"
            placeholder="Search mobile, clothes, appliances..."
            value="<%= request.getAttribute("search") != null
                     ? request.getAttribute("search")
                     : "" %>"
            required>

    <button type="submit">
        Search
    </button>

</form>


<%

    String search =
            (String) request.getAttribute("search");

    String error =
            (String) request.getAttribute("error");

    List<Product> products =
            (List<Product>)
                    request.getAttribute("products");

%>


<% if (search != null) { %>

<h2 class="result-title">

    Search Results for:
    "<%= search %>"

</h2>

<% } %>


<!-- API Error -->

<% if (error != null) { %>

<div class="message">

    <%= error %>

</div>

<% } %>


<!-- Products -->

<div class="products">

    <%

        if (products != null &&
                !products.isEmpty()) {

            for (Product product : products) {

    %>


    <div class="card">

        <!-- Image -->

        <img
                src="<%= product.getThumbnail() %>"
                alt="<%= product.getTitle() %>">


        <!-- Product name -->

        <h3>

            <%= product.getTitle() %>

        </h3>


        <!-- Brand -->

        <p class="brand">

            <strong>Brand:</strong>

            <%= product.getBrand() != null
                    ? product.getBrand()
                    : "N/A" %>

        </p>


        <!-- Category -->

        <p class="category">

            <strong>Category:</strong>

            <%= product.getCategory() %>

        </p>


        <!-- Description -->

        <p class="description">

            <%= product.getDescription() %>

        </p>


        <!-- Price -->

        <p class="price">

            $<%= product.getPrice() %>

        </p>


        <!-- Rating -->

        <p class="rating">

            ⭐ <%= product.getRating() %> / 5

        </p>


    </div>


    <%

        }

    } else if (error == null) {

    %>


    <div class="message">

        No products found.

    </div>


    <%

        }

    %>

</div>


<div class="back">

    <a href="bizfinder.jsp">

        ← Back to BizFinder

    </a>

</div>


</body>
</html>