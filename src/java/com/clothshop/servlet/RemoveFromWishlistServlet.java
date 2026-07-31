package com.clothshop.servlet;

import com.clothshop.dao.WishlistDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/remove-from-wishlist")
public class RemoveFromWishlistServlet extends HttpServlet {
    private WishlistDAO wishlistDAO = new WishlistDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int wishlistId = Integer.parseInt(request.getParameter("wishlistId"));
        wishlistDAO.removeFromWishlist(wishlistId);
        response.sendRedirect("wishlist.jsp");
    }
}
