package org.atividade08.controller;

import java.io.IOException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/logout")
public class LogoutController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        request.getSession().invalidate(); // destrói a sessão inteira

        response.sendRedirect(request.getContextPath() + "/login");
    }

    @Override
    public void init() {
        System.out.println("LogoutController carregado!");
    }

}

