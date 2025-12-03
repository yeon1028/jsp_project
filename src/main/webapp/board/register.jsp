<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>글쓰기</title>
<link rel="stylesheet" href="/resources/Board_style.css">
</head>
<body>
<%@ include file="/Home.jsp" %>
<div class="container">
	<h1>게시판 글쓰기 페이지</h1>
	<form action="/brd/insert" method="post">
		제목: <input type="text" name="title" placeholder="title..."> <br>
		작성자: <input type="text" name="writer" placeholder="writer..."> <br>
		내용: <br>
		<textarea rows="10" cols="30" name="contents" placeholder="contents..."></textarea> <br>
		첨부파일: <input type="file" name="imagefile"> <br>
		<button type="submit">등록</button>
	</form>
</div>

</body>
</html>