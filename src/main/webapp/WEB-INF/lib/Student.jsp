<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
       <%
       int n1=Integer.parseInt(request.getParameter("number1"));
       int n2=Integer.parseInt(request.getParameter("number2"));
        int sum=n1+n2;
        out.print("sum:"+sum);
        if(sum%2==0)
        {
        	out.print("Even");
        }
        else
        {
        	out.print("Odd");
        }
       %>
</body>
</html>