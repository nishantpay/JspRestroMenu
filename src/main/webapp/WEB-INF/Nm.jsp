<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Welcome To JSP Page</h1>
<%
   String kp=request.getParameter("kp");
   out.print("Welcome To JSP Page");
   out.print("Welcome:");

%>

</body>
</html>