package com.clothshop.servlet.admin;

import com.clothshop.dao.UserDAO;
import com.clothshop.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/change-password")
public class AdminChangePasswordServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
            return;
        }
        String currentPassword = request.getParameter("currentPassword");
        String newPassword     = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        User verified = userDAO.loginUser(user.getUsername(), currentPassword);
        if (verified == null) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp?tab=password&error=Current+password+incorrect");
            return;
        }
        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp?tab=password&error=Passwords+do+not+match");
            return;
        }
        if (newPassword.length() < 6) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp?tab=password&error=Min+6+characters+required");
            return;
        }
        if (userDAO.updatePassword(user.getUserId(), newPassword)) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp?tab=password&msg=Password+changed+successfully");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp?tab=password&error=Failed+to+update+password");
        }
    }
}
