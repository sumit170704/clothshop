package com.clothshop.servlet;

import com.clothshop.dao.OrderDAO;
import com.clothshop.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/cancel-order")
public class CancelOrderServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) { response.sendRedirect("login.jsp"); return; }

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String reason = request.getParameter("cancelReason");
        if (reason == null || reason.trim().isEmpty()) reason = "Cancelled by customer";

        if (orderDAO.cancelOrder(orderId, user.getUserId(), reason)) {
            response.sendRedirect("profile.jsp?tab=orders&msg=Order+cancelled+successfully");
        } else {
            response.sendRedirect("profile.jsp?tab=orders&error=Cannot+cancel+this+order");
        }
    }
}
