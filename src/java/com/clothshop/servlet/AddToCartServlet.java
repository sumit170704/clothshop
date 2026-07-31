package com.clothshop.servlet;

import com.clothshop.dao.CartDAO;
import com.clothshop.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/add-to-cart")
public class AddToCartServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) { response.sendRedirect("login.jsp"); return; }

        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String size = request.getParameter("size");
        if (size == null || size.trim().isEmpty()) size = "M";

        // Max 10 per product
        if (quantity > 10) quantity = 10;

        if (cartDAO.addToCart(user.getUserId(), productId, quantity, size)) {
            String referer = request.getHeader("referer");
            response.sendRedirect(referer != null ? referer : "cart.jsp");
        } else {
            response.sendError(500, "Failed to add to cart");
        }
    }
}
