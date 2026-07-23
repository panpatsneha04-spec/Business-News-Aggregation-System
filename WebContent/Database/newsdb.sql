-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 18, 2026 at 07:37 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.1.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `newsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_details`
--

CREATE TABLE `admin_details` (
  `id` int(11) NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `password` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin_details`
--

INSERT INTO `admin_details` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `contct_no` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `subject` varchar(150) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer_details`
--

CREATE TABLE `customer_details` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `file_name` varchar(50) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Not Active',
  `user_type` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `customer_details`
--

INSERT INTO `customer_details` (`id`, `name`, `address`, `mobile`, `email`, `password`, `file_name`, `status`, `user_type`) VALUES
(1, 'Piya', 'Pune', '9876543211', 'piya@gmail.com', '4545', NULL, 'Not Active', NULL),
(2, 'Raj Patil', 'Nashik', '9812453200', 'raj@gmail.com', '1122', 'user1.png', 'Active', NULL),
(3, 'Om', 'Nashik', '7666282459', 'om@gmail.com', '1234', NULL, 'Not Active', NULL),
(4, 'Jhon', 'Pune', '9876543211', 'jhon@gmail.com', '1234', NULL, 'Not Active', 'student');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `news_id` int(11) DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `news_id`, `user_name`, `message`, `created_at`) VALUES
(1, 1, 'Pratik Pawse', 'It\'s and great platform for daily auto inside news.', '2025-12-10 02:06:23'),
(2, 1, 'Jhon Joe', 'Nice platform for news reader', '2025-12-10 03:51:04'),
(3, 3, 'Raj', 'Nice platform', '2025-12-13 09:56:13'),
(5, 12, 'Raj Patil', 'Nice platform....', '2026-03-17 15:44:13');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `short_desc` text DEFAULT NULL,
  `keywords` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `gallery_images` varchar(255) DEFAULT NULL,
  `category` varchar(50) DEFAULT 'General',
  `link_text` varchar(255) DEFAULT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `views` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `sentiment_score` int(11) DEFAULT 2,
  `sentiment_label` varchar(20) DEFAULT 'Neutral'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `short_desc`, `keywords`, `content`, `image`, `gallery_images`, `category`, `link_text`, `link_url`, `views`, `created_at`, `sentiment_score`, `sentiment_label`) VALUES
