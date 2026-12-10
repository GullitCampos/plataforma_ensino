package org.atividade08.controller;

import java.io.IOException;
import java.sql.SQLException;

import org.atividade08.dao.CategoryDao;
import org.atividade08.dao.CourseDao;
import org.atividade08.dao.LessonDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeController extends HttpServlet {

    private final CategoryDao categoryDao = new CategoryDao();
    private final CourseDao courseDao = new CourseDao();
    private final LessonDao lessonDao = new LessonDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String categoryId = req.getParameter("category");
            String courseId = req.getParameter("course");

            // 🔹 Se clicou em um curso → mostra lessons
            if (courseId != null) {

                int id = Integer.parseInt(courseId);
                req.setAttribute("lessons", lessonDao.findByCourseId(id));
                req.setAttribute("view", "lessons");

            }
            // 🔹 Se clicou em uma categoria → mostra cursos
            else if (categoryId != null) {

                req.setAttribute("courses", courseDao.findByCategory(categoryId));
                req.setAttribute("view", "courses");

            }
            // 🔹 Senão → mostra categorias
            else {

                req.setAttribute("categories", categoryDao.findAll());
                req.setAttribute("view", "categories");
            }

            req.getRequestDispatcher("/WEB-INF/jsp/home.jsp")
               .forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException("Erro ao carregar Home", e);
        }
    }
}
