-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 27, 2025 at 01:55 PM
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
-- Database: `thyme_to_eat`
--

-- --------------------------------------------------------

--
-- Table structure for table `recipes`
--

CREATE TABLE `recipes` (
  `recipe_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `ingredients` text DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `serves` varchar(50) DEFAULT 'Unprovided',
  `calories` varchar(50) DEFAULT 'Unprovided',
  `allergens` text DEFAULT 'Unprovided',
  `adjust` text DEFAULT 'Unprovided',
  `image` varchar(255) DEFAULT NULL,
  `tag` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipes`
--

INSERT INTO `recipes` (`recipe_id`, `user_id`, `title`, `description`, `ingredients`, `instructions`, `serves`, `calories`, `allergens`, `adjust`, `image`, `tag`) VALUES
(1, 1, 'Spaghetti Carbonara', 'Classic creamy Italian pasta with pancetta & parmesan.', '200g spaghetti\r\n100g pancetta\r\n2 eggs\r\n50g parmesan cheese\r\nSalt & pepper', 'Boil spaghetti in salted water. In a pan, fry pancetta until crispy. In a separate bowl, whisk together eggs and cheese. Combine the pasta with the pancetta, then pour in the egg mixture off the heat to avoid scrambling. Toss quickly and season with salt and pepper to taste. Serve immediately.', '2', '550', 'Contains gluten, dairy, eggs', 'For 4 servings, double the ingredient amounts.', 'images/recipe1.jpg', 'comfort-food'),
(2, 1, 'Avocado Toast', 'Healthy and trendy breakfast with a zesty twist.', '2 slices of whole grain bread\r\n1 ripe avocado\r\nSalt & pepper to taste\r\nOptional: lemon juice, chili flakes, poached egg', 'Toast the bread slices. Mash the avocado with salt, pepper, and optional lemon juice. Spread on toast and top with chili flakes or a poached egg if desired.', '2', '250', 'Contains gluten (unless using gluten-free bread)', 'Double all ingredients for 4 servings.', 'images/recipe3.jpg', 'Healthy'),
(3, 1, 'Chocolate Lava Cake', 'Warm, gooey, and decadent chocolate cake with a molten center.', '100g dark chocolate\r\n100g butter\r\n2 eggs\r\n2 egg yolks\r\n50g sugar\r\n30g flour\r\nPinch of salt', 'Preheat the oven to 220°C (425°F). Melt the chocolate and butter together. In a separate bowl, beat the eggs, yolks, and sugar until light and thick. Gently fold in the melted chocolate mixture, then sift in the flour and salt. Pour into greased ramekins and bake for 10–12 minutes until the edges are set but the center is still gooey. Serve warm, optionally with ice cream or berries.', '4', '320', 'Contains gluten, dairy, eggs', 'Double all ingredients to make 8 cakes.', 'images/dessert.jpg', 'Dessert'),
(5, 5, 'Cauliflower Crust Pizza', 'A delicious low-carb twist on classic pizza.', '1 head cauliflower\r\n1 egg\r\n1/2 cup shredded mozzarella\r\n1/4 cup parmesan\r\n1 tsp Italian seasoning\r\ntomato sauce\r\ntoppings of choice', 'Grate cauliflower, microwave and drain excess moisture. Mix with egg, cheese, and seasoning. Shape crust and bake. Add sauce and toppings, bake again until golden.', '2', '320', 'Contains dairy, egg', 'Double all ingredients for a family-size pizza.', 'images/recipe4.jpg', 'low-carb'),
(6, 5, 'Donuts', 'Fluffy baked donuts without the gluten!', '1 cup gluten-free flour\r\n1/2 cup sugar\r\n1 egg\r\n1/3 cup milk\r\n2 tbsp melted butter\r\n1 tsp baking powder\r\nvanilla extract', 'Mix all ingredients until smooth. Pour into donut molds. Bake at 180°C for 15-18 mins. Cool and glaze if desired.', '6', '190', 'Contains egg, dairy', 'Unprovided', 'images/recipe5.jpg', 'gluten-free'),
(7, 6, 'Creamy Pumpkin Soup', 'A warm and velvety pumpkin soup that soothes the soul.', '2 cups pumpkin puree\r\n1 onion (chopped)\r\n2 garlic cloves (minced)\r\n2 cups vegetable broth\r\n1/2 cup coconut milk\r\n1/2 tsp nutmeg\r\nsalt & pepper\r\nolive oil', 'Sauté onion and garlic in olive oil. Add pumpkin puree, broth, and spices. Simmer for 10 mins. Stir in coconut milk and blend until smooth. Serve hot.', '3', 'Unprovided', 'Unprovided', 'Unprovided', 'images/recipe6.jpg', 'comfort-food'),
(8, 9, 'Strawberry Jam Overnight Oats', 'Creamy oats with Greek yogurt and sweet strawberry jam – perfect for prepping ahead!', '1/2 cup rolled oats\r\n1/2 cup milk\r\n1/4 cup Greek yogurt\r\n1 tbsp chia seeds\r\n1 tbsp strawberry jam\r\nsliced strawberries\r\nhoney', 'In a jar, mix oats, milk, Greek yogurt, and chia seeds. Top with strawberry jam. Refrigerate overnight. Stir and top with fresh strawberries before serving.', '1', 'Unprovided', 'Contains dairy', 'Unprovided', 'images/recipe7.jpg', 'meal-prep');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `username` varchar(100) NOT NULL,
  `PASSWORD` varchar(255) NOT NULL,
  `user_type` enum('normal','admin') NOT NULL DEFAULT 'normal',
  `join_date` date DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `email`, `username`, `PASSWORD`, `user_type`, `join_date`) VALUES