(1, 'SAE China 2025: The Intelligent Driven Future', 'BYD: Development Path and Practice for the Integration of Intelligent and Electrification Technologies\r\nXPeng: Data-driven Intelligent Upgrade of Thermal Management\r\nCICV: Development Status and Innovative Technologies in the Intelligent Connected Car Industry', 'BYD, Intelligent and Electrification Technologies, Thermal Management, Innovative Technologies, XPeng', 'The 32nd Annual China Society of Automotive Engineers Congress and Exhibition (SAECCE 2025) was held in Chongqing from October 21 to 24, 2025. In addition to the opening ceremony and plenary session, five main forums and 100 thematic conferences and technical seminars were held. There was also a technology exhibition at the same time, with more than 200 companies and brands exhibiting. The exhibition covered an area of approximately 25,000 square meters and was visited by over 10,000 representatives from more than 30 countries.', 'rep2934_001.jpg', NULL, 'General', NULL, NULL, 0, '2025-12-08 10:59:53', 2, 'Neutral'),
(2, 'Auto Guangzhou 2025: Geely, BYD, XPeng, Leapmotor', 'Geely: World premiere of the Galaxy V Series flagship MPV\r\nBYD: Unveiling the N8L from its high-end brand Denza\r\nXPeng: First range extender EV, X9\r\nLeapmotor: Debut of A-platform compact SUV', 'BYD, compact SUV, XPeng, Automobile', 'The 23rd Guangzhou International Automobile Expo (Auto Guangzhou 2025) was held from November 21 to 30, 2025, at the China Import & Export Fair Pazhou Complex in Guangzhou. The theme of the show was \"New Tech, New Life”. According to an official announcement, the total exhibition area was 220,000 square meters with 1,085 vehicles on display. Of these, 629 were New Energy Vehicles (NEVs: BEVs, HEVs, PHEVs, FCEVs), accounting for approximately 58% of the total. This report presents notable models from Geely, BYD, XPeng, and Leapmotor.', 'rep2946_001.jpg', NULL, 'Sports Cars', NULL, NULL, 0, '2025-12-10 02:12:18', 2, 'Neutral'),
(3, 'EV shift to redefine India’s aftermarket and manufacturing playbook ', 'At the ETAuto EV Conclave, industry leaders underscored how India’s EV transition is expanding business opportunities far beyond traditional vehicle assembly.', 'EV, ETAuto EV Conclave, Manufacturing ', 'India’s EV transition is creating business opportunities well beyond vehicle assembly, reshaping both the aftermarket and manufacturing landscape. Industry leaders during the ETAuto EV Conclave highlighted how digitalisation, software-defined vehicles and precision manufacturing are expanding the industry’s contours.\r\n\r\nRamashankar Pandey, Co-founder, Autoverse and ACMA Executive Committee Member, said the aftermarket can no longer be treated as an afterthought, especially in an EV era where customer experience is shaped long after the vehicle leaves the showroom. “Once the OEM hands over the keys, everything that happens for the rest of the vehicle’s life is aftermarket,” he noted, adding that electrification and software-defined architectures demand a fundamentally different service model. With more ECUs, diagnostic codes and sensor-driven systems in every vehicle, India needs technicians trained in electronics, software and data interpretation rather than purely mechanical repair.', 'news1.png', NULL, 'Autonomous Driving', 'Google Page', 'https://www.google.com', 0, '2025-12-13 09:13:46', 2, 'Neutral'),
(4, 'SYMPOSIUM ON INTERNATIONAL AUTOMOTIVE TECHNOLOGY (SIAT EXPO 2026)', 'SIAT EXPO 2026 will have over 380 exhibition stalls, providing an ideal platform to the worldwide automotive and allied industry, to showcase spectrum of their products, technologies, innovations and services.', 'SIAT, SIAT EXPO 2026, ADAS, Autonomous Vehicles, Cyber Security, Al, Software Defined Vehicles, SAE International (USA), SAE India', 'The 19th edition of \'Symposium on International Automotive Technology\', viz. SIAT 2026, is being organised by ARAI, in association with SAE International (USA) and SAE India, from 28th to 30th January 2026. SIAT 2026 will be centered at the theme \"Innovative Pathways for Safe and Sustainable Mobility\", with growing focus on advancements across various mobility domains including Electric Mobility, Safety, Emissions, Noise, Fuel Cell, ADAS, Autonomous Vehicles, LCA, Cyber Security, Al, Software Defined Vehicles, etc. SIAT 2026 will witness presentation of over 250 Technical Papers and Keynotes by the eminent experts from 14 countries, over the 3-day Symposium. Plenary Sessions will have Keynotes and Panel Discussions by the renowned experts and distinguished leaders from the automotive industry.\r\n\r\nWith the overwhelming response being received for the Symposium and Exposition, there is significant increase in the size and scale of the activities, including dedicated \"Micro, Small and Start Ups Pavilion\", \"Special Technology Zone\", \"Advanced Technology Pavilion\", \"Sponsors\' Pavilion\", etc.\r\n\r\nIt gives me immense pleasure in presenting this \'Second Announcement’ of SIAT 2026, inviting professionals, engineers, academicians to register as delegates and participate in this prestigious event. Also, I warmly extend invitation to the automotive and allied industry for booking of Stalls in the Expo to harness the opportunity for business development. SIAT 2026 Advisory Committee looks forward to active participation of the entire automotive community in SIAT 2026.', '1765709486_SIAT_img2.png', '', 'Automotive AI', 'SIAT EXPO 2026', 'https://siat.araiindia.com/#:~:text=The%2019th%20edition%20of%20\'Symposium,%2C%20technologies%2C%20innovations%20and%20services.', 0, '2025-12-14 04:47:16', 2, 'Neutral'),
(5, 'SYMPOSIUM ON INTERNATIONAL AUTOMOTIVE TECHNOLOGY ', 'SIAT EXPO 2026 will have over 380 exhibition stalls, providing an ideal platform to the worldwide automotive and allied industry, to showcase spectrum of their products, technologies, innovations and services.', 'SIAT, SIAT EXPO 2026, ADAS, Autonomous Vehicles, Cyber Security, Al, Software Defined Vehicles, SAE International (USA), SAE India', 'The 19th edition of \'Symposium on International Automotive Technology\', viz. SIAT 2026, is being organised by ARAI, in association with SAE International (USA) and SAE India, from 28th to 30th January 2026. SIAT 2026 will be centered at the theme \"Innovative Pathways for Safe and Sustainable Mobility\", with growing focus on advancements across various mobility domains including Electric Mobility, Safety, Emissions, Noise, Fuel Cell, ADAS, Autonomous Vehicles, LCA, Cyber Security, Al, Software Defined Vehicles, etc. SIAT 2026 will witness presentation of over 250 Technical Papers and Keynotes by the eminent experts from 14 countries, over the 3-day Symposium. Plenary Sessions will have Keynotes and Panel Discussions by the renowned experts and distinguished leaders from the automotive industry.\r\n\r\nWith the overwhelming response being received for the Symposium and Exposition, there is significant increase in the size and scale of the activities, including dedicated \"Micro, Small and Start Ups Pavilion\", \"Special Technology Zone\", \"Advanced Technology Pavilion\", \"Sponsors\' Pavilion\", etc.\r\n\r\nIt gives me immense pleasure in presenting this \'Second Announcement’ of SIAT 2026, inviting professionals, engineers, academicians to register as delegates and participate in this prestigious event. Also, I warmly extend invitation to the automotive and allied industry for booking of Stalls in the Expo to harness the opportunity for business development. SIAT 2026 Advisory Committee looks forward to active participation of the entire automotive community in SIAT 2026.', '1765709486_SIAT_img4.png', '1765709486_SIAT_img4.png,1765709486_SIAT_img3.png,1765709486_SIAT_img2.png,1765709486_SIAT_img1.png', 'Automotive AI', 'SIAT EXPO 2026', 'https://siat.araiindia.com/#:~:text=The%2019th%20edition%20of%20\'Symposium,%2C%20technologies%2C%20innovations%20and%20services.', 0, '2025-12-14 05:21:26', 2, 'Neutral'),
(6, 'Indian Vehicle After Sales Summit 2025 (IVASS)', '\"Customers, Profitability, Growth - Back to Basics Backed by New Thinking & Faster Execution\"', '#Auto & Automotive, #Vehicle, #Business, #CRM, #asset, #After Sales Service, #Electric Car, #Auto Dealers, #Auto Maker, #aftermarkets', 'It\'s time for One of the Longest Running Programs on Vehicle After Sales Service at India and the World. It\'s time for the 10th Edition of IVASS - India Vehicle After Sales Summit, Sat, 13 Dec 2025, Aerocity, New Delhi. The theme this year - \'Best Practices for Customer, Profitability, Digital & Growth\'. It\'s time to Share Industry Best Practices, Use Cases, and Top Innovations of 2025.\r\n\r\nAuto Show 2026 is the 16th grand edition of Indias most awaited automotive trade exhibition organized by Aries Events since 1998 and scheduled to be held at the Gujarat University Convention Centre Ahmedabad......', '1765714003_pasted_1765713873511.png', '1765714003_pasted_1765713873511.png,1765714003_pasted_1765713885030.png,1765714003_pasted_1765713899183.png', 'Future Mobility', 'IVASS', 'https://10times.com/ivass', 0, '2025-12-14 06:36:43', 2, 'Neutral'),
(10, 'CASE Construction Equipment BS CEV Stage V Launch in Gurgaon', 'The launch reinforces India’s move to cleaner construction equipment under BS CEV Stage V norms.\r\nCASE expands its high-performance compactor, backhoe and excavator portfolio with emission-compliant upgrades.', '#CASE, #Construction, #Equipment, #BS', 'On January 14, 2026, CASE Construction Equipment BS CEV Stage V launch in Gurgaon marked a major milestone in India’s transition toward cleaner and more efficient construction machinery. The new range aligns with India’s latest emission standards while supporting infrastructure growth with improved performance, safety, and operator comfort.\r\nThe official unveiling took place at the CASE NCR Store in Gurgaon, a long-standing dealership serving customers across the National Capital Region. The event attracted more than 150 customers and industry professionals, demonstrating strong interest in CASE’s next-generation construction technology.\r\nCASE Construction Equipment BS CEV Stage V machines unveiled in Gurgaon\r\nThe launch was led by Puneet Vidyarthi, Head of Brand Marketing for CASE Construction Equipment in APAC and India. He highlighted that Gurgaon’s strategic position within India’s expanding industrial and infrastructure corridors made it a suitable location for introducing the BS CEV Stage V-compliant lineup.\r\nHe also emphasized that the machines not only meet strict emission norms but also bring higher productivity, better safety systems, and superior operator ergonomics to Indian construction sites.\r\nAdvanced engineering behind the BS CEV Stage V equipment range\r\nThe CASE Construction Equipment BS CEV Stage V launch in Gurgaon featured five newly upgraded machines developed with advanced powertrain technology and precision engineering to comply with India’s toughest emission regulations without compromising output. ', '1773758144763_Img1.png', '1773758144763_Img1.png', 'Autonomous Driving (ADAS)', NULL, NULL, 0, '2026-03-17 14:36:39', 1, 'Bearish'),
(12, 'Innoviz LiDAR CES 2026 Showcases InnovizThree and Smart Sensors', 'Innoviz uses CES 2026 to demonstrate production-ready automotive LiDAR platforms focused on seamless vehicle integration and autonomous readiness Growth Success.\r\nBehind-the-windshield LiDAR and edge-AI-enabled sensors highlight Innoviz’s strategy to meet OEM scalability, performance, and reliability demands profit.', '#Innoviz, #LiDAR, #CES', 'On December 17, Innoviz Technologies announced its participation at CES 2026, where it will spotlight Innoviz LiDAR CES 2026 innovations through live demonstrations in Las Vegas from January 6–9. The company plans to showcase its latest automotive-grade LiDAR platforms designed to support advanced driver assistance systems and the transition toward autonomous mobility.\r\nInnoviz LiDAR CES 2026 Demonstrations Focus on Vehicle Integration\r\nAt CES 2026, Innoviz will demonstrate multiple LiDAR platforms engineered to address real-world automotive design and performance requirements. A key highlight is InnovizThree, the company’s next-generation sensor developed for behind-the-windshield integration, enabling cleaner vehicle design while maintaining high-resolution perception performance.\r\nThis approach supports OEM demand for discreet sensor placement without compromising safety or functionality, reinforcing Innoviz’s focus on scalable, production-ready LiDAR solutions.\r\nInnovizThree LiDAR Advances Behind-the-Windshield Design\r\nInnovizThree represents a major step forward in LiDAR architecture. By enabling behind-the-windshield placement, the sensor aligns with evolving vehicle styling trends while protecting critical components from environmental exposure. The design supports enhanced perception accuracy, making it suitable for advanced ADAS and future autonomous driving applications.\r\nKey benefits include:\r\n\r\n    Seamless integration into vehicle interiors\r\n\r\n    Improved durability and environmental protection\r\n\r\n    High-performance perception for next-generation vehicles\r\n\r\n\r\nInnovizTwo LiDAR Addresses Urban and Highway Autonomy\r\nThe InnovizTwo platform will also be featured prominently at Innoviz LiDAR CES 2026, covering both short- to mid-range and long-range use cases. The short- to mid-range variant is optimized for close-proximity detection, supporting safe maneuvering in dense urban environments where precise object recognition is critical.\r\nThe long-range InnovizTwo configuration delivers high-resolution sensing required for highway autonomy. The demonstration will also highlight Innoviz’s blockage mitigation capability, designed to maintain performance even when the sensor lens is partially obscured by dirt, insects, or rain.\r\nInnovizSMART Brings Edge AI to LiDAR Applications\r\nInnovizSMART expands the company’s portfolio beyond traditional automotive use cases. Purpose-built for smart applications, the sensor integrates NVIDIA Jetson Orin, enabling real-time edge AI processing directly within the LiDAR system. This configuration supports advanced perception, decision-making, and analytics at the sensor level, reducing system latency and complexity.\r\nBy combining LiDAR hardware with embedded AI computing, InnovizSMART targets intelligent mobility and infrastructure applications requiring fast, reliable data processing.\r\nStrengthening Innoviz’s Position in Automotive LiDAR\r\nThrough its CES 2026 participation, Innoviz reinforces its strategy of delivering automotive-grade LiDAR platforms that address integration, performance, and reliability challenges. From behind-the-windshield designs to AI-enabled smart sensors, the showcased technologies underline Innoviz’s commitment to supporting OEMs and technology partners as vehicles move toward higher levels of automation Growth Success. ', '1773758823611_hq720.jpg', '1773758823611_hq720.jpg', 'Future Mobility', NULL, NULL, 0, '2026-03-17 14:47:49', 3, 'Bullish'),
(13, 'BYD Flash Charging Europe Rollout with Denza Z9GT Debut', 'BYD is introducing 1500 kW ultra-fast charging stations in Europe alongside the Denza Z9GT launch\r\nNext-generation blade battery enables charging from 10% to 70% in just 5 minutes', 'Charging, alongside, Europe, minutes, Rollout, enables', 'In a significant move toward accelerating electric mobility adoption, BYD is preparing to deploy its first set of ultra-fast charging stations across Europe. These next-generation systems are designed to deliver up to 1,500 kW of power to a single electric vehicle, marking a major advancement in charging capabilities. The rollout aligns strategically with the European debut of the updated Denza Z9GT, signaling the company’s broader push to strengthen its presence in international EV markets.\r\nUltra-Fast Charging Technology Expansion\r\n\r\nThe newly developed charging infrastructure represents one of the highest power outputs currently announced for passenger electric vehicles. With a peak capacity of 1,500 kW, the system significantly reduces charging time compared to conventional fast chargers. This advancement is part of the company’s larger ambition to redefine EV usability by minimizing downtime and enhancing long-distance travel feasibility. While specific deployment locations in Europe have not yet been disclosed, further announcements are expected as installation progresses.\r\nDenza Z9GT European Introduction\r\n\r\nThe rollout of these charging stations coincides with the European unveiling of the updated Denza Z9GT, scheduled to take place in Paris on April 8. This model represents a key step in expanding premium EV offerings beyond domestic markets. Deliveries of the vehicle have already commenced in China, indicating readiness for global expansion. However, it remains uncertain whether the performance metrics observed in domestic versions will be fully replicated under European conditions.\r\nBattery Technology Driving Performance\r\n\r\nThe updated Denza Z9GT is equipped with a second-generation blade battery, based on lithium iron phosphate chemistry. This advanced battery architecture is engineered to handle extremely high charging power levels while maintaining safety and durability. The integration of this battery system enables rapid energy intake, supporting the high-output charging infrastructure being introduced alongside it.\r\nCharging Performance and Capabilities\r\n\r\nAccording to company claims, the new system can increase battery charge from 10% to 70% in approximately five minutes, and up to 97% within nine minutes. These figures represent a substantial leap in charging efficiency and could redefine user expectations for EV refueling times. Despite these promising figures, real-world performance in European environments will depend on multiple factors, including grid infrastructure, temperature conditions, and regulatory standards.\r\nGlobal Expansion Strategy and Vision\r\n\r\nThe introduction of ultra-fast charging technology is part of a broader global expansion plan. Earlier in March, the company unveiled its second-generation blade battery along with this high-power charging solution, positioning both as core elements of its future ecosystem. The organization aims to establish approximately 20,000 such charging stations in China by the end of the year, with international deployment targeted by 2026 under its “Flash Charging Planet” initiative.\r\nVehicle Lineup Supporting Flash Charging\r\n\r\nThe first wave of vehicles compatible with this charging technology includes ten models across multiple sub-brands. Among them, the Yangwang U7 features a 150 kWh battery pack offering a range exceeding 1,000 kilometers, while the Denza Z9GT delivers a comparable range slightly above that mark. These models demonstrate the integration of high-capacity batteries with ultra-fast charging, supporting both performance and convenience in next-generation electric mobility.', '1773856216083_UniPune.png', '1773856216083_UniPune.png', 'Autonomous Driving (ADAS)', NULL, NULL, 0, '2026-03-18 17:50:16', 2, 'Neutral');

-- --------------------------------------------------------

--
-- Table structure for table `user_interests`
--

CREATE TABLE `user_interests` (
  `user_id` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `weight` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_interests`
--

INSERT INTO `user_interests` (`user_id`, `category`, `weight`) VALUES
(2, 'Automotive AI', 2),
(2, 'Autonomous Driving (ADAS)', 9),
(2, 'General', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_details`
--
ALTER TABLE `admin_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_details`
--
ALTER TABLE `customer_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_interests`
--
ALTER TABLE `user_interests`
  ADD PRIMARY KEY (`user_id`,`category`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_details`
--
ALTER TABLE `admin_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customer_details`
--
ALTER TABLE `customer_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
