<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:import url="/template/header.jsp" />
<c:import url="/template/menuBar.jsp" />

<body>
    <jsp:include page="${pageContent}" />
</body>

<c:import url="/template/footer.jsp" />