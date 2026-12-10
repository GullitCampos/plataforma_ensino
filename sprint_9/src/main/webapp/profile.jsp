<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Perfil</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
<jsp:include page="WEB-INF/jsp/header.jsp" />

<div class="container">
    <jsp:useBean id="userBean" scope="page" class="org.atividade08.bean.UserBean" />
    <jsp:useBean id="fileUpload" scope="page" class="org.atividade08.bean.FileUploadBean" />
    <jsp:setProperty name="fileUpload" property="directory" value="profile" />
    <jsp:setProperty name="fileUpload" property="size" value="5" />
    <jsp:setProperty name="fileUpload" property="allowedExtensions" value="jpg, jpeg, png" />

    <%
        if (request.getParameter("id") != null) {
            int id = Integer.parseInt(request.getParameter("id"));
            if (userBean.initialize(id)) {
    %>
    <h1><%= userBean.getName() %></h1>
    <%
                if (fileUpload.doFilePost(request, application)) {
                    userBean.updatePic(fileUpload.getFilenames().get(0));
    %>
    <h2>Foto alterada com sucesso!: <a href="<%= "profile/" + fileUpload.getFilenames().get(0) %>"><%= fileUpload.getFilenames().get(0) %></a>
    <%
                    if (fileUpload.getFilenames().size() > 1) {
    %>
    <br>Foto adicional: <a href="<%= "profile/" + fileUpload.getFilenames().get(1) %>"><%= fileUpload.getFilenames().get(1) %></a>
    <%
                    }
    %>
    </h2>
    <%
                } else if (fileUpload.getErrorMessage() != null) {
    %>
    <h2><%= fileUpload.getErrorMessage() %></h2>
    <%
                }
                String pic = "default.png";
                if (userBean.getProfilePic() != null) {
                    pic = userBean.getProfilePic();
                }
    %>
    <img src="profile/<%= pic %>" height="250px">
    <h3>Contato: <%= userBean.getEmail() %></h3>
    <h3>Membro desde <%= userBean.getCreatedTime() %></h3>
    <hr>
    <h2>Alterar Foto de Perfil</h2>
    <form method="post" action="profile.jsp?id=<%= id %>" enctype="multipart/form-data">
        Arquivo: <input type="file" name="profile_pic">
        Foto adicional (Opcional): <input type="file" name="profile_pic2">
        <button type="submit">Enviar</button> <br>
        <small>Extensões permitidas: jpg, png</small> <br>
        <small>Tamanho máximo: 5 MB</small>
    </form>
    <%
            }
            else {
    %>
    <h1><%= userBean.getErrorMessage() %></h1>
    <%
            }
        }
    %>

    <jsp:include page="WEB-INF/jsp/footer.jsp" />

</div>
</body>
</html>
