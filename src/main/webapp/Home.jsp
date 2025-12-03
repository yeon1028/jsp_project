<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
<link rel="stylesheet" href="/resources/Home_style.css">
</head>
<body>
	<div class="head">	
		<a href="/Home.jsp">홈</a>
		<a href="/brd/list">게시글 목록</a>
		<a href="/brd/register">글쓰기</a>
		
		<c:if test="${ses.id eq null }">
			<a href="/user/login">로그인</a>
			<a href="/user/register">회원가입</a>
		</c:if>		
	</div>
		
	
	<c:if test="${ses.id ne null }">
		<!-- <h4> <a href="/brd/register">글쓰기</a> </h4> -->
		<h4> <a href="">로그아웃</a> </h4>
		<h4> <a href="">마이 페이지</a> </h4>
	</c:if>
	
</body>
</html>