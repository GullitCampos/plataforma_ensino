<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Home - Plataforma de Cursos</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <jsp:include page="header.jsp" />

<div class="container">

    <h1>Plataforma de Cursos</h1>

    <c:choose>

        <c:when test="${view == 'categories'}">

            <h2>Categorias Disponíveis</h2>

            <div class="category-grid">
                <c:forEach var="cat" items="${categories}">
                    <div class="card">
                        <h3>${cat.name}</h3>
                        <p>${cat.description}</p>

                        <a href="home?category=${cat.id}">
                            Ver Cursos
                        </a>
                    </div>
                </c:forEach>
            </div>

        </c:when>

        <c:when test="${view == 'courses'}">

            <h2>Cursos da Categoria</h2>

            <a class="back-link" href="home">⬅ Voltar para Categorias</a>

            <c:if test="${not empty courses}">
                <div class="course-grid">
                    <c:forEach var="course" items="${courses}">
                        <div class="card">
                            <h3>${course.title}</h3>
                            <p>${course.description}</p>

                            <a href="home?course=${course.id}">
                                Ver Aulas
                            </a>
                        </div>
                    </c:forEach>
                </div>
            </c:if>

            <c:if test="${empty courses}">
                <p>Nenhum curso encontrado nesta categoria.</p>
            </c:if>

        </c:when>


        <c:when test="${view == 'lessons'}">

            <h2>Aulas do Curso</h2>

            <a class="back-link" href="javascript:history.back()">⬅ Voltar</a>

            <c:if test="${not empty lessons}">
                <ul class="lesson-list">
                    <c:forEach var="lesson" items="${lessons}">
                        <a href="lesson.jsp?id=${lesson.id}">
                            <li>
                                <strong>Aula ${lesson.position}:</strong> ${lesson.title}
                            </li>
                        </a>
                    </c:forEach>
                </ul>
            </c:if>

            <c:if test="${empty lessons}">
                <p>Nenhuma aula encontrada para este curso.</p>
            </c:if>

        </c:when>

    </c:choose>

</div>

<jsp:include page="footer.jsp" />

</body>
</html>