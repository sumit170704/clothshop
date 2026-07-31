-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 02, 2026 at 10:48 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `clothshop_db2`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `size` varchar(10) DEFAULT 'M'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`cart_id`, `user_id`, `product_id`, `quantity`, `size`) VALUES
(7, 1, 31, 1, 'M');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `shipping_address` text NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `status` enum('pending','processing','shipped','out_for_delivery','delivered','cancelled') DEFAULT 'pending',
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `delivery_date` date DEFAULT NULL,
  `cancel_reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `total_amount`, `shipping_address`, `payment_method`, `status`, `order_date`, `delivery_date`, `cancel_reason`) VALUES
(1, 2, 1799.00, 'Sumitkumar, 7859967756\r\nAt&post- RANELA\r\nRanela, Gujarat - 384212', 'Razorpay - Online', 'pending', '2026-03-31 07:28:56', '2026-04-07', NULL),
(2, 2, 1799.00, 'Sumitkumar, 7859967756\r\nRanela, Ranela\r\nMehsana, Gujarat - 384212', 'UPI', 'shipped', '2026-04-02 06:19:08', '2026-04-09', NULL),
(3, 2, 2598.00, 'Sumitkumar, 7859967756\r\nRanela, Ranela\r\nMehsana, Gujarat - 384212', 'Credit Card', 'delivered', '2026-04-02 06:19:36', '2026-04-09', NULL),
(4, 2, 0.00, 'Sumitkumar, 7859967756\r\nRanela, Ranela\r\nMehsana, Gujarat - 384212', 'Credit Card', 'cancelled', '2026-04-02 06:19:46', '2026-04-09', 'Changed my mind'),
(5, 2, 1299.00, 'Sumitkumar, 7859967756\r\nAt&post- RANELA, Ranela\r\nRanela, Gujarat - 384212', 'Debit Card', 'pending', '2026-04-02 06:22:10', '2026-04-09', NULL),
(6, 2, 3798.00, 'Sumitkumar, 7859967756\r\nAt&post- RANELA\r\nRanela, Gujarat - 384212', 'Debit Card', 'pending', '2026-04-02 08:46:42', '2026-04-09', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `size` varchar(10) DEFAULT 'M'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `price`, `size`) VALUES
(1, 1, 32, 1, 1799.00, 'M'),
(2, 2, 32, 1, 1799.00, 'M'),
(3, 3, 31, 2, 1299.00, 'M'),
(4, 5, 31, 1, 1299.00, 'M'),
(5, 6, 22, 1, 1799.00, 'M'),
(6, 6, 30, 1, 1999.00, 'M');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` enum('men','women','kids') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `sizes` varchar(100) DEFAULT 'S,M,L,XL,XXL',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `name`, `category`, `price`, `description`, `image_url`, `stock`, `sizes`, `created_at`) VALUES
(1, 'Classic White Shirt', 'men', 1999.00, 'A timeless white shirt perfect for any occasion. Made from 100% premium cotton for maximum comfort and breathability.', 'images/Classic White Shirt.jpg', 50, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(2, 'Slim Fit Blue Jeans', 'men', 3499.00, 'Modern slim fit jeans crafted from stretch denim. Comfortable all-day wear with a sharp, clean look.', 'images/Slim Fit Blue Jeans.jpg', 40, '28,30,32,34,36', '2026-03-31 07:06:44'),
(3, 'Casual Linen Shirt', 'men', 2299.00, 'Lightweight linen shirt ideal for summer. Relaxed fit with a breezy feel for casual outings.', 'images/Casual Linen Shirt.jpg', 35, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(4, 'Classic Denim Jacket', 'men', 5499.00, 'Rugged denim jacket with a modern cut. Perfect for layering in any season. A wardrobe essential.', 'images/Classic Denim Jacket.jpg', 25, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(5, 'Formal Black Blazer', 'men', 7999.00, 'Sharp and sophisticated black blazer for formal and semi-formal occasions. Tailored fit for a polished look.', 'images/Formal Black Blazer.jpg', 20, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(6, 'Striped Polo T-Shirt', 'men', 1499.00, 'Classic striped polo shirt made from soft pique cotton. Great for casual and smart-casual looks.', 'images/Striped Polo T-Shirt.jpg', 60, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(7, 'Chino Pants', 'men', 2999.00, 'Versatile chino pants in a slim fit. Perfect for office or casual wear. Available in multiple colors.', 'images/Chino Pants.jpg', 45, '28,30,32,34,36', '2026-03-31 07:06:44'),
(8, 'Hooded Sweatshirt', 'men', 3799.00, 'Cozy fleece hoodie for cool days. Kangaroo pocket and adjustable drawstring hood. Relaxed fit.', 'images/Hooded Sweatshirt.jpg', 55, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(9, 'Leather Biker Jacket', 'men', 12999.00, 'Premium faux leather biker jacket with zip details. Bold, edgy style that never goes out of fashion.', 'images/Leather Biker Jacket.jpg', 15, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(10, 'Formal White Kurta', 'men', 2699.00, 'Elegant white cotton kurta with subtle embroidery. Perfect for festivals and traditional occasions.', 'images/Formal White Kurta.jpg', 30, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(11, 'Sports Track Pants', 'men', 1999.00, 'Comfortable track pants with elastic waistband. Ideal for workouts, jogging, or lounging at home.', 'images/Sports Track Pants.jpg', 70, '28,30,32,34,36', '2026-03-31 07:06:44'),
(12, 'Printed Graphic Tee', 'men', 1299.00, 'Bold graphic print t-shirt made from 100% cotton. Express your style with this eye-catching design.', 'images/Printed Graphic Tee.jpg', 80, 'S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(13, 'Floral Summer Dress', 'women', 3999.00, 'Beautiful floral print midi dress perfect for summer days. Light, flowy fabric with a flattering A-line silhouette.', 'images/Floral Summer Dress.jpg', 30, 'XS,S,M,L,XL', '2026-03-31 07:06:44'),
(14, 'High-Waist Skinny Jeans', 'women', 3699.00, 'Trendy high-waist skinny jeans with a figure-flattering silhouette. Stretch denim for all-day comfort.', 'images/High-Waist Skinny Jeans.jpg', 45, '28,30,32,34,36', '2026-03-31 07:06:44'),
(15, 'Silk Saree', 'women', 9999.00, 'Exquisite silk saree with intricate zari embroidery. Perfect for weddings and special occasions. Comes with blouse piece.', 'images/Silk Saree.jpg', 15, 'Free Size', '2026-03-31 07:06:44'),
(16, 'Elegant Kurti', 'women', 2299.00, 'Stylish printed kurti with 3/4 sleeves. Comfortable cotton fabric perfect for daily wear and casual outings.', 'images/Elegant Kurti.jpg', 50, 'XS,S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(17, 'Wrap Maxi Dress', 'women', 4699.00, 'Gorgeous wrap-style maxi dress with a deep V-neckline. Perfect for beach outings, parties, and date nights.', 'images/Wrap Maxi Dress.jpg', 25, 'XS,S,M,L,XL', '2026-03-31 07:06:44'),
(18, 'Formal Blazer for Women', 'women', 5999.00, 'Structured formal blazer with a slim fit. Elevate any outfit — pair with trousers or jeans for a chic look.', 'images/Formal Blazer for Women.jpg', 20, 'XS,S,M,L,XL', '2026-03-31 07:06:44'),
(19, 'Ribbed Crop Top', 'women', 1299.00, 'Trendy ribbed crop top in a relaxed fit. Pairs perfectly with high-waist jeans, skirts, or shorts.', 'images/Ribbed Crop Top.jpg', 65, 'XS,S,M,L,XL', '2026-03-31 07:06:44'),
(20, 'Palazzo Pants', 'women', 1999.00, 'Flowy palazzo pants with a wide-leg silhouette. Comfortable and stylish for both casual and semi-formal wear.', 'images/Palazzo Pants.jpg', 40, '28,30,32,34,36', '2026-03-31 07:06:44'),
(21, 'Embroidered Anarkali', 'women', 8499.00, 'Stunning embroidered Anarkali suit with dupatta. Rich fabric and intricate work make it perfect for festive occasions.', 'images/Embroidered Anarkali.jpg', 18, 'XS,S,M,L,XL,XXL', '2026-03-31 07:06:44'),
(22, 'Denim Shorts', 'women', 1799.00, 'Classic denim shorts with frayed hem. A summer wardrobe staple that pairs with everything.', 'images/Denim Shorts.jpg', 54, '28,30,32,34,36', '2026-03-31 07:06:44'),
(23, 'Chunky Knit Sweater', 'women', 3299.00, 'Soft chunky knit sweater in a relaxed oversized fit. Perfect for cozy winter days. Available in multiple colors.', 'images/Chunky Knit Sweater.jpg', 35, 'XS,S,M,L,XL', '2026-03-31 07:06:44'),
(24, 'Party Bodycon Dress', 'women', 4999.00, 'Sleek bodycon dress with ruched detailing. Hugs your curves perfectly for a night out or special event.', 'images/Party Bodycon Dress.jpg', 22, 'XS,S,M,L,XL', '2026-03-31 07:06:44'),
(25, 'Kids Denim Jeans', 'kids', 1699.00, 'Durable and comfortable denim jeans for active kids. Reinforced knees and easy-wash fabric for busy parents.', 'images/Kids Denim Jeans.jpg', 60, '2Y,4Y,6Y,8Y,10Y,12Y', '2026-03-31 07:06:44'),
(26, 'Kids Graphic T-Shirt', 'kids', 999.00, 'Fun and colorful graphic t-shirt for kids. Made from soft, breathable 100% cotton. Kids will love it!', 'images/Kids Graphic T-Shirt.jpg', 80, '2Y,4Y,6Y,8Y,10Y,12Y', '2026-03-31 07:06:44'),
(27, 'Kids Floral Frock', 'kids', 1499.00, 'Adorable floral frock with puff sleeves. Soft cotton fabric that is gentle on kids skin. Perfect for parties.', 'images/Kids Floral Frock.jpg', 45, '2Y,4Y,6Y,8Y,10Y,12Y', '2026-03-31 07:06:44'),
(28, 'Kids Hooded Jacket', 'kids', 2699.00, 'Warm and cozy hooded jacket for kids. Water-resistant outer shell with soft fleece lining. Great for winters.', 'images/Kids Hooded Jacket.jpg', 35, '2Y,4Y,6Y,8Y,10Y,12Y', '2026-03-31 07:06:44'),
(29, 'Kids Tracksuit Set', 'kids', 2299.00, 'Comfortable 2-piece tracksuit set for active kids. Elastic waistband and cuffs for easy movement.', 'images/Kids Tracksuit Set.jpg', 50, '2Y,4Y,6Y,8Y,10Y,12Y', '2026-03-31 07:06:44'),
(30, 'Kids Ethnic Kurta Set', 'kids', 1999.00, 'Cute ethnic kurta with pajama set for kids. Perfect for festivals, family functions, and special occasions.', 'images/Kids Ethnic Kurta Set.jpg', 39, '2Y,4Y,6Y,8Y,10Y,12Y', '2026-03-31 07:06:44'),
(31, 'Kids Shorts and Tee Combo', 'kids', 1299.00, 'Matching shorts and t-shirt combo for kids. Lightweight and breathable — ideal for summer play.', 'images/Kids Shorts and Tee Combo.jpg', 67, '2Y,4Y,6Y,8Y,10Y,12Y', '2026-03-31 07:06:44'),
(32, 'Kids Winter Sweater', 'kids', 1799.00, 'Warm woolen sweater with fun animal print for kids. Soft on skin and easy to layer over shirts.', 'images/Kids Winter Sweater.jpg', 43, '2Y,4Y,6Y,8Y,10Y,12Y', '2026-03-31 07:06:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`, `full_name`, `phone`, `address`, `role`, `created_at`) VALUES
(1, 'admin', 'admin@clothshop.com', 'admin123', 'Administrator', NULL, NULL, 'admin', '2026-03-31 07:06:44'),
(2, 'sumitdarji', 'sumitdarji3451@gmail.com', 'sss@123', 'Sumitkumar', '7859967756', 'At&post- RANELA', 'user', '2026-03-31 07:28:11');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `wishlist_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`wishlist_id`, `user_id`, `product_id`) VALUES
(1, 2, 32);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`wishlist_id`),
  ADD UNIQUE KEY `unique_wishlist` (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `wishlist_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
