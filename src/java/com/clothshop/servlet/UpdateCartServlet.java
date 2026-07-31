/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.clothshop.servlet;

import com.clothshop.dao.CartDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author sumit
 */


@WebServlet("/update-cart")
public class UpdateCartServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int cartId = Integer.parseInt(request.getParameter("cartId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        if (cartDAO.updateCartItemQuantity(cartId, quantity)) {
            response.sendRedirect("cart.jsp");
        } else {
            response.sendError(500, "Failed to update cart");
        }
    }
}