(1, 'sarah@email.com', 'Sarah', '7c222fb2927d828af22f592134e8932480637c0d', 'admin', '2025-04-02'),
(2, 'alice@email.com', 'Alice', 'af5633695d9af270a347ec8b9c63ef127689377d', 'normal', '2025-04-01'),
(3, 'bobby@email.com', 'bobbyb', 'df9be27c1a3286e721cf35d833df283a4436ffb1', 'normal', '2025-04-10'),
(4, 'charlie@email.com', 'Charlie', 'e04b961da9dc6b9dcf1d3f2e416d80db0deb6254', 'normal', '2025-04-05'),
(5, 'dana@email.com', 'DanaCooks', '7ebfb8ad50741b8e6d314bb9b391a4e045123beb', 'normal', '2025-04-09'),
(6, 'eric@email.com', 'chef_Eric', '64021b09bc0c27cb40cb434e354f2568985a41e2', 'normal', '2025-04-02'),
(7, 'fatima@email.com', 'Fatima_chef', 'ebf2421f66b0315f7e7e97b745ef48142e9bedf9', 'normal', '2025-04-12'),
(8, 'george@email.com', 'Georgegrill', '9021623c632f1aef565a880b43dfc8c785b81c4c', 'normal', '2025-04-06'),
(9, 'hannah@email.com', 'Hannahgreen', '66192a6cd96e17330bb76a3662515960243967fc', 'normal', '2025-04-03'),
(10, 'ian@email.com', 'plantbasedIan', 'ae485af0d2dfa34d47d926db28df62e77827ca71', 'normal', '2025-04-14');

-- --------------------------------------------------------

--
-- Table structure for table `user_favorites`
--

CREATE TABLE `user_favorites` (
  `user_id` int(11) NOT NULL,
  `recipe_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_favorites`
--

INSERT INTO `user_favorites` (`user_id`, `recipe_id`) VALUES
(1, 7),
(5, 7),
(5, 8),
(6, 8),
(7, 5),
(10, 6);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `recipes`
--
ALTER TABLE `recipes`
  ADD PRIMARY KEY (`recipe_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_favorites`
--
ALTER TABLE `user_favorites`
  ADD PRIMARY KEY (`user_id`,`recipe_id`),
  ADD KEY `recipe_id` (`recipe_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `recipes`
--
ALTER TABLE `recipes`
  MODIFY `recipe_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `recipes`
--
ALTER TABLE `recipes`
  ADD CONSTRAINT `recipes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_favorites`
--
ALTER TABLE `user_favorites`
  ADD CONSTRAINT `user_favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_favorites_ibfk_2` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`recipe_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
