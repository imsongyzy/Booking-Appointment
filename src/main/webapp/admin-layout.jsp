<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ include file="/admin-template/admin-header.jsp" %>

<div class="admin-container">
  <!-- Sidebar -->
  <%@ include file="/admin-template/admin-sideBar.jsp" %>
  
  <!-- Main Content -->
  <div class="admin-main-content">
    <jsp:include page="${pageContent}" />
  </div>
</div>

<%@ include file="/admin-template/admin-footer.jsp" %>