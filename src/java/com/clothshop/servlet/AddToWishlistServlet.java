/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.clothshop.servlet;

import com.clothshop.dao.WishlistDAO;
import com.clothshop.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author sumit
 */


@WebServlet("/add-to-wishlist")
public class AddToWishlistServlet extends HttpServlet {
    private WishlistDAO wishlistDAO = new WishlistDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        int productId = Integer.parseInt(request.getParameter("productId"));
        
        if (wishlistDAO.addToWishlist(user.getUserId(), productId)) {
            String referer = request.getHeader("referer");
            response.sendRedirect(referer != null ? referer : "wishlist.jsp");
        } else {
            response.sendError(500, "Failed to add to wishlist");
        }
    }
}