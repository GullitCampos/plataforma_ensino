<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cadastro de Usuário</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
<jsp:include page="header.jsp" />

<div class="container">

    <h1>Cadastro de Usuário</h1>

    <c:if test="${message != null}">
        <div class="message">${message}</div>
    </c:if>

    <div class="card">
        <div class="requirements">
            <strong>Requisitos:</strong>
            <ul>
                <li>O nome de usuário deve ser único.</li>
                <li>O email deve ser válido.</li>
                <li>A senha deve ser informada no momento do cadastro.</li>
            </ul>
        </div>

        <form action="user" method="post">
            <input type="hidden" name="create">

            <label>Nome de Usuário</label>
            <input type="text" name="username" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Senha</label>
            <input type="password" name="password" required>

            <label>Nome Completo</label>
            <input type="text" name="name" required>

            <button type="submit">Cadastrar Usuário</button>
        </form>
    </div>

    <jsp:include page="footer.jsp" />
</div>
</body>
</html>