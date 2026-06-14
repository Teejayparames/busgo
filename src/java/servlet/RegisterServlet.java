package servlet;

import dao.UserDAO;
import model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

//@WebServlet("/RegisterServletUrl")
public class RegisterServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        User user = new User();

        user.setName(
                request.getParameter("name"));

        user.setEmail(
                request.getParameter("email"));

        user.setPassword(
                request.getParameter("password"));

        UserDAO dao = new UserDAO();

        boolean status =
                dao.registerUser(user);

        if (status) {

            response.sendRedirect("login.jsp");

        } else {

            response.getWriter().println(
                    "Registration Failed");

        }
    }
}