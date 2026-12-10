<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    if (session.getAttribute("usuarioLogado") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>

<header class="main-header">

    <!-- MENU ESQUERDA -->
    <nav class="nav-left">
        <a href="home">Home</a>
        <a href="user">Usuários</a>
        <a href="course">Cursos</a>
        <a href="lesson">Aulas</a>
        <a href="category">Categorias</a>
    </nav>

    <!-- MENU DIREITA -->
    <div class="nav-right">

        <div class="user-menu">

            <button class="user-bubble" onclick="toggleDropdown(event)">
                ${sessionScope.usuarioLogado.name}
                ▼
            </button>

            <div class="dropdown-content" id="userDropdown">
                <a href="logout">Logout</a>
            </div>

        </div>

    </div>

</header>

<script>
    function toggleDropdown(event) {
        event.stopPropagation();
        document.getElementById("userDropdown").classList.toggle("show");
    }

    document.addEventListener("click", function () {
        document.getElementById("userDropdown").classList.remove("show");
    });
</script>