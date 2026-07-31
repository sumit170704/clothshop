package com.clothshop.servlet;

import com.clothshop.dao.CartDAO;
import com.clothshop.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Creates a Razorpay order and returns order_id + amount as JSON.
 * Uses Razorpay REST API via HttpURLConnection (no extra JAR needed).
 */
@WebServlet("/create-razorpay-order")
public class CreateRazorpayOrderServlet extends HttpServlet {

    // ── Replace with your actual Razorpay Test Keys ──────────────────────────
    private static final String KEY_ID     = "rzp_test_YourKeyIdHere";
    private static final String KEY_SECRET = "YourKeySecretHere";
    // ─────────────────────────────────────────────────────────────────────────

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.setStatus(401);
            out.print("{\"error\":\"Not logged in\"}");
            return;
        }

        CartDAO cartDAO = new CartDAO();
        double total = cartDAO.getCartTotal(user.getUserId());
        double delivery = total >= 999 ? 0 : 49;
        long amountPaise = (long) ((total + delivery) * 100); // Razorpay needs paise

        try {
            // Build JSON body
            String body = "{\"amount\":" + amountPaise
                    + ",\"currency\":\"INR\""
                    + ",\"receipt\":\"rcpt_user" + user.getUserId() + "_" + System.currentTimeMillis() + "\""
                    + ",\"payment_capture\":1}";

            // Call Razorpay Orders API
            java.net.URL url = new java.net.URL("https://api.razorpay.com/v1/orders");
            java.net.HttpURLConnection conn = (java.net.HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");

            // Basic Auth: Key_ID:Key_Secret
            String auth = KEY_ID + ":" + KEY_SECRET;
            String encoded = java.util.Base64.getEncoder().encodeToString(auth.getBytes("UTF-8"));
            conn.setRequestProperty("Authorization", "Basic " + encoded);
            conn.setDoOutput(true);

            try (java.io.OutputStream os = conn.getOutputStream()) {
                os.write(body.getBytes("UTF-8"));
            }

            int status = conn.getResponseCode();
            java.io.InputStream is = (status >= 200 && status < 300)
                    ? conn.getInputStream() : conn.getErrorStream();

            java.util.Scanner sc = new java.util.Scanner(is, "UTF-8");
            String resp = sc.useDelimiter("\\A").next();
            sc.close();

            if (status == 200) {
                // Extract order id from response JSON (simple parse)
                String orderId = extractJson(resp, "id");
                out.print("{\"razorpay_order_id\":\"" + orderId
                        + "\",\"amount\":" + amountPaise
                        + ",\"key_id\":\"" + KEY_ID + "\"}");
            } else {
                response.setStatus(500);
                out.print("{\"error\":\"Razorpay API error\",\"detail\":" + resp + "}");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(500);
            out.print("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }

    /** Simple JSON string value extractor — no extra library needed */
    private String extractJson(String json, String key) {
        String search = "\"" + key + "\":\"";
        int start = json.indexOf(search);
        if (start == -1) return "";
        start += search.length();
        int end = json.indexOf("\"", start);
        return end == -1 ? "" : json.substring(start, end);
    }
}
