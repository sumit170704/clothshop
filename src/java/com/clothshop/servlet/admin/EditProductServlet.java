package com.clothshop.servlet.admin;

import com.clothshop.dao.ProductDAO;
import com.clothshop.model.Product;
import com.clothshop.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/edit-product")
public class EditProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
            return;
        }
        int productId = Integer.parseInt(request.getParameter("id"));
        Product product = productDAO.getProductById(productId);
        request.setAttribute("product", product);
        request.getRequestDispatcher("/admin/edit-product.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
            return;
        }

        Product product = new Product();
        product.setProductId(Integer.parseInt(request.getParameter("productId")));
        product.setName(request.getParameter("name"));
        product.setCategory(request.getParameter("category"));
        product.setPrice(Double.parseDouble(request.getParameter("price")));
        product.setDescription(request.getParameter("description"));
        product.setImageUrl(request.getParameter("imageUrl"));
        product.setStock(Integer.parseInt(request.getParameter("stock")));
        product.setSizes(request.getParameter("sizes"));

        if (productDAO.updateProduct(product)) {
            response.sendRedirect(request.getContextPath() + "/admin/manage-products.jsp?success=Product+updated+successfully");
        } else {
            request.setAttribute("error", "Failed to update product.");
            request.setAttribute("product", product);
            request.getRequestDispatcher("/admin/edit-product.jsp").forward(request, response);
        }
    }
}
