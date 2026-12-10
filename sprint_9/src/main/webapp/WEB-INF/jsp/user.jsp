<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gerenciamento de Usuários</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
<jsp:include page="header.jsp" />

<div class="container">

    <h1>Gerenciamento de Usuários</h1>

    <c:if test="${message != null}">
        <div class="message">${message}</div>
    </c:if>

    <!-- LISTA -->
    <c:if test="${users != null}">
        <div class="card">
            <h2>Lista de Usuários</h2>

            <table>
                <tr>
                    <th>ID</th>
                    <th>Usuário</th>
                    <th>Email</th>
                    <th>Nome</th>
                    <th>Criado em</th>
                </tr>
                <c:forEach items="${users}" var="user">
                    <tr>
                        <td>${user.id}</td>
                        <td><a href="profile.jsp?id=${user.id}">${user.username}</a></td>
                        <td>${user.email}</td>
                        <td>${user.name}</td>
                        <td>${user.createdTime}</td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </c:if>

    <!-- CONSULTAR -->
    <div class="card">
        <h2>Consultar Usuário</h2>

        <form action="user" method="post">
            <input type="hidden" name="find">

            <label>ID</label>
            <input type="number" name="id" required>

            <button type="submit">Consultar</button>
        </form>
    </div>

    <!-- ALTERAR -->
    <div class="card">
        <h2>Alterar Usuário</h2>

        <form action="user" method="post">
            <input type="hidden" name="update">

            <label>ID do Usuário</label>
            <input type="number" name="id" required>

            <label>Usuário</label>
            <input type="text" name="username" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Senha Atual</label>
            <input type="password" name="current_password" required>

            <label>Nova Senha</label>
            <input type="password" name="new_password" required>

            <label>Nome Completo</label>
            <input type="text" name="name" required>

            <button type="submit">Alterar</button>
        </form>
    </div>

    <!-- REMOVER -->
    <div class="card">
        <h2>Remover Usuário</h2>

        <form action="user" method="post">
            <input type="hidden" name="remove">

            <label>ID do Usuário</label>
            <input type="number" name="id" required>

            <button type="submit">Remover</button>
        </form>
    </div>

    <jsp:include page="footer.jsp" />
</div>
</body>
</html>