<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="/resources/List_style.css">
</head>
<body>
<%@ include file="/Home.jsp" %> 
	<h1>게시글 목록</h1>
<div class="container"> 
	<c:forEach items="${list }" var="b">
		<div class="inner-grid">
			<p>${b.bno }</p>
			<p><a href="/brd/detail?bno=${b.bno }">${b.title }</a></p>
			<p> ${b.writer } </p>
			<p> ${b.regdate } </p>
		</div>
	</c:forEach>	
</div>
</body>
</html>