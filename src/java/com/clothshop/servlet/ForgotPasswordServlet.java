package com.clothshop.servlet;

import com.clothshop.dao.UserDAO;
import com.clothshop.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String step = request.getParameter("step");
        HttpSession session = request.getSession();

        if ("verify".equals(step)) {
            // Step 1: Verify email exists
            String email = request.getParameter("email");
            User user = userDAO.getUserByEmail(email);
            if (user == null) {
                request.setAttribute("error", "No account found with this email.");
                request.setAttribute("step", "email");
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }
            session.setAttribute("resetUserId", user.getUserId());
            session.setAttribute("resetEmail", email);
            request.setAttribute("step", "reset");
            request.setAttribute("email", email);
            request.getRequestDispatcher("forgot-password.jsp").forward(request, response);

        } else if ("reset".equals(step)) {
            // Step 2: Set new password
            Integer userId = (Integer) session.getAttribute("resetUserId");
            if (userId == null) {
                response.sendRedirect("forgot-password.jsp");
                return;
            }
            String newPassword     = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            if (!newPassword.equals(confirmPassword)) {
                request.setAttribute("error", "Passwords do not match.");
                request.setAttribute("step", "reset");
                request.setAttribute("email", session.getAttribute("resetEmail"));
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }
            if (newPassword.length() < 6) {
                request.setAttribute("error", "Password must be at least 6 characters.");
                request.setAttribute("step", "reset");
                request.setAttribute("email", session.getAttribute("resetEmail"));
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }
            if (userDAO.updatePassword(userId, newPassword)) {
                session.removeAttribute("resetUserId");
                session.removeAttribute("resetEmail");
                response.sendRedirect("login.jsp?registered=true&msg=Password+reset+successful");
            } else {
                request.setAttribute("error", "Failed to reset password. Try again.");
                request.setAttribute("step", "reset");
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("step", "email");
        request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
    }
}
