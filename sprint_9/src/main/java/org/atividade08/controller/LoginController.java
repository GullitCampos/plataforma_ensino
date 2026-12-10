package org.atividade08.controller;

import java.io.IOException;
import java.sql.SQLException;

import org.atividade08.dao.UserDao;
import org.atividade08.model.User;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/WEB-INF/jsp/login.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        try {
            UserDao userDao = new UserDao();
            User user = userDao.findByUsername(username);

            if (user == null) {
                // Usuário não existe → ir para cadastro
                req.setAttribute("erro", "Usuário não encontrado. Faça o cadastro.");
                req.getRequestDispatcher("/WEB-INF/jsp/cadastro.jsp")
                   .forward(req, resp);
                return;
            }

            if (!BCrypt.checkpw(password, user.getPasswordHash())) {
                // Senha incorreta → volta para login
                req.setAttribute("erro", "Senha incorreta.");
                req.getRequestDispatcher("/WEB-INF/jsp/login.jsp")
                   .forward(req, resp);
                return;
            }

            // Login OK
            HttpSession session = req.getSession();
            session.setAttribute("usuarioLogado", user);

            resp.sendRedirect(req.getContextPath() + "/home");

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
