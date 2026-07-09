<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurant Menu</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: "Segoe UI Emoji", "Segoe UI Symbol", Arial, sans-serif;
}

body{
    background:linear-gradient(135deg,#ff9a9e,#fad0c4,#fad0c4,#fbc2eb);
    min-height:100vh;
    padding:40px;
}

.container{
    width:90%;
    margin:auto;
    background:white;
    border-radius:20px;
    padding:30px;
    box-shadow:0px 10px 30px rgba(0,0,0,0.2);
}

h1{
    text-align:center;
    margin-bottom:30px;
    color:#ff4b2b;
    font-size:45px;
    letter-spacing:2px;
}

table{
    width:100%;
    border-collapse:collapse;
    overflow:hidden;
    border-radius:15px;
}

th{
    background:linear-gradient(45deg,#ff416c,#ff4b2b);
    color:white;
    padding:18px;
    font-size:20px;
}

td{
    padding:15px;
    text-align:center;
    font-size:18px;
    color:#333;
}

tr:nth-child(even){
    background:#f9f9f9;
}

tr:nth-child(odd){
    background:#fff;
}

tr:hover{
    background:#ffe0d3;
    transform:scale(1.01);
    transition:0.3s;
}

.price{
    color:green;
    font-weight:bold;
    font-size:20px;
}

.veg{
    color:green;
    font-weight:bold;
}

.nonveg{
    color:red;
    font-weight:bold;
}

.footer{
    text-align:center;
    margin-top:20px;
    color:#555;
    font-size:18px;
}

</style>

</head>

<body>

<div class="container">

<h1>🍴 Restaurant Menu 🍴</h1>

<table>

<tr>
    <th>Menu Item</th>
    <th>Category</th>
  
    <th>Full Price</th>
    <th>Half Price</th>
    <th>Quarter Price</th>
</tr>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try
{
    Class.forName("org.postgresql.Driver");

    con=DriverManager.getConnection(
    "jdbc:postgresql://localhost:5432/menu",
    "postgres",
    "Nishant"
    );

    String sql = "SELECT " +
            "m.m_name, " +
            "c.cg_name, " +
            "MAX(CASE WHEN s.size='FULL' THEN mp.price END) AS full_price, " +
            "MAX(CASE WHEN s.size='HALF' THEN mp.price END) AS half_price, " +
            "MAX(CASE WHEN s.size='Quarter' THEN mp.price END) AS quarter_price " +
            "FROM menutable m " +
            "JOIN category c ON m.cg_id=c.cg_id " +
            "JOIN menu_price mp ON m.m_id=mp.m_id " +
            "JOIN size s ON mp.s_id=s.s_id " +
            "GROUP BY m.m_id,m.m_name,c.cg_name " +
            "ORDER BY c.cg_name,m.m_name";

    ps=con.prepareStatement(sql);

    rs=ps.executeQuery();

    while(rs.next())
    {

        String category=rs.getString("cg_name");

%>

<tr>

<td><%= rs.getString("m_name") %></td>

<td class="<%= category.equals("VEG") ? "veg" : "nonveg" %>">
<%= category %>
</td>


<td class="price">
&#8377; <%= rs.getInt("full_price") %>
</td>

<td class="price">
&#8377; <%= rs.getInt("half_price") %>
</td>

<td class="price">
&#8377; <%= rs.getInt("quarter_price") %>
</td>

</tr>

<%
    }
}
catch(Exception e)
{
    out.println("<h2 style='color:red;text-align:center;'>"+e+"</h2>");
}
%>

</table>

<div class="footer">
✨ Fresh Food | Fast Service | Delicious Taste ✨
</div>

</div>

</body>
</html>