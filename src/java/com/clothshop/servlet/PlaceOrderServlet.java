/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.clothshop.servlet;

import com.clothshop.dao.CartDAO;
import com.clothshop.dao.OrderDAO;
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


@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();
    private OrderDAO orderDAO = new OrderDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String shippingAddress = request.getParameter("shippingAddress");
        String paymentMethod = request.getParameter("paymentMethod");
        
        double totalAmount = cartDAO.getCartTotal(user.getUserId());
        
        int orderId = orderDAO.placeOrder(user.getUserId(), totalAmount, shippingAddress, paymentMethod);
        
        if (orderId > 0) {
            response.sendRedirect("order-summary.jsp?orderId=" + orderId);
        } else {
            request.setAttribute("error", "Failed to place order");
            request.getRequestDispatcher("cart.jsp").forward(request, response);
        }
    }
}