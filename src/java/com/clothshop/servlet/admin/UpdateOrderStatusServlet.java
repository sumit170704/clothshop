package com.clothshop.servlet.admin;

import com.clothshop.dao.OrderDAO;
import com.clothshop.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/update-order-status")
public class UpdateOrderStatusServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
            return;
        }
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");

        if (orderDAO.updateOrderStatus(orderId, status)) {
            response.sendRedirect(request.getContextPath() + "/admin/manage-orders.jsp?success=Order+status+updated");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/manage-orders.jsp?error=Failed+to+update+order+status");
        }
    }
}
