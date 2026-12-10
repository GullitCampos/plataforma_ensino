package org.atividade08.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

import org.atividade08.dao.UserDao;
import org.atividade08.model.User;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/user")
public class UserController extends HttpServlet {

	private UserDao userDao;

	// ===== INIT =====
	@Override
	public void init(ServletConfig config) throws ServletException {
		super.init(config);
		System.out.println("UserController inicializado.");
		this.userDao = new UserDao();
	}

	// ===== SERVICE =====
	@Override
	public void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		System.out.println("Service chamado em UserController - Método HTTP: " + req.getMethod());
		super.service(req, resp); // encaminha para doGet, doPost, etc.
	}

	// ===== DESTROY =====
	@Override
	public void destroy() {
		System.out.println("UserController finalizado.");
	}

	// ===== GET =====
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		try {
			List<User> users = userDao.findAll();
			req.setAttribute("users", users);
		} catch (SQLException e) {
			throw new ServletException("Erro ao buscar usuários no Banco de Dados.", e);
		}

		req.getRequestDispatcher("/WEB-INF/jsp/user.jsp").forward(req, resp);
	}

	// ===== POST =====
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		// -------- CREATE --------
		if (req.getParameter("create") != null) {
		    try {
		        User user = new User();
		        user.setUsername(req.getParameter("username"));
		        user.setEmail(req.getParameter("email"));
		        user.setPasswordHash(
		            BCrypt.hashpw(req.getParameter("password"), BCrypt.gensalt())
		        );
		        user.setName(req.getParameter("name"));

		        userDao.create(user);

		        // Após cadastrar → redireciona para login
		        resp.sendRedirect(req.getContextPath() + "/login");
		        return;

		    } catch (SQLIntegrityConstraintViolationException e) {

		        req.setAttribute("erro", "Nome de usuário já existe! Tente novamente.");
		        req.getRequestDispatcher("/WEB-INF/jsp/cadastro.jsp")
		           .forward(req, resp);
		        return;

		    } catch (SQLException e) {
		        throw new ServletException("Erro ao criar usuário", e);
		    }
		}

		// -------- READ --------
		else if (req.getParameter("find") != null) {
			try {
				int id = Integer.parseInt(req.getParameter("id"));
				User user = userDao.findById(id);

				if (user == null) {
					req.setAttribute("message", "Usuário não encontrado.");
				} else {
					req.setAttribute("message", "Usuário encontrado.");
					req.setAttribute("user", user);
				}

			} catch (SQLException e) {
				throw new ServletException("Erro ao consultar usuário.", e);
			} catch (NumberFormatException e) {
				req.setAttribute("message", "ID inválido. Tente novamente.");
			}
		}

		// -------- DELETE --------
		else if (req.getParameter("remove") != null) {
			try {
				int id = Integer.parseInt(req.getParameter("id"));
				boolean wasDeleted = userDao.delete(id);

				if (!wasDeleted) {
					req.setAttribute("message", "Usuário não encontrado.");
				} else {
					req.setAttribute("message", "Usuário removido com sucesso.");
				}

			} catch (SQLException e) {
				throw new ServletException("Erro ao remover usuário", e);
			} catch (NumberFormatException e) {
				req.setAttribute("message", "ID inválido. Tente novamente.");
			}
		}

		// -------- UPDATE --------
		else if (req.getParameter("update") != null) {
			try {
				int id = Integer.parseInt(req.getParameter("id"));
				User user = userDao.findById(id);

				if (user == null) {
					req.setAttribute("message", "Usuário não encontrado.");
				} else if (!BCrypt.checkpw(req.getParameter("current_password"), user.getPasswordHash())) {

					req.setAttribute("message", "Senha incorreta.");
				} else {
					user.setUsername(req.getParameter("username"));
					user.setEmail(req.getParameter("email"));
					user.setPasswordHash(BCrypt.hashpw(req.getParameter("new_password"), BCrypt.gensalt()));
					user.setName(req.getParameter("name"));

					userDao.update(user);
					req.setAttribute("message", "Dados alterados com sucesso.");
				}

			} catch (SQLException e) {
				throw new ServletException("Erro ao alterar dados.", e);
			} catch (NumberFormatException e) {
				req.setAttribute("message", "ID inválido. Tente novamente.");
			}
		}

		// Recarregar lista de usuários
		try {
			List<User> users = userDao.findAll();
			req.setAttribute("users", users);
		} catch (SQLException e) {
			throw new ServletException("Erro ao buscar usuários no Banco de Dados.", e);
		}

		req.getRequestDispatcher("/WEB-INF/jsp/user.jsp").forward(req, resp);
	}
}
