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

@WebServlet("/change-password")
public class ChangePasswordServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) { response.sendRedirect("login.jsp"); return; }

        String currentPassword = request.getParameter("currentPassword");
        String newPassword     = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Verify current password
        User verified = userDAO.loginUser(user.getUsername(), currentPassword);
        if (verified == null) {
            response.sendRedirect("profile.jsp?tab=password&error=Current+password+is+incorrect");
            return;
        }
        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect("profile.jsp?tab=password&error=New+passwords+do+not+match");
            return;
        }
        if (newPassword.length() < 6) {
            response.sendRedirect("profile.jsp?tab=password&error=Password+must+be+at+least+6+characters");
            return;
        }
        if (userDAO.updatePassword(user.getUserId(), newPassword)) {
            response.sendRedirect("profile.jsp?tab=password&msg=Password+changed+successfully");
        } else {
            response.sendRedirect("profile.jsp?tab=password&error=Failed+to+change+password");
        }
    }
}
