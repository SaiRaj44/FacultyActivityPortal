-- phpMyAdmin SQL Dump
-- version 4.9.11
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 25, 2025 at 02:10 PM
-- Server version: 8.0.44-0ubuntu0.22.04.1
-- PHP Version: 7.0.33-70+ubuntu22.04.1+deb.sury.org+1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cse_faculty_activities`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `type` varchar(255) NOT NULL,
  `details` text NOT NULL,
  `attachment` varchar(255) NOT NULL,
  `date` date DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `activities_attended`
--

CREATE TABLE `activities_attended` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `type` enum('Conference','Seminar','Workshop','Symposia','Short term Course','Training') NOT NULL,
  `title` varchar(255) NOT NULL,
  `institution` varchar(255) NOT NULL,
  `students_attended` varchar(255) DEFAULT NULL,
  `period` varchar(255) NOT NULL,
  `funding_from` varchar(255) NOT NULL,
  `date` date DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `activities_attended`
--

INSERT INTO `activities_attended` (`sno`, `eid`, `dept`, `type`, `title`, `institution`, `students_attended`, `period`, `funding_from`, `date`) VALUES
(1, '0036', 'cse', 'Conference', '28th ACM Joint European Software Engineering Conference and Symposium on the Foundations of Software Engineering (ESEC/FSE)', 'ACM/IEEE', NULL, 'Fri 6 - Mon 16 November 2020 Sacramento, California, United States', 'CPDA', '2020-11-06'),
(2, '0043', 'cse', 'Conference', '16th International Conference on Information Systems Security', 'IIT Jammu', NULL, 'Dec 16-19, 2020', 'Online, Workshop Co-Chair', '2020-12-01'),
(4, '0036', 'cse', 'Conference', 'Session Chair, 14th Innovations in Software Engineering Conference (ISEC 2021)', '', NULL, '25 - 27 February 2021', '', '2021-02-25'),
(5, '0134', 'cse', 'Symposia', 'Graph Algorithms Enabling CSE at the Exascale', 'SIAM Conference on Computational Science and Engineering', NULL, 'March 1-5, 2021', 'CPDA', '2021-03-04'),
(6, '0071', 'cse', 'Conference', 'International Test Symposium (ITC-India), Bangalore', 'IEEE', NULL, 'July 12 - 14, 2020', 'CPDA', '2020-07-12'),
(7, '0036', 'cse', 'Conference', '42nd International Conference on Software Engineering (ICSE) 2020,  Seoul, South Korea (Virtual)', 'ACM SIGSOFT/ACM/IEEE', 'Akhila Sri Manasa, Vartika Agrahari, Eashaan Rao, Dheeraj Vagavolu, Aparna Vadlamani, Rishita Kalcheti', 'July 6 - 11, 2020', '', '2020-07-06'),
(8, '0036', 'cse', 'Conference', '17th International Conference on Mining Software Repositories is co-located with ICSE 2020 in Seoul, South Korea (Virtual)', 'ACM SIGSOFT/ACM/IEEE', 'Akhila Sri Manasa,\r\nVartika Agrahari,\r\nEashaan Rao,\r\nDheeraj Vagavolu,\r\nAparna Vadlamani,\r\nRishita Kalcheti\r\n', 'June 29 - 30, 2020', '', '2020-06-29'),
(9, '0036', 'cse', 'Conference', '20th International Conference on Advanced Learning Technologies and Technology-enhanced Learning (ICALT 2020), Tartu, Estonia (Virtual)', 'IEEE TCLT', 'Vartika Agrahari', 'July 6 - 9, 2020', '', '2020-07-06'),
(10, '0036', 'cse', 'Conference', 'The 23rd ACM Conference on Computer-Supported Cooperative Work and Social Computing (Virtually Co-located with UIST)', 'ACM', 'Akhila Sri Manasa, Noble Saji Mathews', 'October 17 - 21, 2020', '', '2020-10-17'),
(11, '0036', 'cse', 'Conference', '43rd International Conference on Software Engineering (ICSE) 2021, Madrid, Spain(Virtual)', 'ACM SIGSOFT/ACM/IEEE', 'Akhila Sri Manasa, Eashaan Rao, Aparna Vadlamani, Rishitha Kalicheti', 'May 23-29, 2021', '', '2021-05-23'),
(12, '0036', 'cse', 'Conference', '18th International Conference on Mining Software Repositories is co-located with ICSE 2021 in Madrid, Spain (Virtual)', 'ACM SIGSOFT/ACM/IEEE', 'Akhila Sri Manasa, Eashaan Rao, Dheeraj Vagavolu', 'May 17-19, 2021', '', '2021-05-17'),
(13, '0036', 'cse', 'Conference', '29th IEEE/ACM International Conference on Program Comprehension (ICPC 2021),  Co-located with ICSE 2021 in Madrid, Spain (Virtual)', 'ACM SIGSOFT/ACM/IEEE', NULL, 'May 18-21, 2021', '', '2021-05-21'),
(14, '0036', 'cse', 'Workshop', 'WAIN\'21 - 1st Workshop on AI Engineering – Software Engineering for AI', 'Co-located with ICSE 2021', NULL, 'May 30-31, 2021', '', '2021-05-30'),
(15, '0036', 'cse', 'Workshop', 'ISO/IEC JTC1/SC7 (Software and Systems Engineering) - WG4 Plenary', 'ISO/IEC Bureau of Indian Standards', NULL, 'June 8-11, 2021', '', '2021-06-08'),
(16, '0036', 'cse', 'Conference', '29th ACM Joint European Software Engineering Conference and Symposium on the Foundations of Software Engineering (ESEC/FSE)', 'ACM/IEEE', 'Akhila Sri Manasa, Eashaan Rao', 'Aug 24th to 28th 2021', 'Each one of us got !50 Euros for registration through grant', '2021-08-25'),
(17, '0043', 'cse', 'Conference', 'ACM SIGCOMM 2021', 'ACM', NULL, 'August 23 - 27, 2021', 'Online, CPDA', '2021-08-23'),
(18, '0036', 'cse', 'Conference', 'VIS 2021', 'IEEE', 'Noble Saji Mathews', 'Oct 24 - 29, 2021', '', '2021-10-24'),
(19, '0036', 'cse', 'Conference', '24th ACM Conference on Computer-Supported Cooperative Work and Social Computing  (CSCW 2021)', 'ACM', 'Akhila Sri Manasa Venigalla', 'Oct 23-27 2021', '', '2021-10-23'),
(20, '0066', 'cse', 'Conference', '23rd International Symposium on Fundamentals of Computation Theory', '', '1', 'September 12-15, 2021', 'CPDA', '2021-09-12'),
(21, '0043', 'cse', 'Conference', '8th ACM Conference on Information-Centric Networking (ICN 2021)', 'ACM', NULL, 'September 22-24, 2021', 'Online, CPDA', '2021-09-22'),
(22, '0036', 'cse', 'Conference', 'The 36th IEEE/ACM International Conference on Automated Software Engineering.', 'ACM SIGSOFT/ACM/IEEE', 'Karthik Chandra', 'November 14-20 2021', '', '2021-11-15'),
(23, '0043', 'cse', 'Conference', '19th ACM Conference on Embedded Networked Sensor Systems (SenSys 2021)', 'ACM SIGMOBILE / SIGCOMM', NULL, 'Nov 15 - 17, 2021', '', '2021-11-15'),
(24, '0043', 'cse', 'Conference', '21st ACM Internet Measurement Conference (IMC 2021)', 'ACM SIGCOMM / SIGMETRICS', NULL, 'Nov 2 -4, 2021', 'CPDA', '2021-11-02'),
(25, '0036', 'cse', 'Conference', '15th Innovations in Software Engineering Conference ISEC 2022', 'ACM', NULL, 'Feb 24-26', '', '2022-02-26'),
(26, '0071', 'cse', 'Conference', 'International Conference on VLSI Design', 'IEEE', NULL, 'Feb 26 - Mar 2, 2022', 'CPDA', '2022-02-28'),
(27, '0071', 'cse', 'Symposia', 'SemiconIndia - 2022', 'Govt of India', 'no', 'April 29-30', 'Self', '2022-04-29'),
(28, '0071', 'cse', 'Conference', '', '', NULL, '', '', '2022-04-01'),
(29, '0036', 'cse', 'Conference', '44th International Conference on Software Engineering (ICSE) 2022, Pittsburgh, PA, USA (Virtual)', 'ACM SIGSOFT/ACM/IEEE', 'Nakshatra Gupta, Ashutosh Rajput', 'May 8-20, 2022', '', '2022-05-10'),
(30, '0036', 'cse', 'Conference', '30th International Conference on Program Comprehension (ICPC) 2022, Pittshburgh, PA, USA (Virtual)', 'IEEE', 'Akhila Sri Manasa, Kowndinya Boayalakuntla', 'May 16-17, 2022', '', '2022-05-17'),
(31, '0036', 'cse', 'Conference', 'International Conference on Evaluation and Assessment in Software Engineering (EASE) 2022', '', 'Shriram Shanbhag, Noble Saji Mathews, Debeshee Das', 'June 13-15, 2022', '', '2022-06-13'),
(32, '0036', 'cse', 'Conference', '29th ACM Joint European Software Engineering Conference and Symposium on the Foundations of Software Engineering (ESEC/FSE)', 'National University of Singapore, Singapore', 'Shriram Shanbhag', '14th - 16th November 2022', 'CPDA, Microsoft Research, ACM SIGSOFT', '2022-11-14'),
(33, '0036', 'cse', 'Conference', '38th IEEE International Conference on Software Maintenance and Evolution', 'Limassol, Cyrpus', 'Shriram Shanbhag, A. Eashaan Rao', '02-07 October 2022', 'CPDA, IITT', '2022-10-02'),
(34, '0036', 'cse', 'Conference', '18th International Conference on Predictive Models and Data Analytics in Software Engineering', 'NUS, Singapore', NULL, '17th November 2022', '', '2022-11-17'),
(35, '0071', 'cse', 'Conference', 'VLSI Design 2023', '', NULL, '3 days', 'CPDA', '2023-01-10'),
(36, '0036', 'cse', 'Conference', '16th Innovations in Software Engineering Conference', 'IIIT Allahabad', NULL, 'Feb 23-25 2023', 'Project', '2023-02-23'),
(37, '0036', 'cse', 'Conference', '16th Innovations in Software Engineering (ISEC 2023)', 'ACM', NULL, 'Feb 23-25 2023', 'Project', '2023-02-23'),
(38, '0036', 'cse', 'Conference', '16th Innovations in Software Engineering Conference (ISEC 2023)', 'ACM', NULL, 'Feb 23-25 2023', '', '2023-02-23'),
(39, '0036', 'cse', 'Conference', '31th IEEE/ACM International Conference on Program Comprehension (ICPC), Melbourne, Australia', 'IEEE/ACM', 'Akhila Sri Manasa Venigalla', 'May 15-16 2023', 'IITT, ACM SIGSOFT', '2023-05-15'),
(40, '0036', 'cse', 'Conference', '19th International Conference on Mining Software Repositories (MSR), Melbourne, Australia', 'ACM', 'Akhila Sri Manasa Venigalla', 'May 16-17 2023', 'IITT, MSR, ACM SISOFT', '2023-05-16'),
(41, '0036', 'cse', 'Symposia', 'ISO/IEC JTC1 SC7 (Software & Systems Engineering)', 'ISO/IEC', NULL, '26th - May 31 2023, June 1 2023', 'Attended as Expert Member in BIS LITD14 (Software & Systems Engineering)', '2023-06-01'),
(42, '0036', 'cse', 'Conference', 'Bureau of Indian Standards (BIS) LITD 19 (e-Learning) Meeting', 'IIT Madras', NULL, 'June 23 2023', '', '2023-06-23'),
(43, '0136', 'cse', 'Conference', 'International Conference on “Crime and Security in the age of NFTs, AI and Metaverse', 'GoI', NULL, '2 days', '', '2023-07-13'),
(44, '0071', 'cse', 'Conference', 'International Test Symposisum - ITC India', 'IEEE and VLSI Society of India', 'NA', '2 days', 'CPDA', '2023-07-23'),
(45, '0071', 'cse', 'Conference', 'SemiconIndia 2023', 'India Semiconductor Mission - Govt of India', 'No', '2 days', 'CPDA and C2S Project', '2023-07-28'),
(46, '0036', 'cse', 'Conference', 'The ACM Joint European Software Engineering Conference and Symposium on the Foundations of Software Engineering (ESEC/FSE)', 'IEEE/ACM', NULL, '2nd - 8th Dec 2023', 'CPDA, SERB, PROJECT, ACM SIGCAPS', '2023-12-02'),
(47, '0036', 'cse', 'Conference', '38th IEEE/ACM International Conference on Automated Software Engineering (ASE 2023).', 'IEEE/ACM', 'Rajrupa Chattraj, Debeshee Das', 'Sep 11-15 2023', 'Microsoft Research, ACM SIGSOFT, RISHA Lab', '2023-12-01'),
(48, '0036', 'cse', 'Conference', '2nd ACM Global Computing Education Conference (CompEd)', 'ACM', 'Akhila Sri Manasa Venigalla', 'Dec 7-9, 2023', '', '2023-12-07'),
(49, '0071', 'cse', 'Conference', 'India Semiconductor Packaging Ecosystem Conference 2024', 'MIETY govt of India, IEEE EPS, IESA India', '0', 'February 29th to March 2nd', 'CPDA', '2024-04-01'),
(50, '0134', 'cse', 'Conference', 'ACM Symposium on Parallelism in Algorithms and Architectures', '', NULL, 'June 17 - 21, 2024', 'University of Illinois Urbana-Champaign', '2024-06-01'),
(51, '0136', 'cse', 'Conference', 'Advisory Board meeting for the AI programme curriculum at Dayananda Sagar College of Engineering Bengaluru', 'Dayananda Sagar College of Engineering (DSCE)  Bengaluru', NULL, 'June 8 2024', 'DSCE funded', '2024-06-08'),
(52, '0036', 'cse', 'Conference', '28th International Conference on Evaluation and Assessment in Software Engineering (EASE), 2024', 'EASE 2024', NULL, 'June 18-June 21 2024', 'RB Project', '2024-06-20'),
(53, '0036', 'cse', 'Conference', '21st IEEE International Conference on Software Architecture (ICSA 2024)', 'IEEE', 'Jahnavi Kumar', 'June 4 - June 8 2024', 'Project', '2024-06-04'),
(54, '0036', 'cse', 'Conference', 'SERI 2024', 'Amrita Coimbatore', NULL, 'July 19-20 2024', 'RB Project', '2024-07-19'),
(55, '0262', 'cse', 'Workshop', 'Amaravati Drone Summit (Project Shortlisted - Real-time People Tracking in Disaster Scenarios)', 'Vijayawada', '3 Students working with me (BTech - Ayush, Meena & MTech - Deepak)', '2 Days', 'Institute', '2024-10-18'),
(56, '0038', 'cse', 'Workshop', 'HAHTIUW 2024 - Harnessing AI for Healthcare Transformation: A Collaborative Indo-US Workshop', 'IIT Hyderabad', '100', '2024/Dec/16 to 2024/Dec/18', 'CSE2324005SERBKALI', '2024-12-16'),
(57, '0036', 'cse', 'Conference', 'ACM COMPUTE 2024', 'IIT Gandhinagar', NULL, '5th to 7th December 2024', 'RB Project', '2024-12-05'),
(58, '0057', 'cse', 'Symposia', 'Indian Symposium on Machine Learning', 'BITS Pilani Goa Campus', NULL, 'Dec 21 - 23, 2024', 'CPDA', '2024-12-21'),
(59, '0310', 'cse', 'Workshop', 'Theory and Practice of Multi-Party Computation', 'IISC', NULL, '3rd-6th March', '', '2025-03-01'),
(61, '0071', 'cse', 'Conference', 'India Semiconductor Conference', 'Gujarat Government and MieTY', NULL, '5th to 7th March', 'CPDA', '2025-03-05'),
(62, '0036', 'cse', 'Conference', '15th plenary meetings of JTC 1/SC 42 \"Artificial Intelligence\"', 'Bureau of Indian Standards', NULL, 'March 31 - April 2 2025', 'Bureau of Indian Standards', '2025-03-31'),
(63, '0136', 'cse', 'Seminar', 'Advisory Board meeting for the AI programme curriculum at Dayananda Sagar College of Engineering Bengaluru', 'Dayananda Sagar College of Engineering (DSCE)  Bengaluru', '0', '1', 'N/A', '2025-06-01'),
(64, '0057', 'cse', 'Workshop', 'Regional Workshop on Revision of C-26 Curriculum', 'Organized by State Board of Technical Education and Training at Tirupati', 'Industry People and Academicians', 'June 26 - 26, 2025', 'NA', '2025-06-25'),
(65, '0071', 'cse', 'Conference', 'Quantum foundation', 'CDAC and Bhaktivedanta Institute', '0', '6-8 June', 'CPDA', '2025-06-06'),
(66, '0071', 'cse', 'Conference', 'National Industry Codevelopment Conference', 'India Semicon Mission MieTY', 'No', 'August 30 - 31, 2025', 'CPDA', '2025-08-30'),
(67, '0038', 'cse', 'Conference', 'Emerging Science, Technology and Innovation 2025', 'DST', NULL, '03/Nov/2025 - 05/Nov/2025', 'DST', '2025-11-03');

-- --------------------------------------------------------

--
-- Table structure for table `activities_organized`
--

CREATE TABLE `activities_organized` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `type` enum('Conference','Seminar','Workshop','Symposia','Short term Course','Training') NOT NULL,
  `coordinators` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `venue_period` varchar(255) NOT NULL,
  `date` date DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `activities_organized`
--

INSERT INTO `activities_organized` (`sno`, `eid`, `dept`, `type`, `coordinators`, `title`, `venue_period`, `date`) VALUES
(3, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'Workshop Co-Chair, 14th Innovations in Software Engineering Conference, ISEC 2021', '25 - 27 February 2021', '2021-02-25'),
(12, '0036', 'cse', 'Workshop', 'Sridhar Chimalakonda + Students of RISHA Lab', 'Open House! 2020, Research in Intelligent Software & Human Analytics (RISHA) Lab', 'Virtual Online Event, July 25, 2020', '2020-07-25'),
(4, '0136', 'cse', 'Conference', 'Ajin George Joseph', 'UAI 2021 (PC Member)', '', '2020-07-30'),
(5, '0136', 'cse', 'Conference', 'Ajin George Joseph', 'Advances in Computation, Communications and Services (ACCSE 2021) (Program Committee)', '', '2020-05-30'),
(11, '0036', 'cse', 'Workshop', 'Sridhar Chimalakonda (SteeringCommittee Member)', 'Software Engineering Research in India (SERI) - 2020', 'Online Event, July 9 - 11, 2020', '2020-07-09'),
(7, '0038', 'cse', 'Seminar', 'Kalidas Y., Venkata Ramana Badarla, Sridhar Chimalakonda', 'Talk on Cyber Security Awareness - Consent & Data - Why Consent is different for Online', 'Online (Virtual), Oct 28, 2020', '2020-10-28'),
(8, '0071', 'cse', 'Conference', 'Jaynarayan T Tudu, Organiser', 'VLSI Design and Test Symposium (VDAT-2020). Evaluation Committee Member for design contest VDAT-2020', 'IIT Bhubaneswar, India, July 23-25, 2020', '2020-07-23'),
(9, '0043', 'cse', 'Conference', 'Venkata Ramana Badarla (Technical Program Committee, Co-Chair)', '18th International Conference on Information Systems Security', 'December 16 -20, 2022', '2022-09-20'),
(10, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda, Co-Coordinator', 'Track 8 - Technology-Enhanced Language Learning (TELL), 20th International Conference on Advanced Learning Technologies and Technology-enhanced Learning (ICALT 2020)', 'Tartu, Estonia (Virtual), July 6 - 9, 2020', '2020-07-06'),
(13, '0136', 'cse', 'Conference', 'Ajin George Joseph', '37th Conference on Uncertainty in Artificial Intelligence (UAI) 2021 (Program Committee Member)', 'Review and Discussion period April 2021', '2021-04-15'),
(14, '0136', 'cse', 'Conference', 'Ajin George Joseph', 'The Sixth International Conference on Advances in Computation, Communications and Services ACCSE 2021 (Technical Program Committee)', 'May 2021', '2021-05-29'),
(15, '0036', 'cse', 'Conference', 'Dr. Sridhar Chimalakonda, Session Chair', '18th International Conference on Mining Software Repositories is co-located with ICSE 2021 in Madrid, Spain (Virtual)', 'May 17-19, 2021', '2021-05-19'),
(21, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'Session Chair, The 36th IEEE/ACM International Conference on Automated Software Engineering.', 'Virtual, Nov 16 2021', '2021-11-16'),
(17, '0175', 'cse', 'Workshop', 'Dept. of CSE, IIT Tirupati', 'Summer School on Machine Learning 2021', 'July 26-30, 2021', '2021-07-26'),
(18, '0036', 'cse', 'Workshop', 'Sridhar Chimalakonda (SteeringCommittee Member)', 'Software Engineering Research in India (SERI) - 2021', 'Online Event, July 15 - 17, 2021', '2021-07-15'),
(19, '0036', 'cse', 'Workshop', 'Sridhar Chimalakonda + Students of RISHA Lab', 'Software Engineering Research in India (SERI) - 2021', 'Virtual Online Event, July 24, 2021', '2021-07-24'),
(20, '0136', 'cse', 'Conference', 'Ajin George Joseph (PC Member)', 'Program Committee Member for the 25th International Conference on Artificial Intelligence and Statistics (AISTATS)', 'Discussion period Sept 2021', '2022-03-30'),
(22, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda (Session Chair)', 'ACM 15th Innovations in Software Engineering Conference', 'DA-IICT Gandhinagar, India (Virtual)', '2022-02-25'),
(23, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda (Doctoral Consortium Co-Chair and Session Chair)', 'ACM 15th Innovations in Software Engineering Conference (ISEC 2022)', 'DA-IICT Gandhinagar, India (Virtual)', '2022-02-26'),
(24, '0057', 'cse', 'Workshop', 'G. Ramakrishna', 'Online Faculty Development Program on Computer System Design sponsored by AICTE Training and Learning (ATAL)', 'Jan 3rd 2022 - Jan 7th 2022', '2022-01-03'),
(25, '0071', 'cse', 'Workshop', 'Dr. Rama Krishna G', 'Computer System Design', 'IIT Tirupati - Online', '2022-01-04'),
(26, '0136', 'cse', 'Conference', 'Program Committee Member', '38th Conference on Uncertainty in Artificial Intelligence (UAI) 2022', '', '2022-02-20'),
(27, '0071', 'cse', 'Seminar', 'Jaynarayan T Tudu', 'Is The Era of Transition Delay Fault Model Comes to An End?', 'Dept CSE - Virtual', '2022-04-21'),
(28, '0071', 'cse', 'Seminar', 'Jaynarayan T Tudu', 'Digital System Verification and Challenges', 'Dept of CSE - Virtual', '2022-04-29'),
(29, '0036', 'cse', 'Short term Course', 'Sridhar Chimalakonda', 'New Twins On the Block: Artificial Intelligence for Software Engineering and Software Engineering for Artificial Intelligence', 'Online Event, FDP on Advanced Machine Learning – Applications and Challenges from  18th - 29th  April, 2022, by NIT Warangal', '2022-04-26'),
(30, '0036', 'cse', 'Seminar', 'Akhila Sri Manasa Venigalla, A Eashaan Rao', 'New Twins On the Block: Artificial Intelligence for Software Engineering and Software Engineering for Artificial Intelligence', 'SVUCE, Tirupati', '2022-04-13'),
(31, '0036', 'cse', 'Workshop', 'Sridhar Chimalakonda, Akhila Sri Manasa Venigalla', 'Gamifciation as an Aid to Teaching', 'Online, April 19, 3-5pm', '2022-04-19'),
(32, '0136', 'cse', 'Conference', 'Ajin George Joseph', 'UAI 2021', 'Review and Discussion period April 2021', '2022-04-24'),
(33, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda, Session Chair, SERI 2022', 'Talk 1 : Utilizing Persistence for Post Facto Suppression of Invalid Anomalies Using System Logs', 'July 19, 2022', '2022-07-19'),
(34, '0136', 'cse', 'Conference', 'Ajin George Joseph (PC Member)', 'The 26th International Conference on Artificial Intelligence and Statistics (AISTATS)', 'Discussion period Sept 2022', '2022-09-20'),
(35, '0038', 'cse', 'Conference', 'IIT R&amp;D Technical Fair 2022 - Stall #1 (Dr. Kalidas)', '\"Shree Akshara Annotation System - A general purpose algorithm and platform for digital document sub-region annotation and retrieval through novel concepts of sub-region level models, model pooling and annotation as a service\"', 'IIT Delhi', '2022-10-14'),
(36, '0136', 'cse', 'Conference', 'Ajin George Joseph (PC Member)', 'Program Committee Member for the 26th International Conference on Artificial Intelligence and Statistics (AISTATS)', 'Review period Nov 2022', '2022-11-20'),
(37, '0036', 'cse', 'Seminar', 'Sridhar Chimalakonda (Session Chair)', 'Software Engineering Research in India Talk Series', 'Jan 17, 2023', '2023-01-17'),
(38, '0038', 'cse', 'Conference', 'IIT Tirupati side: Dr. Venkata Ramana Badarla and Dr. Y. Kalidas', 'International Conference on Information Systems Security (ICISS) 2022', 'IIT Tirupati Dec\' 16 - 20 2022', '2022-12-16'),
(41, '0071', 'cse', 'Conference', 'ICISS-2022', 'systems and information security', 'IIT tirupati', '2022-12-16'),
(40, '0043', 'cse', 'Conference', 'Venkata Ramana Badarla (Organizing Committee, Chair)', '18th International Conference on Information Systems Security', 'December 16 -20, 2022', '2022-12-16'),
(42, '0071', 'cse', 'Conference', '', 'VLSI Design 2023', 'Hyderabad', '2023-01-10'),
(43, '0043', 'cse', 'Conference', 'Venkata Ramana Badarla (Track Chair)', '6th IFIP International Conference on Internet of Things, Dallas-Fort Worth Metroplex, USA', 'November 02-03, 2023', '2023-03-31'),
(44, '0043', 'cse', 'Conference', 'Member, Organising Executive Committee', '19th International Conference on Information and Systems Security', 'NIT Raipur, December 16 - 20, 2023', '2023-05-01'),
(45, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'SERI 2023 (Software Engineering Research in India) Update Meeting', 'June 2-3, 2023, Goa University', '2023-06-02'),
(46, '0036', 'cse', 'Symposia', 'Sridhar Chimalakonda (Co-Chair for Computing Track)', 'Dalhousie-India Student Research Symposium', 'July 27, 2023', '2023-07-27'),
(47, '0036', 'cse', 'Workshop', 'Sridhar Chimalakonda', 'Adhoc Group on AI-Assisted Software Development and ISO/IEC SC7 Plenary', 'Oct 2023, Nov 2023, Dec 2023', '2023-10-04'),
(48, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda (Session Chair)', '17th Innovations in Software Engineering Conference, ISEC (Formerly known as India Software Engineering Conference)', 'Feb 22-Feb 24, 2024', '2024-02-23'),
(49, '0036', 'cse', 'Seminar', 'Sridhar Chimalakonda, Samveg Shah + Shivali, Sarvanan, Vini (IBM Research)', 'Legacy Software Modernization: A Journey From Non-AI to Generative AI Approaches', 'Feb 22-24 2024', '2024-02-23'),
(50, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'Session Chair,  28th International Conference on Evaluation and Assessment in Software Engineering (EASE), 2024', 'June 18 - June 21 2024 (Salerno, Italy)', '2024-06-19'),
(51, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'Session Chair,  21st IEEE International Conference on Software Architecture (ICSA 2024)', 'June 4-8, 2024 (Hyderabad, India)', '2024-06-04'),
(52, '0036', 'cse', 'Seminar', 'Sridhar Chimalakonda', 'ISO/IEC JTC1/SC7 (Software and Systems Engineering)', 'May 26 - May 31 2024', '2024-05-26'),
(53, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'Co-Chair, Early Research Achievements Track, 32nd IEEE/ACM International Conference on Program Comprehension (ICPC 2024)', 'April 15-16, 2024 (Conference)', '2024-04-15'),
(54, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'Publicity Co-Chair, 21st IEEE International Conference on Software Architecture (ICSA 2024)', 'June 4-8, 2024 (Hyderabad, India)', '2024-06-04'),
(55, '0036', 'cse', 'Symposia', 'Sridhar Chimalakonda', 'Software Engineering Research in India (SERI) - 2024', 'July 19-20 2024, Coimbatore', '2024-07-19'),
(56, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'ISO/IEC SC7 Adhoc Group on AI-Assisted Software Development (AHG9)', 'July 2024', '2024-07-18'),
(57, '0036', 'cse', 'Workshop', 'Sridhar Chimalakonda, Teja, Balaji', '3231AD - A Game Towards Improving C3 (Communication, Collaboration, Computing) and Indian Culture', 'Sep 2024', '2024-09-28'),
(58, '0262', 'cse', 'Symposia', 'Sigma Squad (AI/ML club), Digital Wizards (coding club)', 'Tachyon Hackathon', 'IIT Tirupati', '2024-11-16'),
(59, '0071', 'cse', 'Workshop', 'Jaynarayan Tudu', 'Semiconductor Workshop', 'IIT Tirupati', '2025-03-28'),
(60, '0036', 'cse', 'Conference', 'Sridhar Chimalakonda', 'ACM 18th Innovations in Software Engineering Conference (ISEC) 2025', 'NIT Kurukshetra', '2025-02-22'),
(61, '0036', 'cse', 'Symposia', 'Sridhar Chimalakonda', 'ACM India - Academic Research and Careers for Students (ARCS) 2025', 'Feb 27-28 2025', '2025-02-27'),
(62, '0036', 'cse', 'Symposia', 'Sridhar Chimalakonda', 'Convenor, AI-Assisted Software Development', 'June 9th-June 13th 2025', '2025-06-09'),
(63, '0036', 'cse', 'Seminar', 'Sridhar Chimalakonda', 'Digital Learning Co-Chair with Andrew Begel (CMU), ACM Special Interest Group on Software Engineering', 'July 1 - September 30 2025', '2025-07-01'),
(64, '0036', 'cse', 'Workshop', 'Sridhar Chimalakonda', 'Faculty Sensitization Program of Bureau of Indian Standards', 'August 20 2025', '2025-08-20'),
(65, '0038', 'cse', 'Conference', 'Prof. P. Krishna Reddy', 'Data Science and Advanced Analytics 2026', '06/Oct/2026 - 09/Oct/2026', '2026-10-06');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `type` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `publisher` varchar(255) NOT NULL,
  `author_co-author` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`sno`, `eid`, `dept`, `type`, `title`, `publisher`, `author_co-author`, `date`) VALUES
(1, '0038', 'cse', 'Monograph', 'Chapter 3: Machine learning algorithms, applications, and practices in data science, Pages 81-206', 'Handbook of Statistics, Vol. 43, Pages 2-478, (2020). Principles and Methods for Data Science URL ( https://www.sciencedirect.com/handbook/handbook-of-statistics/vol/43/suppl/C )', 'Kalidas Yeturu', '2020-05-01'),
(2, '0043', 'cse', 'Monograph', 'Chapter 1: Wireless Localization for Smart Indoor Environments Pages: 69', 'Book Title: Internet of Things and Secure Smart Environments: Successes and Pitfalls, by CRC Press ISBN 9780367266394', 'Venkata Ramana Badarla / Ravi Sharma', '2020-08-22'),
(3, '0038', 'cse', 'Monograph', 'Chapter 1: Object-oriented basis of artificial intelligence methodologies', 'Handbook of Statistics, Volume 49 (issn: 0169-7161)', 'Kalidas Yeturu', '2023-07-10'),
(4, '0071', 'cse', 'Book', 'Communications in Computer and Information Science:  VLSI Design and Test', 'Springer', 'Ambika Prasad Shah, Sudeb Dasgupta, Anand D. Darji, Jaynarayan T. Tudu', '2022-07-17');

-- --------------------------------------------------------

--
-- Table structure for table `consultancy_projects`
--

CREATE TABLE `consultancy_projects` (
  `sno` int NOT NULL,
  `eid` varchar(255) NOT NULL,
  `dept` varchar(25) NOT NULL,
  `title` varchar(255) NOT NULL,
  `industry` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `consultancy_projects`
--

INSERT INTO `consultancy_projects` (`sno`, `eid`, `dept`, `title`, `industry`, `amount`, `date`) VALUES
(1, '0038', 'cse', 'Machine learning algorithm design for anomaly detection in multivariate wave patterns', 'Toshiba R&D, India', '11,55,000/-', '2020-05-01'),
(2, '0038', 'cse', 'Disaster Response Dashboard for India', 'Facebook  (Proposed)', '30,00,000/- (Estimated)', '2020-05-01'),
(4, '0038', 'cse', 'A compiler based approach for automatic conversion of python to C++', 'Toshiba R&D', '1391250', '2023-09-01'),
(5, '0038', 'cse', 'Exploration and Benchmarking of code generating LLMs and agents', 'Toshiba India Software Pvt. Ltd.', '577500', '2024-10-01'),
(6, '0134', 'cse', 'Exploration and development of CUDA based framework for optimizing LLM inference.', 'Toshiba Software (India) Pvt. Ltd.', '577500', '2025-01-31');

-- --------------------------------------------------------

--
-- Table structure for table `depthome`
--

CREATE TABLE `depthome` (
  `id` int NOT NULL,
  `dept` varchar(25) NOT NULL,
  `caption` text,
  `about` longtext NOT NULL,
  `hod_name` varchar(255) NOT NULL,
  `hod_employee_id` varchar(15) DEFAULT NULL,
  `hod_designation` varchar(255) NOT NULL,
  `hod_email` varchar(25) NOT NULL,
  `office_phone` varchar(25) NOT NULL,
  `contact_info` text NOT NULL,
  `headerimage` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `designed_and_developed`
--

CREATE TABLE `designed_and_developed` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `details` longtext NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `designed_and_developed`
--

INSERT INTO `designed_and_developed` (`sno`, `eid`, `dept`, `details`, `date`) VALUES
(1, '0036', 'cse', '<p>APIScanner- Towards Automated Detection of Deprecated APIs in Python Libraries</p>\n<p>Video: https://youtu.be/1hy_ugf-iek</p>\n<p>Installation: https://bit.ly/2KXMLkO</p>\n<p>&nbsp;</p>', '2020-11-20'),
(2, '0036', 'cse', '<p>StackEmo- Towards Enhancing User Experience by Augmenting Stack Overflow with Emojis</p>\n<p>Source: https://github.com/AkhilaSriManasa/StackEmo</p>\n<p>Video: https://youtu.be/j8lCtnx2MHg</p>', '2020-11-20'),
(3, '0036', 'cse', '<p>AC<sup>2</sup>- Towards Understanding Architectural Changes in Python Projects</p>\n<p>Source: https://github.com/dheerajrox/AC2&nbsp;&nbsp;</p>\n<p>Video: https://www.youtube.com/watch?v=GNrJfZ0RCVI</p>\n<p>&nbsp;</p>', '2020-11-20'),
(4, '0036', 'cse', '<p><strong><span style=\"font-family: Arial, sans-serif; background-color: #ffffff;\">WAccess - A Web Accessibility Tool based on WCAG 2.1 Guidelines</span></strong></p>\n<p><span style=\"font-family: Arial, sans-serif; background-color: #ffffff;\">WAccess highlights violations of 8 guidelines from WCAG 2.0 and 9 guidelines from WCAG 2.1 and suggests the fix for violations while specifying violating code snippet simultaneously. The tool has detected&nbsp;</span><span style=\"background-color: #ffffff; font-family: Arial, sans-serif;\">11195 violations i</span><span style=\"background-color: #ffffff; font-family: Arial, sans-serif;\">n 118 Indian government websites as part of evaluation.&nbsp;</span></p>', '2021-01-02'),
(5, '0036', 'cse', '<p><span style=\"font-family: Arial, sans-serif; background-color: #ffffff;\">GitQ- Towards Using Badges as Visual Cues for GitHub Projects</span></p>\n<p><span style=\"font-family: Arial, sans-serif; background-color: #ffffff;\">GitQ automatically augments GitHub repositories with badges representing information about source code and project maintenance metrics.&nbsp;</span></p>', '2021-01-10'),
(6, '0036', 'cse', '<p>NoteG: Towards Design and Development of a Computational Notebook for Rapid Game Prototyping</p>\n<p>NoteG is a Jupyter Notebook that helps game developers (especially novices) to quickly prototype role-playing games, with the ability to update game elements during game play in the NoteG environment itself.&nbsp;</p>\n<p>&nbsp;</p>', '2021-01-14'),
(7, '0038', 'cse', '<p style=\"text-align: justify;\"><strong>Annotator - A platform for large scale digital document sub-region annotation and retrieval based on novel concepts of model pooling and workflow micro services</strong></p>\n<p style=\"text-align: justify;\">Document digitization is an active area of research especially involving hand written manuscripts.&nbsp; While the most common use cases involve digital libraries, there are other important applications in the area of electronic health records where handwritten text is predominant in developing worlds. The state of the art approaches are domain specific and scaling across domains is still an open research problem.&nbsp; We have developed a system that enables large scale content annotation and retrieval in a crowd sourced environment where annotations are provided as web services. The platform unifies diverse domain specific character recognition algorithms and human input to provide training data for individual sub-region models.&nbsp; Our system involves learning a pool of models corresponding to diverse sub-regions which simultaneously operate on any given document. Each sub-region model is itself prepared for a continual learning scenario where when new data arrives, the retraining process retains high performance both on the past data as well as on the new incoming data. The algorithm has been evaluated on documents involving diverse text patterns and combinations from data sets of handwritten digits including (1) MNIST digits, (2) E-MNIST alphabet, (3) Kannada, (4) Devanagari (5) Telugu and (6) medical prescriptions.&nbsp; The mean average precision stood above 95% in all the individual data sets as well as combination texts.</p>\n<p><span style=\"text-decoration: underline;\">Service: https://services.iittp.ac.in/annotator</span></p>', '2021-02-04'),
(8, '0038', 'cse', '<p><strong>Signature2Vec - An algorithm for reference frame agnostic vectorization of handwritten signatures</strong></p>\n<p>We report here an algorithm for reference frame agnostic vectorization of sequence of two dimensional coordinates. The algorithm has applications in the domain of cyber security where handwritten signatures are vector embedded. A sequence of two dimensional coordinates are sliced into chunks and averaged coordinates in each chunk projected onto a principal component axis to form a one dimensional vector. The projected points themselves are then scaled horizontally as well as vertically for normalization of size. The state of the art algorithms are deep sequence learning models that either require complex sensors to capture pressure, pen-up or down and noisy curvature based features. Our algorithm just requires positional coordinates which is easy to capture on diverse user interfaces and device form factors. The algorithm is ultra fast compared to other approaches and has achieved accuracies of more than 95% on SVC-2004 data set of handwritten signatures and out performed existing recurrent neural networks based formulations.</p>\n<p><span style=\"text-decoration: underline;\">https://services.iittp.ac.in/signature2vec/auth/login</span></p>', '2021-02-04'),
(9, '0038', 'cse', '<p><strong>Site2Vec: a reference frame invariant algorithm for vector embedding of protein&ndash;ligand binding sites</strong></p>\n<p>Protein&ndash;ligand interactions are one of the fundamental types of molecular interactions in living systems. Ligands are small molecules that interact with protein molecules at specific regions on their surfaces called binding sites. Binding sites would also determine ADMET properties of a drug molecule. Tasks such as assessment of protein functional similarity and detection of side effects of drugs need identification of similar binding sites of disparate proteins across diverse pathways. To this end, methods for computing similarities between binding sites are still evolving and is an active area of research even today. Machine learning methods for similarity assessment require feature descriptors of binding sites. Traditional methods based on hand engineered motifs and atomic configurations are not scalable across several thousands of sites. In this regard, deep neural network algorithms are now deployed which can capture very complex input feature space. However, one fundamental challenge in applying deep learning to structures of binding sites is the input representation and the reference frame. We report here a novel algorithm, Site2Vec, that derives reference frame invariant vector embedding of a protein&ndash;ligand binding site. The method is based on pairwise distances between representative points and chemical compositions in terms of constituent amino acids of a site. The vector embedding serves as a locality sensitive hash function for proximity queries and determining similar sites. The method has been the top performer with more than 95% quality scores in extensive benchmarking studies carried over 10 data sets and against 23 other site comparison methods in the field. The algorithm serves for high throughput processing and has been evaluated for stability with respect to reference frame shifts, coordinate perturbations and residue mutations. We also provide the method as a standalone executable and a web service hosted at (http://services.iittp.ac.in/bioinfo/home).</p>\n<p>Service: <span style=\"text-decoration: underline;\">https://services.iittp.ac.in/site2vec/home</span></p>', '2020-12-01'),
(10, '0038', 'cse', '<p><strong>GeoCov19 - An algorithm and web portal for tracking COVID 19 hot-spots </strong></p>\n<p>Principal Investigator: Dr. Kalidas Yeturu</p>\n<p>In collaboration with Facebook - GeoCov19 Web Service</p>\n<p>Designed and developed GeoCov19 algorithm for monitoring and visualization of movement around red-zone hot-spot areas. The software is released as a service hosted at,</p>\n<p><span style=\"text-decoration: underline;\">&nbsp;http://services.iittp.ac.in/geocov19/iittfb/navigate</span></p>\n<p>The software received public acknowledgement from AP and OR state governments in popular daily newspaper articles The Hindu (https://www.thehindu.com/news/national/andhra-pradesh/andhra-pradesh-ropes-in-facebook-iit-tirupati-for-better-management-of-covid-19/article32053956.ece), The New Indian Express (https://www.newindianexpress.com/states/odisha/2020/may/26/odisha-uses-tirupati-iit-mobility-analysis-to-track-covid-19-infection-2147959.html) and Odisha CMO office (https://twitter.com/cmo_odisha/status/1265164273988317184?lang=en). The service is mentioned in the iit council&rsquo;s research activities here and is operational.</p>\n<p>Students worked on the development: Arnab, Manish, Pavani, Brijesh, Karthik, Vikas, Mithlesh, Nitesh, Krishan Kumar.</p>\n<p>&nbsp;</p>', '2020-04-01'),
(11, '0036', 'cse', '<p><strong>YTCoder</strong></p>\n<p>Towards Turning YouTube into a Development Environment (CSCW 2020 Demo Track)</p>\n<p>Video - <span style=\"text-decoration: underline;\">https://youtu.be/qy4BW1ERwkM</span></p>', '2020-05-01'),
(12, '0036', 'cse', '<p><strong>EmoG</strong></p>\n<p>Towards Emojifying Gmail Conversations (To Appear in 54th HICSS 2021)</p>\n<p>Details - <span style=\"text-decoration: underline;\">https://arxiv.org/abs/2010.06403</span></p>\n<p>Video - <span style=\"text-decoration: underline;\">https://youtu.be/BBiJan3-98g</span></p>', '2020-05-01'),
(13, '0036', 'cse', '<p><strong>G4D</strong></p>\n<p>A treasure hunt game for novice programmers to learn debugging, Smart Learning Environments journal</p>\n<p>Details - <span style=\"text-decoration: underline;\">https://bit.ly/3j5mMTH</span></p>', '2020-05-01'),
(14, '0036', 'cse', '<p><strong>Refactor4Green</strong></p>\n<p>A game for novice programmers to learn code smells (ICSE 2020)&nbsp;</p>\n<p>Video - <span style=\"text-decoration: underline;\">https://www.youtube.com/watch?v=GdmwOvTuabE&amp;t=3s</span></p>', '2020-05-01'),
(15, '0036', 'cse', '<p><strong>SurviveCovid-19</strong></p>\n<p>A Game for Improving Awareness of Social Distancing and Health Measures for Covid-19 Pandemic</p>\n<p>Details - <span style=\"text-decoration: underline;\">https://arxiv.org/abs/2004.09759&nbsp;</span></p>\n<p>SurviveCovid-19 is a pixel-style top-down game for promoting awareness of masks, sanitizers, and social distancing during Covid-19.</p>\n<p>The game was played by thousands of people.</p>', '2020-05-01'),
(16, '0036', 'cse', '<p><strong>Mood of India During Covid-19</strong></p>\n<p>An Interactive Web Portal Based on Emotion Analysis of Twitter Data (CSCW 2020 Demo Track)</p>\n<p>Details - <span style=\"text-decoration: underline;\">https://arxiv.org/abs/2005.02955</span></p>\n<p>The mood of the India portal is an interactive web portal that can be used to understand the emotions of people across India or specific states/cities (based on analysis of over half a million COVID-19 related tweets) on a specific date or date range during Covid-19.</p>\n<p>The portal was used in the states of Rajasthan and Delhi.</p>', '2020-05-01'),
(17, '0036', 'cse', '<p><strong>AiR - An Augmented Reality Application for Visualizing Air Pollution</strong></p>\n<p>Details - <span style=\"text-decoration: underline;\">https://arxiv.org/pdf/2006.02136</span></p>\n<p>AiR, an android application uses augmented reality to visualize air pollution based on pollutants&rsquo; data from the Central Pollution Control Board for 222 stations across India.</p>\n<p>The app has more than 1000 downloads on Google Play Store with a review of 4.5.&nbsp;</p>\n<p>Student Team: Noble, Dheeraj, Akhila</p>', '2020-05-01'),
(18, '0036', 'cse', '<p><strong>SurviveCovid-19++ : A collaborative healthcare game towards educating people about safety measures and vaccination for Covid-19</strong></p>\n<p>A multi-player, collaborative game, that helps in understanding collaborative effort required by people with different professional backgrounds such as Doctors, law enforcers and so on, in controlling the pandemic, while including the aspects of safety measures, administering vaccines and multiple strains of the virus. SurviveCovid-19++ supports four individuals with varied professions - Doctor, Citizen, Sanitation Worker and Law Enforcer. It facilitates Doctors to treat people affected with Covid-19 in the game through medicines, law enforcers to break crowds in the city, Citizens to pick up groceries and sanitation workers to sanitize the localities and kill the virus. It also encourages players of all professions to use masks and sanitizers to prevent themselves from being effected, while delivering their duties, and also requires all the players to work collectively towards collecting vaccine parts in each stage. The current version of the game is desktop-based (Windows) and is just 24MB of size.</p>\n<p><strong>Video:</strong> https://youtu.be/wSIufiWgbjs</p>\n<p><strong>Source Code:</strong> https://github.com/dheerajrox/SurviveCovid19_plus</p>', '2021-04-10'),
(19, '0036', 'cse', '<p><strong>SOCluster- Towards Intent-based Clustering of Stack Overflow Questions using Graph-Based Approach</strong></p>\n<p><strong>Video:</strong>&nbsp;https://www.youtube.com/watch?v=uyn8ie4h3NY</p>\n<p><strong>Source Code:</strong>&nbsp;https://github.com/Liveitabhi/SOCluster</p>', '2021-04-28'),
(20, '0036', 'cse', '<p>COSPEX: A Program Comprehension Tool for NoviceProgrammers</p>\n<p>The core idea of the tool is to leverage static and dynamic code summarization techniques for improving comprehension of source code for novice programmers.&nbsp;</p>\n<p>Tool: https://github.com/Naxs-me/COSPEX</p>\n<p>Video: https://www.youtube.com/watch?v=HfHPaHAkqHQ</p>', '2021-05-19'),
(21, '0038', 'cse', '<p>General Purpose Workflow System - Use case deployed at IITT for HTTA/HTRA processes</p>\n<p>&nbsp;</p>\n<p><strong>Principal Investigator: Dr. Kalidas Yeturu</strong></p>\n<p>Web URL: http://services.iittp.ac.in/workflow</p>', '2021-06-01'),
(22, '0038', 'cse', '<p><span style=\"color: #202124; font-family: \'Google Sans\', Roboto, RobotoDraft, Helvetica, Arial, sans-serif; font-size: 12pt; font-variant-ligatures: no-contextual; background-color: #ffffff;\">CSE/19-20/002/SERB/KALI</span></p>\n<p>CPU: 2 x Intel Xeon Processor</p>\n<p>Motherboard: Asus</p>\n<p>RAM: 128 GB, HDD: 4TB, SSD: 250 GB,</p>\n<p>Monitor: 23\'\' LCD,&nbsp;</p>\n<p>GPU: 4 x Nvidia RTX 2080 Ti 11 GB</p>\n<p>PSU: 1500 W 80 Plus Titanium&nbsp;</p>', '2020-07-07'),
(23, '0038', 'cse', '<p><span style=\"color: #202124; font-family: \'Google Sans\', Roboto, RobotoDraft, Helvetica, Arial, sans-serif; font-size: 12pt; font-variant-ligatures: no-contextual; background-color: #ffffff;\">RB/1920/CSE/001/TOSH/KALI</span></p>\n<p>CPU: Intel Xeon Processor</p>\n<p>Motherboard: Asus X99-E</p>\n<p>RAM: 96 GB, HDD: 4TB, SSD: 250 GB,</p>\n<p>Monitor: 23\'\' LCD,&nbsp;</p>\n<p>GPU: 2 x Nvidia RTX 2080 Ti 11 GB</p>\n<p>PSU: 1500 W 80 Plus Titanium&nbsp;</p>', '2019-09-24'),
(24, '0036', 'cse', '<p><span id=\"docs-internal-guid-1e259842-7fff-f9b5-e3ff-c6bb78949a39\"><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">COBREX: A Tool for Extracting Business Rules from COBOL</span></span></p>\n<p><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">One of the first open source tools that extracts business rules from COBOL code, funded by Exafluence. To </span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\"> Appear In </span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-style: italic; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Proceedings of the 38th IEEE International Conference on Software Maintenance and Evolution (ICSME)</span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">, Cyprus. </span></p>', '2022-08-03'),
(25, '0036', 'cse', '<h1 class=\"section-title\" style=\"box-sizing: border-box; margin-top: 0px; margin-bottom: 0px; line-height: 1.2; font-size: 26px; padding-bottom: 10px; border-bottom: 1px solid #d7d7d7; color: #494d55; font-family: \'Open Sans\', arial, sans-serif; background-color: #f9f9fb;\"><span style=\"font-size: 12pt;\">DBJoules: An Energy Measurement Tool for Database Management Systems</span></h1>\n<p>https://rishalab.github.io/DBJoules/</p>', '2024-05-10');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `type` varchar(255) NOT NULL,
  `details` text NOT NULL,
  `attachment` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `exchange_programme`
--

CREATE TABLE `exchange_programme` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `details` text NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `exchange_programme`
--

INSERT INTO `exchange_programme` (`sno`, `eid`, `dept`, `details`, `date`) VALUES
(1, '0036', 'cse', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">RISHA Lab has an informal collaboration with Dr. Mei Nagappan, University of Waterloo, Canada. Two students Dheeraj Vagavolu and Kowndinya Boyalakunta have done their 3rd year research internship&nbsp; (paid) at University of Waterloo, Canada (Virtual due to Covid-19) and Dheeraj will be joining for MS in University of Waterloo in the next academic year.</span></p>', '2020-05-01');

-- --------------------------------------------------------

--
-- Table structure for table `facilities_equipment`
--

CREATE TABLE `facilities_equipment` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `value` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `facilities_equipment`
--

INSERT INTO `facilities_equipment` (`sno`, `eid`, `dept`, `name`, `value`, `date`) VALUES
(1, '0038', 'cse', 'GPU Workstation (Toshiba Collaboration)', '3,99,700/-', '2020-05-01'),
(2, '0038', 'cse', 'GPU Workstation (DST/SERB/SRG/0001648)', '7,46,025/-', '2020-05-01'),
(4, '0038', 'cse', 'GPU Server (NFIG)', '4,11,700', '2018-02-27'),
(5, '0038', 'cse', 'Nvidia DGX Machine', '15000000', '2023-08-17');

-- --------------------------------------------------------

--
-- Table structure for table `faculty_exchange`
--

CREATE TABLE `faculty_exchange` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `participation_details` text NOT NULL,
  `university_name` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `faculty_exchange`
--

INSERT INTO `faculty_exchange` (`sno`, `eid`, `dept`, `participation_details`, `university_name`, `date`) VALUES
(1, '0038', 'cse', '<p>Dr. Y. Kalidas has participated in the workshop for exploration of collaboration interests followed by Ph.D. student work presentations. This is based on MoU between IITT and Melbourne University.</p>', 'Melbourne University', '2022-07-19');

-- --------------------------------------------------------

--
-- Table structure for table `fellowships`
--

CREATE TABLE `fellowships` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `fellowship_name` varchar(255) NOT NULL,
  `year_of_admission` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `fellowships`
--

INSERT INTO `fellowships` (`sno`, `eid`, `dept`, `fellowship_name`, `year_of_admission`, `date`) VALUES
(1, '0038', 'cse', 'The Institution of Electronics & Telecommunication Engineers (IETE) No. 504040', '2023', '2023-09-11');

-- --------------------------------------------------------

--
-- Table structure for table `honours_awards`
--

CREATE TABLE `honours_awards` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `type` enum('Honor','Award','Recognition') NOT NULL,
  `award_name` varchar(255) NOT NULL,
  `awarded_by` varchar(255) NOT NULL,
  `awarded_for` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `honours_awards`
--

INSERT INTO `honours_awards` (`sno`, `eid`, `dept`, `type`, `award_name`, `awarded_by`, `awarded_for`, `date`) VALUES
(1, '0175', 'cse', 'Award', 'IUPRAI Best Doctoral Dissertation Award - 2018', 'Indian Unit for Pattern Recognition and Artificial Intelligence (IUPRAI)', 'PhD Thesis', '2020-12-19'),
(2, '0038', 'cse', 'Award', 'Best Paper Award', 'CVIP 2020', 'Best Paper Presentation', '2020-12-16'),
(3, '0043', 'cse', 'Recognition', 'Member of an 8-member Working Group', 'Ministry of Education, Govt of India', 'To study the feasibility of Accreditation for IITs', '2021-01-11'),
(4, '0036', 'cse', 'Award', 'ACM-W Scholarship Award $1200', 'To present her work at IEEE ICALT 2020 (Acceptance Rate: 24%) - https://women.acm.org/scholars/acm-w-scholars/vartika-agrahari/', 'Vartika Agrahari, M.Tech student', '2020-07-01'),
(5, '0036', 'cse', 'Award', 'ACM SIGSOFT CAPS Grant/Award', 'ACM SIGSOFT', 'Sridhar Chimalakonda, Akhila Sri Manasa Venigalla, A Eashaan Rao - 150 Euros each to attend and present at ESEC/FSE 2021. Both Akhila and Eashaan also served as student volunteers at ESEC/FSE 2021.', '2021-07-29'),
(6, '0036', 'cse', 'Award', 'Prime Minister Research Fellowship (PMRF)', '', 'A Eashaan Rao (PhD Student)', '2021-10-26'),
(7, '0071', 'cse', 'Award', 'Project Grant', 'Analog Device India (ADI)', 'Project Title:  Reducing Turnaround Time in the Synthesis Process of FPGA based Machine Learning System', '2021-10-27'),
(8, '0038', 'cse', 'Recognition', 'None', 'DTH SWAYAM PRABHA', '\"Machine Learning : Problem Formulation, Algorithms and Applications\" course for DTH Channel', '2022-02-14'),
(9, '0036', 'cse', 'Award', '2022 IBM Academic Award', 'IBM', '', '2022-09-20'),
(10, '0036', 'cse', 'Award', 'Microsoft Research Travel Grant for Shriram Shanbhag (MS Student, Dr. Sridhar Chimalakonda)', 'Microsoft Research', 'Conference Grant for Foundations of Software Engineering 2022 (Core A*)', '2022-09-16'),
(11, '0036', 'cse', 'Award', 'ACM SIGSOFT CAPS Support for ESEC/FSE 2022 for Shriram Shanbhag (MS Scholar, Dr. Sridhar Chimalakonda)', 'ACM SIGSOFT', 'For Conference Support to ESEC/FSE 2022 (Core A*)', '2022-09-17'),
(12, '0036', 'cse', 'Award', 'ACM SIGSOFT CAPS Support for MSR 2023', 'ACM SIGSOFT (Special Interest Group on Software Engineering)', 'Akhila Sri Manasa Venigalla, Shriram Shanbhag', '2023-04-07'),
(13, '0038', 'cse', 'Award', 'Agrithon 2023 runner up prize', 'IITTNiF TIH Cell', 'Proof of concept & demonstration related to smart agriculture', '2023-02-11'),
(14, '0036', 'cse', 'Award', 'IEEE Shri Pralhad P Chhabria Award for Best Outgoing Student.', 'IEEE', 'Debeshee Das', '2023-03-04'),
(15, '0036', 'cse', 'Recognition', 'Chairman, AI-Assisted Software Development Group', 'ISO/IEC JTC1/SC7 (Software & Systems Engineering)', 'Proposal on standards for AI-Assisted Software Development', '2023-06-01'),
(16, '0036', 'cse', 'Award', 'IBM Academic Award', 'IBM', 'Research on software legacy modernization & COBOL', '2023-09-08'),
(17, '0036', 'cse', 'Award', 'Microsoft Research Accelerate Foundation Models Grant 2023 ($20,000 Azure Credit)', 'Microsoft Research', 'Research on mocktail of source code representations', '2023-09-28'),
(18, '0036', 'cse', 'Award', 'Google Research exploreCSR', 'Google Research', 'Explore ways to create a sense of excitement on computing research', '2023-10-11'),
(19, '0036', 'cse', 'Award', 'Award for Inclusion Research', 'Google Research', 'Towards promoting communication, computing and collaboration  skills through game + undergrad research in computing', '2023-10-03'),
(20, '0036', 'cse', 'Recognition', 'ACM India Eminent Speaker', 'ACM India', 'Sridhar Chimalakonda', '2023-10-02'),
(21, '0036', 'cse', 'Award', 'Microsoft Research India Travel Grant', 'Microsoft Research India', 'Jahnavi Kumar, Rajrupa Chattraj to present reserach work at EASE 2024 (INR 200,000 each)', '2024-05-30'),
(22, '0036', 'cse', 'Award', 'Convenor of Ad hoc Group for AI-Assited Software Development (AHG 9)', 'ISO/IEC JTC1/SC7 (Software and Systems Engineering)', 'Investigate and propose potential standards on AI-Assisted Software Development', '2024-07-29'),
(23, '0036', 'cse', 'Award', 'Adjunct Associate Professor', 'David R. Cheriton School of Computer Science, University of Waterloo', 'This is not an award!', '2024-09-01'),
(24, '0036', 'cse', 'Award', 'Best M.S (Research) Thesis Award', 'IIT Tirupati', 'Shriram Shanbhag', '2024-07-21'),
(25, '0036', 'cse', 'Award', 'Steering Committee', 'ACM Innovations in Software Engineering Conference (ISEC)', '', '2025-02-25'),
(26, '0036', 'cse', 'Award', 'Executive Council Member', 'ACM iSOFT', '', '2025-03-01'),
(27, '0036', 'cse', 'Award', 'Digital Learning Co-Chair', 'ACM SIGSOFT', '', '2025-02-01');

-- --------------------------------------------------------

--
-- Table structure for table `journal_editorial_boards`
--

CREATE TABLE `journal_editorial_boards` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `position` enum('Editor','Member') NOT NULL,
  `journal_name` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `journal_editorial_boards`
--

INSERT INTO `journal_editorial_boards` (`sno`, `eid`, `dept`, `position`, `journal_name`, `date`) VALUES
(1, '0043', 'cse', 'Editor', 'Frontiers in the Internet of Things', '2022-09-26'),
(2, '0038', 'cse', 'Member', 'Anusandhan National Research Foundation (Expert reviewer - IRG)', '2025-02-06');

-- --------------------------------------------------------

--
-- Table structure for table `lectures_delivered`
--

CREATE TABLE `lectures_delivered` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `topic` text NOT NULL,
  `institution` varchar(255) NOT NULL,
  `period` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `lectures_delivered`
--

INSERT INTO `lectures_delivered` (`sno`, `eid`, `dept`, `topic`, `institution`, `period`, `date`) VALUES
(4, '0038', 'cse', '<p>Machine Learning Facts and Mythos - IEEE PELS sponsored Virtual workshop on - Machine Learning Applications for Power Engineers.</p>', 'Vellore Institute of Technology', 'Nov 19, 2020', '2020-11-19'),
(2, '0036', 'cse', '<p>&ldquo;What Is Software Engineering Anyway? Reflections on 50 Years of Software Engineering and the Road Ahead!&rdquo; ACM India Eminent Speaker Talk</p>', 'ACM/IEEE/CSI Chennai Chapter', 'Dec 12, 2020', '2020-12-12'),
(3, '0036', 'cse', '<p>&ldquo;What Is Software Engineering Anyway?&nbsp;Reflections on 50 Years of Software Engineering and the Road Ahead!&rdquo; - ACM India Eminent Speaker Talk</p>', 'ACM Student Chapter, Rao Bahadur Y. Mahabaleswarappa Engineering College', 'Dec 19, 2020', '2020-12-19'),
(13, '0175', 'cse', '<p>Fooling Intelligent Machines</p>', 'MVSR Engineering College, Hyderabad', 'January 28, 2021', '2021-01-28'),
(5, '0038', 'cse', '<p>Machine Learning Problem Formulation and Applications - AICTE ATAL sponsored FDP on Machine Learning for Information Retrieval</p>', 'NIT Kurukshetra', 'Nov 05, 2020', '2020-11-05'),
(12, '0057', 'cse', '<p>GPU Computing Module</p>', 'Online Course - HPC Shiksha Program - A National Super Computing Machine Initiative', 'Jan 27th, 2021 - Feb 3rd, 2021', '2021-01-27'),
(6, '0038', 'cse', '<p>Machine Learning Problem Formulation and Applications - TEQIP course on Machine Learning and Artificial Intelligence</p>', 'IIT Indore', 'Dec 29, 2020', '2020-12-29'),
(11, '0043', 'cse', '<p>Connectivity Technolgies for Internet of Things</p>', 'SRM University, Amaravathi, AP', 'Jan 22, 2021', '2021-01-22'),
(7, '0038', 'cse', '<p>Machine Learning Problem Formulation and Applications</p>', 'Institution of Electronics and Telecommunications Engineers Tirupati', 'Dec 09, 2020', '2020-12-09'),
(8, '0043', 'cse', '<p>Networking aspects of Internet of Things</p>', 'JNTU Ananthapuram, Kalikiri Campus', 'Nov 10, 2020', '2020-11-10'),
(9, '0043', 'cse', '<p>Next Generation Networking for Internet of Things</p>', 'JNTU Ananthapuram, Kalikiri Campus', 'Nov 13, 2020', '2020-11-13'),
(10, '0043', 'cse', '<p>Connectivity Technologies for Internet of Things</p>', 'Mahatma Gandhi Institute of Technology Hyderabad', 'Dec 10, 2020', '2020-12-10'),
(14, '0038', 'cse', '<p><span style=\"color: #222222; font-family: Arial, Helvetica, sans-serif; font-size: small; background-color: #ffffff;\"><em>Chief Guest</em> and <em>Resource Person</em>. AICTE- ISTE Sponsored Induction/Refresher Program phase-III on \"Machine Learning for all\"</span></p>', 'KSRM College of Engineering, Kadapa', '03 May 2021', '2021-05-03'),
(15, '0038', 'cse', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Vector Oriented Thinking and Machine Learning Problem Formulation</span></p>', 'STTP Data Science & Learning Systems, NIT Kurukshetra', 'June 29, 2020', '2020-06-29'),
(16, '0038', 'cse', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Vector Oriented Thinking and Machine Learning Problem Formulation</span></p>', 'IETE Tirupati', 'Aug 09, 2020', '2020-08-09'),
(24, '0175', 'cse', '<p>Introduction to Generative Adversarial Networks (GAN)</p>', 'Srinivasa Ramanujan Institute of Technology (SRIT), Ananthapuramu', 'June 22, 2021', '2021-06-22'),
(25, '0175', 'cse', '<p>Tree Based Methods for Machine Learning</p>', 'Srinivasa Ramanujan Institute of Technology (SRIT), Ananthapuramu', 'June 22, 2021', '2021-06-22'),
(26, '0175', 'cse', '<p>An Overview of Unsupervised Learning</p>', 'Srinivasa Ramanujan Institute of Technology (SRIT), Ananthapuramu', 'June 8, 2021', '2021-06-08'),
(18, '0043', 'cse', '<p>Networking Aspects in Internet of Things</p>', 'JNTU Ananthapuram, FDP on Opportunities in Artificial Intelligence and Enabling Technologies for Internet of Things (IoT)', 'Oct 22, 2020', '2020-10-22'),
(20, '0136', 'cse', '<p>Introduction to Reinforcement Learning</p>', 'Rajagiri School of Engineering and Technology, FDP on Artificial Intelligence', 'Oct 22, 2020', '2020-10-22'),
(21, '0036', 'cse', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">What Is Software Engineering Anyway? Reflections on 50 Years of Software Engineering and the Road Ahead!</span></p>', 'ACM India Student Webinar', 'June 2, 2020', '2020-06-02'),
(19, '0043', 'cse', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Information centric networking for IoT</span></p>', 'JNTU Ananthapuram, FDP on Opportunities in Artificial Intelligence and Enabling Technologies for Internet of Things (IoT)', 'Oct 23, 2020', '2020-10-23'),
(22, '0036', 'cse', '<p>&ldquo;What Is Software Engineering Anyway? Reflections on 50 Years of Software Engineering and the Road Ahead!&rdquo; ACM India Eminent Speaker Talk</p>', 'Manav Rachna International Institute of Research & Studies, Haryana', 'April 19 2021', '2021-04-19'),
(23, '0015', 'cse', '<p>Opportunities in Next-Gen Wireless Networks in the Era of IoTs in FDP on Internet of Things and Real Time Applications</p>', 'IIT BHU, Varanasi', 'September 21-25, 2020', '2020-09-21'),
(27, '0175', 'cse', '<p>Interpretable AI: Visualizing CNNs</p>', 'Srinivasa Ramanujan Institute of Technology (SRIT), Ananthapuramu', 'June 10, 2021', '2021-06-10'),
(28, '0175', 'cse', '<p>Introduction to Statistical Learning: Linear and Logistic Regression</p>', 'Srinivasa Ramanujan Institute of Technology (SRIT), Ananthapuramu', 'May 27, 2021', '2021-05-27'),
(29, '0036', 'cse', '<p>&ldquo;What Is Software Engineering Anyway? Reflections on 50 Years of Software Engineering and the Road Ahead!&rdquo;&nbsp;</p>', 'IIT Jodhpur', 'May 7 2021', '2021-05-07'),
(30, '0036', 'cse', '<p>Games for Online Teaching and Learning of Computing Skills</p>', 'Commonwealth of Learning (COL)/Commonwealth Educational Media Centre for Asia (CEMCA)', 'June 11, 2021', '2021-06-11'),
(31, '0036', 'cse', '<p>Role of AI in Software Industry</p>', 'ATAL FDP on AI @ MBMEC Jodhpur', 'July 5 2021', '2021-07-05'),
(35, '0015', 'cse', '<p>Introduction to Blockchain Technology</p>', 'Gyalpozhing College of Information Technology  Royal University of Bhutan.', 'Oct 26, 2021', '2021-10-29'),
(32, '0036', 'cse', '<p>&ldquo;What Is Software Engineering Anyway? Reflections on 50 Years of Software Engineering and the Road Ahead!&rdquo; - ACM India Eminent Speaker Talk</p>', 'OIST ACM Student Chapter, Bhopal', 'Aug 28 2021', '2021-08-28'),
(34, '0036', 'cse', '<p>What Is Software Engineering Anyway?</p>', 'Sri Padamavathi Mahila Vishwa Vidyalayam', 'Oct 8 2021', '2021-10-08'),
(33, '0036', 'cse', '<p>A Mocktail of Source Code Representations</p>', 'Robert Bosch R&D', 'Aug 18 2021', '2021-08-18'),
(36, '0043', 'cse', '<p>Emerging Technolgies for Internet of Things: FDP on IoT and ML</p>', 'JNTU Ananthapuram', 'Dec 08, 2021', '2021-12-08'),
(37, '0043', 'cse', '<p>Basic Building Blocks of Networking in IoT: FDP on Embedded Systems, IoT, Pervasive Computing</p>', 'Talla Padmavathi College of Engineering, Warangal', 'Dec 08, 2021', '2021-12-08'),
(38, '0038', 'cse', '<p>Orientation lecture for Artificial Intelligence and Machine Learning</p>', 'Sri Venkateswara College of Engineering (SVCE), Tirupati', 'Dec 22, 2021', '2021-12-22'),
(39, '0038', 'cse', '<p>Role of computer vision in digitization of Telugu texts</p>', 'Sri Padmavathi Mahila Vishva Vidyalaya', 'Nov 16, 2021', '2020-11-16'),
(40, '0057', 'cse', '<p>Joy of Programming</p>', 'Sree Rama Engineering College, Tirupati', 'Feb 10th 2022', '2022-02-10'),
(41, '0057', 'cse', '<p>Operating System Services Session - FDP on Computer System Design</p>', 'Online Event from IIT Tirupati', '7th Jan 2022', '2022-01-07'),
(42, '0038', 'cse', '<p>CRE College - Inaugural of Association of Computer Science and Engineering (Chief guest lecture)</p>', 'Chadalawada Ramanamma Engineering College', 'Apr 13, 2022', '2022-04-13'),
(43, '0071', 'cse', '<p>Hardware Accelerator For AI and ML</p>', 'CMR Institute, Hyderabad', 'April', '2022-04-12'),
(44, '0015', 'cse', '<p>The Science Behind Reinforcement Learning</p>', 'Saveetha Engineering College, Chennai', 'Keynote Talk: 1 Day', '2022-05-25'),
(45, '0015', 'cse', '<p>One day workshop in \"Machine Learning concepts in RL\" - Gave 4 lecture sessions on various machine learning theoretical concepts related to reinforcement learning.</p>', 'Department of CSE, Saveetha Engineering College, Chennai, TN.', 'One day workshop on 25th June 2022: 2 sessions in the morning, and 2 sessions in the afternoon.', '2022-06-25'),
(46, '0015', 'cse', '<p>Understanding Optimization Techniques of ML: Through the Lens of ODE</p>', 'Vellore Institute of Technology, Chennai, Tamil Nadu', 'August 19, 2022', '2022-08-22'),
(47, '0015', 'cse', '<p>Reinforcement Learning in Networking</p>', 'Sri Indu College of Engineering and Technology, Hyderabad', 'Guest Lecture: September 21, 2022', '2022-09-21'),
(48, '0015', 'cse', '<p>One-Day Hands-on Workshop on Reinforcement Learning.</p>', 'Sri Sai Ram Engineering College, Chennai', 'Nov 25, 2022', '2022-11-25'),
(49, '0036', 'cse', '<p>Trends in Artificial Intelligence + Software Engineering</p>', 'Sri Rama Engineering College, Tirupati', 'Nov 25 2022', '2022-11-25'),
(50, '0036', 'cse', '<p><strong style=\"color: #222222; font-family: Arial, Helvetica, sans-serif; font-size: small; background-color: #ffffff;\"><span style=\"font-size: 10.5pt; font-family: Verdana, sans-serif; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial;\">The Crossroads of AI for SE and SE for AI&mdash;What\'s Happening and Where Are We Going?</span></strong></p>', 'SVKM Shri Vile Parle Kelavani Mandal (SVKM) Institute of Technology, Dhule', 'Nov 28 2022', '2022-11-28'),
(51, '0043', 'cse', '<p>Grand challenges for a student of Computer Science and Engineering - Chief guest talk during the orientation program</p>', 'Annamacharya Institute of Science and Technology, Tirupati', 'Nov 24, 2022', '2022-11-24'),
(52, '0043', 'cse', '<p>Software Defined Networking: An effective way of networking&nbsp;</p>', 'Sree Rama Engineering College, Tirupati', 'Nov 28, 2022', '2022-11-28'),
(53, '0036', 'cse', '<p>Trends in Artifiical Intelligence and Software Engineering</p>', 'Rajiv Gandhi University Of Knowledge Technologies, RK Valley Idupulapaya', 'Dec 1 2022', '2022-12-01'),
(54, '0071', 'cse', '<p>Dependable AI Accelerator</p>', 'IIT Bombay', '1 hr lecture', '2023-02-06'),
(55, '0015', 'cse', '<p>One-day Workshop on \"Reinforcement Learning Through Multiarmed Bandits\"&nbsp;</p>', 'Dept. of Data Science, Sri Indu College of Engineering and Technology, Ibrahimpatnam- 501510.', 'Feb 23, 2023', '2023-02-23'),
(56, '0015', 'cse', '<p>IEEE WiSSCoN \'23 Conference Keynote talk titled \"Multiarmed Bandits for IoTs and Sensors Networks\"</p>', 'SSN College of Engineering, Chennai', 'Mar 16, 2023', '2023-03-16'),
(57, '0057', 'cse', '<p>Introduction and Trends in Machine Learning, International Conference on Emerging Trends in Engineering &amp; Technology, Science, Management</p>', 'Annamacharya Institute of Technology and Sciences, Tirupati', 'April 4th, 2023', '2023-04-04'),
(58, '0015', 'cse', '<p>Network Security: Protocols and Mechanisms</p>', 'ACM Summer School \'23 on Cybersecurity for Women, SSN College of Engg,,. Chennai', 'June 14, 2023', '2023-06-14'),
(59, '0071', 'cse', '<p>Computer System Design: From Hardware to Software Systems</p>', 'NIT Tirichirapally', '8th Jun 2023', '2023-06-08'),
(60, '0038', 'cse', '<p>Invited Talk on AI in&nbsp;<span style=\"background-color: #ffffff; color: #222222; font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 13.3333px;\">Real Estate &amp; Facility Management</span></p>', 'CRISP 2023 Conclave', '19 May 2023', '2023-05-19'),
(61, '0038', 'cse', '<p>Chief Guest Lecture on AI in \"Data Visualization and Dashboard Creation\"</p>', 'Apollo University, Chittoor', '23 June 2023', '2023-06-23'),
(62, '0038', 'cse', '<p><span style=\"color: #222222; font-family: Arial, Helvetica, sans-serif; font-size: small; background-color: #ffffff;\">Invited talk on AI for \"Applications of IoT to Water Resources Engineering\"</span></p>', 'Sri Venkateswara University College of Engineering, Tirupati', '28 June 2023', '2023-06-28'),
(63, '0038', 'cse', '<p>Invited talk for \"National Conference on AI Block Chain Data science ABCD 2023\"</p>', 'Sri Venkateswara University College of Engineering, Tirupati', '28 June 2023', '2023-06-28'),
(64, '0057', 'cse', '<p><span style=\"color: #222222; font-family: georgia, serif; font-size: large; background-color: #ffffff;\">Multi-core Algorithm for cut vertices in Dynamic Graphs</span></p>', 'IIT Madras', 'July 12th, 2023', '2023-07-12'),
(65, '0043', 'cse', '<p>Network Security Challenges and Mitigation Techniques as part of FDP program on Cyber Security and BlockChain Technology</p>', 'Sri Venkateswara College of Engineering, Tirupati', 'July 22, 2023', '2023-07-22'),
(66, '0043', 'cse', '<p>Chief Guest Address, \"Shaping Tomorrow: Grand Challenges of Computer Science for the Next Decade\", Orientation Program of CSA</p>', 'S. V. College of Engineering, Tirupati', 'Sep 22, 2023', '2023-09-22'),
(67, '0262', 'cse', '<p>Deep Learning Related to Adversarial Signal Processing</p>', 'Audisankara College of Engineering & Technology', 'December 19, 2023', '2023-12-19'),
(68, '0057', 'cse', '<p>Linear Modeling and Federated Learning, ATAL Faculty Devlopment Program on Federated Learning - AI applications.</p>', 'Siddharth Institute of Engineering and Technology, Puttur', '12th Feb 2024 to 17th Feb 2024', '2024-02-12'),
(69, '0038', 'cse', '<p>Computer Vision Algorithms for Augmented Reality</p>', 'Sri Padmavathy Mahila University Tirupati', '27 Feb 2024', '2024-02-27'),
(70, '0038', 'cse', '<p>Seminar on Machine Learning at Association of Computer Engineers, SVUCE</p>', 'Sri Venkateswara University College of Engineering Tirupati', '12 Mar 2024', '2024-03-12'),
(71, '0071', 'cse', '<p>Low-power Testing of Edge SoC</p>', 'MITS Madanapalli', 'March 9th', '2024-03-09'),
(72, '0071', 'cse', '<p>Testing of AI Accelerator</p>', 'IIT Bombay Electrical Engineering', 'June 2024', '2024-07-10'),
(73, '0036', 'cse', '<p><span style=\"font-size: 10pt; font-family: \'Century Gothic\'; font-weight: bold;\">@ The Crossroads of Artificial Intelligence for Software Engineering via LLMs</span></p>', 'Microsoft Research India Academic Summit 2024', 'June 18 2024', '2024-06-18'),
(74, '0036', 'cse', '<p>AI-Assisted Software Engineering - Trends, Challenges and Need for Standards</p>', 'ISO/IEC JTC1/SC7 (Software and Systems Engineering) - Berlin Plenary', 'May 29 2024', '2024-05-29'),
(75, '0038', 'cse', '<p>\"Fundamentals of RNNs and LLMs for problem formulation, solution design and use case applications\"</p>\n<p>presented as a resource person for an FDP titled,</p>\n<p><em>One week National Level Faculty Development Programme on Gen AI: Generative Adversarial Networks 15/July/2024 to 20/July/2024</em></p>', 'Malla Reddy College for Women', '2024/July/17', '2024-07-17'),
(77, '0036', 'cse', '<p><span style=\"color: #4e5e6a; font-family: \'Century Gothic\'; font-size: 13.3333px; font-weight: bold; background-color: #ffffff;\">@ The Crossroads of AI for SE and SE for AI. What\'s Happening and Where Are We Going?</span></p>', 'RV College of Engineering', 'August 22 2024', '2024-08-22'),
(78, '0038', 'cse', '<p><span style=\"color: #222222; font-family: Arial, Helvetica, sans-serif; font-size: small; background-color: #ffffff;\">\"Machine Learning Problem Formulation and Solution Design\" as a resource person for a two hour lecture for their AICTE ATAL FDP ACTIVITY</span></p>', 'SVCE Tirupati', '2024/Oct/25', '2024-10-25'),
(79, '0038', 'cse', '<p>AI Solutions in Healthcare</p>', 'St Joseph University Bangalore', 'Nov 05, 2024', '2024-11-05'),
(80, '0262', 'cse', '<p>[AICTE FDP] Deep Learning</p>', 'SRI VENKATESWARA COLLEGE OF ENGINEERING  (AUTONOMOUS)', '1 Day', '2024-10-25'),
(81, '0036', 'cse', '<p><span style=\"color: #222222; font-family: \'trebuchet ms\', sans-serif; font-size: small; background-color: #ffffff;\">@TheCrossroads&nbsp;</span><span class=\"il\" style=\"color: #222222; font-family: \'trebuchet ms\', sans-serif; font-size: small; background-color: #ffffff;\">of</span><span style=\"color: #222222; font-family: \'trebuchet ms\', sans-serif; font-size: small; background-color: #ffffff;\">&nbsp;AI for SE and SE for AI&mdash;What\'s Happening and Where Are We Going?</span></p>', 'Amrita (Coimbatore)', 'Sep 12 2024', '2024-09-12'),
(82, '0036', 'cse', '<p><span style=\"color: #222222; font-family: \'trebuchet ms\', sans-serif; font-size: small; background-color: #ffffff;\">@TheCrossroads&nbsp;</span><span class=\"il\" style=\"color: #222222; font-family: \'trebuchet ms\', sans-serif; font-size: small; background-color: #ffffff;\">of</span><span style=\"color: #222222; font-family: \'trebuchet ms\', sans-serif; font-size: small; background-color: #ffffff;\">&nbsp;AI for SE and SE for AI&mdash;What\'s Happening and Where Are We Going?</span></p>', 'NIT Trichy', 'Sep 11 2024', '2024-09-11'),
(83, '0036', 'cse', '<p>Careers in Computing - Why AI is (not) the (only) route for Computer Science folks?</p>', 'RGUKT, RK Valley', 'Sep 28 2024', '2024-09-28'),
(84, '0038', 'cse', '<p>AI in Biology Workshop</p>', 'IISc Bangalore', '2025/Jan/16', '2025-01-16'),
(85, '0036', 'cse', '<p>Careers in Computing - Why AI (alone) is not enough in the long-term for a career in computing!</p>', 'NIT Andhra Pradesh', 'Nov 25 2025', '2024-11-25'),
(86, '0036', 'cse', '<p><span style=\"color: #222222; font-family: \'trebuchet ms\', sans-serif; font-size: small; background-color: #ffffff;\">LLMs for Code Tasks Via Security -&nbsp; Current and Future Trends</span></p>', 'NIT Warangal', 'Dec 1st 2024', '2024-12-01'),
(87, '0038', 'cse', '<p>Chief guest lecture at Cynosure 2K25</p>', 'Sri Venkateswara University College of Engineering Tirupati', '27/Mar/2025', '2025-03-27'),
(88, '0038', 'cse', '<p>Anusandhan National Research Foundation - Inclusivity Research Grant -&nbsp; Expert Committee - Reviewed about 100 proposals.</p>', 'ANRF Delhi', '05/Feb/2025 - 08/Feb/2025', '2025-02-05'),
(89, '0071', 'cse', '<p>Next Generation System Level Test</p>', 'IIT Gandhinagar', '4th March 2025', '2025-03-04'),
(90, '0038', 'cse', 'Responsible use of AI in Public Relations', 'Department of Computer Science, Sri Venkateswara University Tirupati', '21/Apr/2025', '2025-04-21'),
(91, '0038', 'cse', 'Computer vision algorithms for processing cultural heritage image sources\n- \"Applications of AI, ML and Quantum Computing in IKS\"', 'National Sanskrit University Tirupati', '22/Apr/2025', '2025-04-22'),
(92, '0136', 'cse', 'Reinforcement Learning', 'RMD Engineering College Chennai', '1', '2025-05-28'),
(93, '0071', 'cse', 'Turing Test: Immitability of  AI Systems', 'IIT Bhubaneswar', '11th June', '2025-06-11'),
(94, '0036', 'cse', 'Generative AI for Software Engineering - Status, Challenges and Opportunities!', 'American Express', 'April 23 2025', '2025-04-23'),
(95, '0036', 'cse', 'Generative AI for Software Engineering - Crisis or Opportunity? (Double-Edged Sword, Wild Jungle, Guardrails)', 'Global Seminar on JTC 1/SC 7 Standards, Thailand National Body of Standards', 'June 10 2025', '2025-06-10'),
(96, '0043', 'cse', 'Mentor for INAE -INFOSYS CEEE Mentorship program', 'IIT Madras', 'June 15 - 27', '2025-07-30'),
(97, '0015', 'cse', 'FDP on AI Agents in Action. Delivered a Lecture on Topic \"LLM Agentic Networks\"', 'KCG College of Technology', 'Jun 24, 2025', '2025-06-24'),
(98, '0015', 'cse', 'INAE CEEE FDP in CSE at IITM. Delivered Two-week Lectures, tutorials, and labs no Operating Systems.', 'CSE, Indian Institute of Technology Madras', 'Jun 16, 2025 to Jun 28, 2025', '2025-06-28'),
(99, '0038', 'cse', 'Evolving Geo-Informatics and Applications - delivered two talks (a) AI & Data Science in Spatial Context; (2) Introduction to Geo-spatial Big Data and Analytics\nVisualizing and Analyzing a Multi-source Data Stack (Big Spatial Data) for a Smart Applications – Case Studies', 'Technology Innovation Hub IITTNiF', '28/Aug/2025 - 01/Aug/2025', '2025-07-28'),
(100, '0036', 'cse', 'Technology for Social Good – Really? Are Standards the Answer?', 'Burea of Indian Standards (World Standards Day Talk)', 'September 25 2025', '2025-09-25'),
(101, '0036', 'cse', 'Is AI the Bad Cop for Software Engineering? - From Uncomfortable Realities to Radical Opportunities', 'The LNM Institute of Information Technology, Jaipur', 'August 22 2025', '2025-08-22'),
(102, '0036', 'cse', 'AI + Software Engineering via Security - Compliance, Regulation or Innovation?', 'LNMIT Jaipur', 'August 24 2025', '2025-08-24'),
(103, '0036', 'cse', 'Is AI the Bad Cop for Software Engineering? - From Uncomfortable Realities to Radical Opportunities', 'TRIDENT ACADEMY OF TECHNOLOGY, Odisha', 'Sep 11 2025', '2025-09-11'),
(104, '0071', 'cse', 'Deep Learning Accelerator Design', 'IIIT Bhubaneswar', 'Sept 26th 2025', '2025-09-26'),
(105, '0071', 'cse', 'Next Generation Computing: AI and Beyond', 'SVCE Tirupati', '3rd Sept 2025', '2025-09-03'),
(106, '0038', 'cse', 'Machine Translation Modern Short Fiction & Poetry - Algorithms', 'Sri Padmavati Mahila Visvavidyalayam Tirupati', '24/Oct/2025 11:00 - 13:00', '2025-10-25'),
(107, '0038', 'cse', 'Generative AI for Teachers - DST CURIE AI Centre SPMV Tirupati', 'Sri Padmavati Mahila Visvavidyalayam Tirupati', '30/Oct/2025 14:30 - 17:00', '2025-10-30'),
(108, '0038', 'cse', 'Artificial Intelligence with Natural Language Processing - Bridging Human and Machine Communication', 'Malla Reddy College for Women', '01/Nov/2025', '2025-11-01');

-- --------------------------------------------------------

--
-- Table structure for table `others`
--

CREATE TABLE `others` (
  `id` int NOT NULL,
  `eid` varchar(50) NOT NULL,
  `dept` varchar(50) NOT NULL,
  `other_information` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `patents_awarded`
--

CREATE TABLE `patents_awarded` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `details` text NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `patents_awarded`
--

INSERT INTO `patents_awarded` (`sno`, `eid`, `dept`, `details`, `date`) VALUES
(1, '0038', 'cse', '<p><strong>US11146758B1 </strong>Controlling a route based on priority levels associated with delivery action or surveillance action</p>\n<p>Inventors:&nbsp;<strong>Kalidas Yeturu</strong>&nbsp;and Howard Lee Huddleston, JR.</p>', '2021-10-12'),
(2, '0038', 'cse', '<p><strong>US10108695</strong> Multi-level clustering for associating semantic classifiers with content regions</p>\n<p><strong>Kalidas Yeturu</strong>, Anaiappan Govindan, Santhoshkumar Manikandasadanam Kalidasa Vari</p>', '2018-10-23'),
(3, '0038', 'cse', '<p><strong>US10313638</strong> Image creation using geo-fence data</p>\n<p><strong>Kalidas Yeturu</strong> and Howard Lee Huddleston</p>', '2019-06-04'),
(4, '0038', 'cse', '<p><strong>US10074200</strong> Generation of imagery from descriptive text</p>\n<p><strong>Kalidas Yeturu</strong></p>', '2018-09-11'),
(5, '0038', 'cse', '<p><strong>US10322801</strong> Unmanned aerial vehicle based surveillance as a service</p>\n<p><strong>Kalidas Yeturu</strong></p>', '2019-06-18'),
(6, '0038', 'cse', '<p><strong>US10916333</strong> Artificial intelligence system for enhancing data sets used for training machine learning-based classifiers</p>\n<p><strong>Kalidas Yeturu</strong></p>', '2021-02-09'),
(7, '0038', 'cse', '<p><strong>US10789410</strong> Identification of source languages for terms</p>\n<p>Nilesh Mahadeo Sah Sriraghavendra Ramaswamy, Gururaj Narayanan, <strong>Kalidas Yeturu</strong></p>', '2020-09-29');

-- --------------------------------------------------------

--
-- Table structure for table `patents_filed`
--

CREATE TABLE `patents_filed` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `details` text NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `patents_filed`
--

INSERT INTO `patents_filed` (`sno`, `eid`, `dept`, `details`, `date`) VALUES
(1, '0038', 'cse', '<p><strong>US10108695</strong> Multi-level clustering for associating semantic classifiers with content regions</p>\n<p>&nbsp;</p>\n<p><strong>Kalidas Yeturu</strong>, Anaiappan Govindan, Santhoshkumar Manikandasadanam Kalidasa Varier</p>', '2018-10-23'),
(2, '0038', 'cse', '<p><strong>US10313638</strong> Image creation using geo-fence data</p>\n<p><strong>Kalidas Yeturu</strong>, Howard Lee Huddleston</p>', '2019-06-04'),
(3, '0038', 'cse', '<p><strong>US10074200</strong> Generation of imagery from descriptive text</p>\n<p><strong>Kalidas Yeturu</strong></p>\n<p>2018/9/11</p>', '2018-09-11'),
(4, '0038', 'cse', '<p><strong>US10322801</strong> Unmanned aerial vehicle based surveillance as a service</p>\n<p><strong>Kalidas Yeturu</strong></p>\n<p>2019/6/18</p>\n<p>&nbsp;</p>', '2019-06-18'),
(5, '0038', 'cse', '<p><strong>US10916333</strong> Artificial intelligence system for enhancing data sets used for training machine learning-based classifiers</p>\n<p><strong>Kalidas Yeturu</strong></p>\n<p>2021/2/9</p>', '2021-02-09'),
(6, '0038', 'cse', '<p><strong>US10789410</strong> Identification of source languages for terms</p>\n<p>Nilesh Mahadeo Sah Sriraghavendra Ramaswamy, Gururaj Narayanan, <strong>Kalidas Yeturu</strong></p>\n<p>2020/9/29</p>\n<p>&nbsp;</p>', '2020-09-29'),
(7, '0038', 'cse', '<p><span style=\"font-size: 14pt; font-family: \'Times New Roman\'; font-variant-numeric: normal; font-variant-east-asian: normal;\">Primary Inventor: Yeturu Kalidas</span></p>\n<p><span style=\"font-size: 14pt; font-family: \'Times New Roman\'; font-variant-numeric: normal; font-variant-east-asian: normal;\">Method and System for real-time annotation and training of sub-region models in scanned documents</span></p>\n<p><span style=\"font-size: 14pt; font-family: \'Times New Roman\'; font-variant-numeric: normal; font-variant-east-asian: normal;\">202241058437/IIT Tirupati</span></p>\n<p>&nbsp;</p>\n<p><span style=\"font-size: 14pt; font-family: \'Times New Roman\'; font-variant-numeric: normal; font-variant-east-asian: normal;\">Date of filing: <strong>12/Oct/2022</strong></span></p>', '2022-10-12'),
(8, '0038', 'cse', '<p>[Primary and sole inventor: <strong>Kalidas Y</strong>]</p>\n<p>Method of vectorization and verification of handwritten signatures on touch sensitive hardware (Application number: <em>202341044775</em>)</p>', '2023-07-04'),
(10, '0036', 'cse', '<div style=\"background-color: #ffffff; margin: 0px; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt;\"><strong>DBJOULES- A System and method for measuring energy consumption of database management systems</strong></div>', '2024-06-15'),
(11, '0036', 'cse', '<p>System and Method for Generating Natural Language Summary of Source Code Using Federated Language Model</p>', '2024-06-15'),
(12, '0038', 'cse', '<p><strong>TEMP/E-1/67403/2024-CHE</strong> A VISUAL ACTIVITY MONITORING DEVICE ANDSYSTEM FOR SURVEILLANCE BASED ON PRIVACYPRESERVING TRANSFORMATION (Inventor: <strong><em>Dr. Yeturu Kalidas</em></strong>)</p>', '2024-07-31'),
(13, '0038', 'cse', '<p><strong>TEMP/E-1/67380/2024-CHE</strong></p>\n<p>MEDICAL ASSISTANCE DEVICE AND SYSTEMFOR REAL-TIME VISUAL INSPECTION AND DATAINTEGRATION (Inventor: <strong><em>Dr. Yeturu Kalidas</em></strong>).</p>', '2024-07-31'),
(14, '0038', 'cse', '<p><span id=\"docs-internal-guid-c003cc63-7fff-80a8-86d7-4f85a8f88364\"><span style=\"font-size: 12pt; font-family: \'Times New Roman\', serif; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-variant-position: normal; vertical-align: baseline; white-space-collapse: preserve;\">Real-time video-stream based dynamically configurable person specific models for group attendance</span></span></p>\n<p>PI: Yeturu Kalidas</p>\n<p>Filing number:&nbsp;<span style=\"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 16px;\">202441068755</span></p>\n<p><span style=\"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 16px;\">Date of confirmation from Saturo Global: 12/Sep/2024</span></p>', '2024-09-04'),
(15, '0038', 'cse', '<p><strong>202441070642</strong> HIGHLY CUSTOMIZABLE METHOD FOR PROCESSING HANDWRITTEN AND PRINTED PATTERNS FOR ELECTRONIC HEALTH RECORD</p>\n<p>PI: Yeturu Kalidas</p>', '2024-09-18'),
(16, '0038', 'cse', '<p><strong>202441094925</strong> - METHOD FOR LOCATION-BASED PARTIAL IMAGE RETRIEVAL TO ENHANCE INDOOR POSITIONING IN VISUAL ASSISTANT SYSTEMS</p>\n<p>Inventor: Dr. Yeturu Kalidas</p>', '2024-12-04'),
(17, '0038', 'cse', '202541040656 - A PROCESS FOR FEDERATED ACTION RECOGNITION USING VISION-LANGUAGE AND SPATIOTEMPORAL MULTIMODAL EMBEDDINGS (Inventors: Dr. Y. Kalidas and Ms. Aditi Palit)', '2025-04-28'),
(18, '00276', 'cse', 'testing purpose', '2025-11-04'),
(19, '00276', 'cse', 'Another Testing', '2025-11-02');

-- --------------------------------------------------------

--
-- Table structure for table `project_proposals`
--

CREATE TABLE `project_proposals` (
  `id` int NOT NULL,
  `eid` varchar(50) NOT NULL,
  `dept` varchar(50) NOT NULL,
  `project_title` varchar(255) NOT NULL,
  `pi` varchar(255) NOT NULL,
  `co_pi` varchar(255) DEFAULT NULL,
  `submission_date` date NOT NULL,
  `budget` decimal(15,2) NOT NULL,
  `funding_agency` enum('DST','SERB','ANRF','Meity','DoT','Others') NOT NULL,
  `others` varchar(255) NOT NULL,
  `brief_abstract` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `publications`
--

CREATE TABLE `publications` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `type` enum('National Journal','International Journal','National Conference','International Conference') NOT NULL,
  `details` text NOT NULL,
  `affliated_to_iit_tirupati` tinyint(1) NOT NULL DEFAULT '1',
  `publication_date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `publications`
--

INSERT INTO `publications` (`sno`, `eid`, `dept`, `type`, `details`, `affliated_to_iit_tirupati`, `publication_date`) VALUES
(5, '0057', 'cse', 'International Conference', '<p><span style=\"font-size: 12pt;\"><span style=\"font-family: Arial; font-variant-ligatures: normal; font-variant-east-asian: normal; font-variant-position: normal; vertical-align: baseline; white-space: pre-wrap;\">Chirayu Anant Haryan,&nbsp;</span><span style=\"font-family: Arial; font-variant-ligatures: normal; font-variant-east-asian: normal; font-variant-position: normal; vertical-align: baseline; white-space: pre-wrap;\"><strong>G. Ramakrishna</strong>, Rupesh Nasre and Allam Dinesh Reddy, \"A GPU Algorithm for Earliest Arrival Time Problem in Public Transport Networks\"</span></span>,<span style=\"font-family: \'Helvetica Neue\';\">IEEE 27th International Conference on High Performance Computing, Data, and Analytics (HiPC), pp: 171-180, December 2020.</span></p>', 1, '2020-12-17'),
(2, '0175', 'cse', 'International Journal', '<p>Tsuchihashi, N., Wada, R., Ozaki, M., Inoue, T., <strong>Mopuri, Konda Reddy</strong>, Bilen, H., Nishiyama T., Fujita K., Kusanagi, K. \"Early Stuck Pipe Sign Detection with Depth-Domain 3D Convolutional Neural Network Using Actual Drilling Data\". Society of Petroleum Engineers. Dec. 2020,&nbsp; doi:10.2118/204462-PA</p>', 0, '2020-12-01'),
(3, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\"><strong>Sridhar Chimalakonda</strong> and Akhila Sri Manasa Venigalla. \"Software documentation and augmented reality: love or arranged marriage?.\" In </span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Proceedings of the 28th ACM Joint Meeting on European Software Engineering Conference and Symposium on the Foundations of Software Engineering</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, pp. 1529-1532, November 2020.</span></p>', 1, '2020-11-06'),
(4, '0036', 'cse', 'International Journal', '<p><span style=\"color: #000000;\"><span class=\"author\" style=\"box-sizing: border-box; font-family: \'Open Sans\', sans-serif; font-size: 14px; background-color: #ffffff;\">Marimuthu C, <strong>Sridhar Chimalakonda </strong>and Chandrasekaran K, \"How do open source app developers perceive API changes related to Android battery optimization? An empirical study\", Journal of Software: Practice and Experience, p. 1-20, Nov. 2020, doi</span><span style=\"background-color: #ffffff; font-family: \'Open Sans\', sans-serif; font-size: 14px;\">: https://doi.org/10.1002/spe.2928</span></span></p>', 1, '2020-11-08'),
(8, '0175', 'cse', 'International Conference', '<p>Gaurav Kumar Nayak, <strong>Konda Reddy Mopuri</strong>, and Anirban Chakraborty, \"Effectiveness of Arbitrary Transfer Sets for Data-free Knowledge Distillation\", In Proceedings of the IEEE/CVF Winter Conference on Applications of Computer Vision (WACV) (pp. 1430-1438).</p>', 1, '2021-01-06'),
(9, '0175', 'cse', 'International Conference', '<p>Bo Zhao, <strong>Konda Reddy Mopuri</strong>, and Hakan Bilen, \"Dataset Condensation with Gradient Matching\" In proceedings of the International Conference on Learning Represenatations (ICLR), 2021.</p>', 0, '2021-05-03'),
(10, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Sridhar&nbsp;</span><span style=\"background-color: #ffffff; color: #222222; font-family: Arial, sans-serif; font-size: 13px;\">Chimalakonda</span> <span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">and Kesav V. Nori. \"A patterns based approach for the design of educational technologies.\" </span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Interactive Learning Environments</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\"> (2021): 1-20, Feb 2021,&nbsp;</span><span style=\"color: #222222; font-family: Arial, sans-serif;\"><span style=\"font-size: 13px;\">DOI: 10.1080/10494820.2021.1875000</span></span></p>', 1, '2021-02-23'),
(11, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Akhila Sri Manasa Venigalla and&nbsp;</span><strong style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px;\">Sridhar Chimalakonda</strong><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">. \"<span class=\"il\" style=\"font-size: small; font-family: \'trebuchet ms\', sans-serif;\">EmoG</span><span style=\"font-size: small; font-family: \'trebuchet ms\', sans-serif;\">- Towards Emojifying Gmail Conversations</span>.\" </span><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\"><span style=\"font-size: small; font-family: \'trebuchet ms\', sans-serif;\">In&nbsp;</span><em style=\"font-size: small; font-family: \'trebuchet ms\', sans-serif;\">Proceedings of the 54th Hawaii International Conference on System Sciences. 2021</em>, January 2021.</span></p>', 1, '2021-01-05'),
(21, '0043', 'cse', 'International Journal', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Pradumn Kumar Pandey and <strong>Venkataramana Badarla</strong>, &ldquo;Small-World Regular Networks for Communication&rdquo;, IEEE Transactions on Circuits and Systems II: Express Briefs, vol. 67, no. 8, pp. 1409-1413, Aug. 2020, doi: 10.1109/TCSII.2019.2940293</span></p>', 1, '2020-08-01'),
(6, '0038', 'cse', 'International Journal', '<p>Arnab Bhadra and <strong>Kalidas Yeturu</strong>, \"Site2Vec: a reference frame invariant algorithm for vector embedding of protein&ndash;ligand binding sites\", Machine Learning Science and Technology, vol. 2, no. 1, Dec. 2020, doi: 10.1088/2632-2153/abad88.</p>', 1, '2020-12-01'),
(7, '0038', 'cse', 'International Conference', '<p><span style=\"font-family: \'times new roman\', times, serif; font-size: 12pt;\"><span style=\"background-color: #ffffff;\">Komuravelli Prashanth, <strong>Kalidas Yeturu</strong>, Jay Rathod, Sai Prem Kumar Ayyagari, Aakash Deep, \"</span><span style=\"background-color: #ffffff;\">An algorithm for semantic vectorization of videoscenes - Applications to Retrieval and Anomalydetection</span><span style=\"background-color: #ffffff;\">\", 5th IAPR International Conference on Computer Vision and Image Processing (CVIP) 2020.</span></span></p>', 1, '2020-12-06'),
(12, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Vartika Agrahari and <strong>Sridhar Chimalakonda</strong>. \"<span style=\"color: #000000; font-family: \'trebuchet ms\', sans-serif; font-size: small;\">What\'s inside Unreal Engine? - A Curious Gaze!</span>\" </span><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">In&nbsp;<em>Proceedings of the 14th Innovations in Software Engineering Conference on Formerly known as India Software Engineering Conference</em>, Febraury 2021.</span></p>', 1, '2021-02-25'),
(13, '0038', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-20981fbf-7fff-2c7a-33a2-9e9637edb6fb\"><span style=\"font-size: 11pt; font-family: Arial; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Suri Bhasker Sri Harsha and <strong>Yeturu Kalidas</strong>,\" Implementation of Genetic Pseudo Rehearsal \", Third workshop on Reproducible Research in Pattern Recognition (2020), Jan. 2021.</span></span></p>', 1, '2021-01-11'),
(14, '0038', 'cse', 'International Journal', '<p><span id=\"docs-internal-guid-99f30392-7fff-ea35-aef0-11329012f0e9\"><span style=\"font-size: 11pt; font-family: Arial; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Suri Bhasker Sri Harsha and <strong>Yeturu Kalidas</strong>, \"Pseudo Rehearsal using non photo-realistic images\", Proceedings of International Conference on Pattern Recognition, 4797-4804, Jan. 2021.</span></span></p>', 1, '2021-01-10'),
(15, '0043', 'cse', 'International Journal', '<p>Bhaskara S. Egala, Ashok K. Pradhan, Venkataramana Badarla, and Saraju P. Mohanty, \"Fortified-Chain: A Blockchain Based Framework for Security and Privacy Assured Internet of Medical Things with Effective Access Control\", IEEE Internet of Things Journal (accepted), February 2021.</p>', 1, '2021-02-17'),
(16, '0134', 'cse', 'International Conference', '<p>Maciej Besta<strong>*</strong>, <strong>Raghavendra Kanakagiri*</strong>, Harun Mustafa, Mikhail Karasikov, Gunnar R&auml;tsch, Torsten Hoefler, Edgar Solomonik, \"Communication-Efficient Jaccard Similarity for High-Performance Distributed Genome Comparisons\" (*Equal contribution) in IEEE International Parallel &amp; Distributed Processing Symposium (IPDPS), May 2020.</p>', 1, '2020-05-18'),
(17, '0134', 'cse', 'International Conference', '<p>Joe Augustine, <strong>Raghavendra Kanakagiri</strong>, John Jose, Madhu Mutyam, \"Router Buffer Caching for Managing Shared Cache Blocks in Tiled Multi-Core Processors\" in IEEE International Conference on Computer Design (ICCD), October 2020</p>', 1, '2020-10-24'),
(18, '0134', 'cse', 'International Conference', '<p><strong>Raghavendra Kanakagiri</strong>, Tim Baer, and Edgar Solomonik \"Distributed Sparse Tensor Algebra Kernels and Their Applications\", SIAM Conference on Computational Science and Engineering (CSE21) (Minisymposium: Graph Algorithms Enabling CSE at the Exascale), March 2021.</p>', 1, '2021-03-04'),
(19, '0134', 'cse', 'International Conference', '<p>Qi Li, Eric Bohm, <strong>Raghavendra Kanakagiri</strong>, Glenn J. Maryna, \"Projector Augmented Wave-based Kohn-Sham density functional theory in OpenAtom with N^2log N scaling\". 18th Annual Workshop on Charm++ and its Applications, October 2020.</p>', 1, '2020-10-20'),
(22, '0043', 'cse', 'International Journal', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Ravi Sharma, <strong>Venkataramana Badarla</strong> and Vinay Sharma, &ldquo;PCOC: A Fast Sensor-Device Line of Sight Detection Algorithm for Point Cloud Representations of Indoor Environments&rdquo;, <em>IEEE Communications Letters,</em> vol. 24, no. 6, pp. 1258-1261, June 2020, doi: 10.1109/LCOMM.2020.2981058</span></p>', 1, '2020-06-01'),
(23, '0043', 'cse', 'International Journal', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Dipti Trivedi, <strong>Venkataramana Badarla</strong>, &ldquo;Occupancy Detection Systems for Indoor Environments: A survey of approaches and methods&rdquo;, <em>SAGE Indoor and Built Environment Journal</em>, vol. 29, no. 8, pp. 1053-1069, October 2020,&nbsp; doi: 10.1177/1420326X19875621</span></p>', 1, '2020-10-01'),
(24, '0036', 'cse', 'International Journal', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Marimuthu, C., Chandrasekaran, K., &amp; <strong>Chimalakonda, S.</strong>, &ldquo;Energy Diagnosis of Android Applications: A Thematic Taxonomy and Survey&rdquo;,&nbsp; <em>ACM Computing Surveys</em>, vol. 53, no. 6, September 2020</span></p>', 1, '2020-09-06'),
(25, '0036', 'cse', 'International Journal', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Venigalla, A. S. M., &amp; <strong>Chimalakonda, S</strong>., &ldquo;DynamiQue&ndash;a technical intervention to augment static textbook with dynamic Q&amp;A&rdquo;, <em>Interactive Learning Environments</em>, 1-15, April 2020</span></p>', 1, '2020-04-15'),
(26, '0036', 'cse', 'International Journal', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Venigalla, A. S. M., &amp; <strong>Chimalakonda, S</strong>., &ldquo;G4D-a treasure hunt game for novice programmers to learn debugging&rdquo;, <em>Smart Learning Environments</em>, vol. 7, Article no. 21, pp. 1-21, August 2020</span></p>', 1, '2020-08-01'),
(27, '0036', 'cse', 'International Journal', '<p><strong><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Chimalakonda, S</span></strong><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">., &amp; Nori, K. V., &ldquo;An ontology based modeling framework for design of educational technologies&rdquo;, <em>Smart Learning Environments</em>, vol. 7, Article no. 28, pp. 1-24., October 2020</span></p>', 1, '2020-10-01'),
(28, '0036', 'cse', 'International Conference', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Mishra, V., Reddy S.K., &amp; <strong>Chimalakonda, S</strong><span style=\"background: white; mso-highlight: white;\">., </span>&ldquo;<span style=\"background: white; mso-highlight: white;\">Is there a Correlation Between Code Comments and Issues? - An Exploratory Study&rdquo;, in Proc. of <em>The 35th ACM/SIGAPP Symposium On Applied Computing</em>, Brno, Czech Republic, March 30-April 3, 2020</span></span></p>', 1, '2020-04-03'),
(29, '0036', 'cse', 'International Conference', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Rao, A. E., &amp; <strong>Chimalakonda, S</strong>., &ldquo;An Exploratory Study Towards Understanding Lambda Expressions in Python&rdquo;, In <em>Proceedings of the Evaluation and Assessment in Software Engineering</em>, Trondheim, Norway, pp. 318-323, April 15-17, 2020</span></p>', 1, '2020-04-15'),
(30, '0036', 'cse', 'International Conference', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Agrahari, V., &amp; <strong>Chimalakonda, S</strong>., &ldquo;Refactor4Green: a game for novice programmers to learn code smells&rdquo;, In <em>Proceedings of the ACM/IEEE 42nd International Conference on Software Engineering: Companion Proceedings</em>, Seoul, South Korea, pp. 324-325,&nbsp; July 6-11, 2020</span></p>', 1, '2020-07-06'),
(31, '0036', 'cse', 'International Conference', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Agrahari, V., &amp; <strong>Chimalakonda, S</strong>., &ldquo;AST [AR]&ndash;Towards Using Augmented Reality and Abstract Syntax Trees for Teaching Data Structures To Novice Programmers&rdquo;, In <em>Proceedings of the 2020 IEEE 20th International Conference on Advanced Learning Technologies (ICALT) </em>&nbsp;IEEE, Tartu, Estonia, pp. 311-315,&nbsp; July 6-9, 2020</span></p>', 1, '2020-07-06'),
(32, '0036', 'cse', 'International Conference', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Agrahari, V., &amp; <strong>Chimalakonda, S</strong>., &ldquo;L</span><sup><span style=\"font-size: 13.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">2</span></sup><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">-A Mini Game for Learning Indian Language Vocabulary&rdquo;, In <em>Proceedings of the 2020 IEEE 20th International Conference on Advanced Learning Technologies (ICALT)</em> IEEE, Tartu, Estonia, pp. 233-235, July 6-9, 2020</span></p>', 1, '2020-07-06'),
(33, '0036', 'cse', 'International Conference', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Agrahari, V., &amp; <strong>Chimalakonda, S</strong>., &ldquo;SupportArr: A Plugin to Comprehend Arrays for Novice Programmers&rdquo;, In <em>Proceedings of the 2020 IEEE 20th International Conference on Advanced Learning Technologies (ICALT)</em> IEEE, Tartu, Estonia, pp. pp. 206-207, July 6-9, 2020</span></p>', 1, '2020-07-06'),
(34, '0036', 'cse', 'International Conference', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Mathews, N. S., <strong>Chimalakonda, S</strong>., &amp; Venigalla, A. S. M., &ldquo;YTCoder-Towards Turning YouTube into a Development Environment&rdquo;, in Proc. <em>Conference Companion Publication of the 2020 on Computer Supported Cooperative Work and Social Computing</em>, Virtual (previously Minneapolis, Minnesota, USA), pp. 43-46, October 17-21, 2020</span></p>', 1, '2020-10-17'),
(35, '0036', 'cse', 'International Conference', '<p><span style=\"font-size: 12.0pt; line-height: 115%; font-family: \'Times New Roman\',serif; mso-fareast-font-family: \'Times New Roman\'; background: white; mso-highlight: white; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA;\">Venigalla, A. S. M., <strong>Chimalakonda, S</strong>.,&nbsp; Vagavolu, D., &ldquo;Mood of India During Covid-19 - An Interactive Web Portal Based on Emotion Analysis of Twitter Data&rdquo;, in Proc. <em>Conference Companion Publication of the 2020 on Computer Supported Cooperative Work and Social Computing</em>, Virtual (previously Minneapolis, Minnesota, USA), pp. 65-68, October 17-21, 2020</span></p>', 1, '2020-10-17'),
(36, '0057', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-6532e789-7fff-f133-c955-30efcfcc1dca\">Umesh Sandeep Danda</span><span id=\"docs-internal-guid-6532e789-7fff-f133-c955-30efcfcc1dca\">, <strong>G. Ramakrishna</strong>, Jens M. Schmidt, and M. Srikanth, \"On Short Fastest Paths in Temporal Graphs\", &nbsp;International conference and workshop on algorithms and computation (WALCOM), pp. 40-51, March 2021.</span></p>', 1, '2021-03-01'),
(42, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, A. S. M., &amp; Chimalakonda, S. (2021, May). Understanding Emotions of Developer Community Towards Software Documentation. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">2021 IEEE/ACM 43rd International Conference on Software Engineering: Software Engineering in Society (ICSE-SEIS)</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 87-91). IEEE.</span></p>', 1, '2021-05-07'),
(43, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Vadlamani, A., Kalicheti, R., &amp; <strong>Chimalakonda, S.</strong> (2021, May). APIScanner-Towards Automated Detection of Deprecated APIs in Python Libraries. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">2021 IEEE/ACM 43rd International Conference on Software Engineering: Companion Proceedings (ICSE-Companion)</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 5-8). IEEE.</span></p>', 1, '2021-05-07'),
(44, '0036', 'cse', 'International Conference', '<p>D. Vagavolu, V. Agrahari, <strong>S. Chimalakonda</strong> and A. Venigalla, \"GE526: A Dataset of Open-Source Game Engines,\" in <em>2021 IEEE/ACM 18th International Conference on Mining Software Repositories (MSR)</em>, pp. 605-609. doi: 10.1109/MSR52588.2021.00083</p>', 1, '2021-05-17'),
(45, '0175', 'cse', 'International Journal', '<p>Gaurav Kumar Nayak,&nbsp;<strong>Konda Reddy Mopuri</strong>, Saksham Jain, and Anirban Chakraborty, \"Mining Data Impressions from Deep Models as Substitute for the Unavailable Training Data\", IEEE Transacations on Pattern Analysis and Machine Intelligence (TPAMI), 2021.</p>', 1, '2021-08-31'),
(46, '0134', 'cse', 'International Conference', '<p>Maciej Besta,<strong> Raghavendra Kanakagiri</strong>, Grzegorz Kwasniewski, Rachata Ausavarungnirun, Jakub Ber&aacute;nek, Konstantinos Kanellopoulos, Kacper Janda, Zur Vonarburg-Shmaria, Lukas Gianinazzi, Ioana Stefan, Juan G&oacute;mez Luna, Marcin Copik, Lukas Kapp-Schwoerer, Salvatore Di Girolamo, Marek Konieczny, Onur Mutlu, Torsten Hoefler, \"SISA: Set-Centric Instruction Set Architecture for Graph Mining on Processing-in-Memory Systems\", &nbsp;54th IEEE/ACM International Symposium on Microarchitecture.</p>', 1, '2021-10-18'),
(51, '0175', 'cse', 'International Journal', '<p><strong>Konda Reddy Mopuri</strong>, Hakan Bilen, Naoki Tsuchihashi, Ryota Wada, Tomoya Inoue, Kazuya Kusanagi, Tazuru Nishiyama, Hitoshi Tamamura, \"Early sign detection for the stuck pipe scenarios using unsupervised deep learning\", Journal of Petroleum Science and Engineering, Volume 208, Part C, 2022, 109489, ISSN 0920-4105, https://doi.org/10.1016/j.petrol.2021.109489.</p>', 0, '2021-09-25'),
(37, '0036', 'cse', 'International Journal', '<p><strong>Chimalakonda, S.</strong>, and Lee, D. H., \"A family of standards for software and systems product lines\", Elsevier Computer Standards &amp; Interfaces Journal, vol. 78, March 2021,&nbsp; https://doi.org/10.1016/j.csi.2021.103537</p>', 1, '2021-03-13'),
(50, '0175', 'cse', 'International Journal', '<p><span style=\"font-size: 12pt;\"><span style=\"color: #333333; font-family: sans-serif; background-color: #ffffff;\">Gaurav Kumar Nayak, <strong>Konda Reddy Mopuri</strong>, Saksham Jain and Anirban Chakraborty, \"Mining Data Impressions from Deep Models as Substitute for the Unavailable Training Data,\" in </span><em style=\"color: #333333; font-family: sans-serif; background-color: #ffffff;\">IEEE Transactions on Pattern Analysis and Machine Intelligence</em><span style=\"color: #333333; font-family: sans-serif; background-color: #ffffff;\">, doi: 10.1109/TPAMI.2021.3112816.</span></span></p>', 1, '2021-09-16'),
(47, '0036', 'cse', 'International Conference', '<p>Rao, A. Eashaan, Dheeraj Vagavolu, and <strong>Sridhar Chimalakonda</strong>. \"AC&sup2;: towards understanding architectural changes in Python projects.\" In Proceedings of the 29th ACM Joint Meeting on European Software Engineering Conference and Symposium on the Foundations of Software Engineering, pp. 1555-1559. 2021.</p>', 1, '2021-08-20'),
(38, '0043', 'cse', 'International Journal', '<p>Ravi Sharma and <strong>Venkataramana Badarla</strong>, \"A Multi Objective Optimization Tool-Chain for 3D Indoor Beacon Placement Problem\", IEEE Internet of Things Journal, March 2021, DOI: https://doi.org/10.1109/JIOT.2021.3066107</p>', 1, '2021-03-31'),
(40, '0066', 'cse', 'International Conference', '<p><strong>S. Raja</strong> and G. V. Sumukha Bharadwaj, \"On the Hardness of the Determinant: Sum of Regular Set-Multilinear Circuits\",&nbsp; 23rd International Symposium on Fundamentals of Computation Theory (biennial conference series), <strong>Accepted</strong>, June 2021.</p>', 1, '2021-06-29'),
(41, '0036', 'cse', 'International Journal', '<p><span class=\"author\" style=\"box-sizing: border-box; font-family: \'Open Sans\', sans-serif; font-size: 14px; background-color: #ffffff;\">Akhila Sri Manasa Venigalla and <strong>Sridhar Chimalakonda</strong>, \"<span class=\"articleTitle\" style=\"box-sizing: border-box; color: #1c1d1e;\">n the comprehension of application programming interface usability in game engines</span><span style=\"color: #1c1d1e;\">.</span>\", Journal of Software: Practice and Experience, p. 1-17, May. 2021, doi</span><span style=\"background-color: #ffffff; font-family: \'Open Sans\', sans-serif; font-size: 14px;\">: https://doi.org/10.1002/spe.2985</span></p>', 1, '2021-06-13'),
(39, '0175', 'cse', 'International Conference', '<p>Harsh Rangwani, <strong>Konda Reddy Mopuri</strong>, R. Venkatesh Babu, \"Class Balancing GAN with a Classifier in the Loop\", Conference on Uncertainty in Artificial Intelligence (UAI), 2021</p>', 1, '2021-07-27'),
(48, '0036', 'cse', 'International Conference', '<p>Venigalla, Akhila Sri Manasa, and <strong>Sridhar Chimalakonda</strong>. \"StackEmo: towards enhancing user experience by augmenting stack overflow with emojis.\" In Proceedings of the 29th ACM Joint Meeting on European Software Engineering Conference and Symposium on the Foundations of Software Engineering, pp. 1550-1554. 2021.</p>', 1, '2021-08-20'),
(52, '0036', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-f9fa9578-7fff-1b8c-3836-3b0a3e430af3\"><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Mathews, N. S., </span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; color: #222222; background-color: #ffffff; font-weight: bold; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Chimalakonda, S</span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">., &amp; Jain, S. (2021). &ldquo;AiR- An Augmented Reality Application for Visualizing Air Pollution&rdquo;, In <em>Proceedings of IEEE VIS 2021 (</em></span></span><span style=\"color: #222222; font-family: Gill Sans, sans-serif;\"><span style=\"font-size: 13.3333px; white-space: pre-wrap;\"><em>Virtual, 24-29 October 2021</em></span></span><em style=\"color: #222222; font-family: \'Gill Sans\', sans-serif; font-size: 10pt; white-space: pre-wrap;\">)</em><span style=\"background-color: #ffffff; color: #222222; font-family: \'Gill Sans\', sans-serif; font-size: 10pt; white-space: pre-wrap;\">. </span></p>', 1, '2021-10-23'),
(49, '0043', 'cse', 'International Journal', '<p>Bhaskara S. Egala, Ashok K. Pradhan, <strong>Venkataramana Badarla</strong>, and Saraju P. Mohanty, \"iBlock: Intelligent Decentralised Blockchain-based Pandemic Detection and Assisting System\", Springer Journal of Signal Processing Systems, August 2021 (Accepted).</p>', 1, '2021-08-28'),
(53, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, A. S. M.,&nbsp;</span><span style=\"background-color: #ffffff; color: #222222; font-family: Arial, sans-serif; font-size: 13px;\">Vagavolu, D., &amp; </span><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\"><strong>Chimalakonda, S.</strong>, (2021, October).&nbsp;</span><span id=\"docs-internal-guid-0cff292c-7fff-124a-b5db-4ac49c86546d\"><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">SurviveCovid-19++ : A collaborative healthcare game towards educating people about safety measures for Covid-19</span></span><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">. In </span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Conference Companion Publication of the 2021 on Computer Supported Cooperative Work and Social Computing</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp.&nbsp;</span><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\">222-225</span><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">).</span></p>', 1, '2021-10-23'),
(54, '0015', 'cse', 'International Conference', '<p>Rohit Gupta, <strong>V. Mahendran</strong>, and Venkataramana Badarla, \"Optimal Searching of Prefetched DASH Segments in Fog Nodes: A Multi-Armed Bandit Approach\" accepted in ACM Q2SWinet, Alicante, Spain, Nov. 2021.</p>', 1, '2021-11-26'),
(55, '0036', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-f9fa9578-7fff-1b8c-3836-3b0a3e430af3\" style=\"box-sizing: border-box; color: #4e5e6a; font-family: Nunito, sans-serif; font-size: 13px; background-color: #ffffff;\"><span style=\"box-sizing: border-box; font-size: 10pt; font-family: \'Gill Sans\', sans-serif; color: #222222; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\"><em style=\"box-sizing: border-box;\"><span style=\"font-family: Arial, sans-serif; font-size: 13px;\">Vagavolu, D., Swarna, K. C., &amp; <strong>Chimalakonda, S.</strong> (2021). A Mocktail of Source Code Representations. </span><span style=\"font-family: Arial, sans-serif; font-size: 13px;\">In&nbsp;</span><em style=\"font-family: Arial, sans-serif; font-size: 13px;\">2021 36th IEEE/ACM International Conference on Automated Software Engineering (ASE)</em><span style=\"font-family: Arial, sans-serif; font-size: 13px;\">. IEEE. </span>(</em></span></span><span style=\"box-sizing: border-box; font-size: 13px; background-color: #ffffff; color: #222222; font-family: \'Gill Sans\', sans-serif;\"><span style=\"box-sizing: border-box; font-size: 13.3333px; white-space: pre-wrap;\"><em style=\"box-sizing: border-box;\">Virtual, 14-20 November 2021</em></span></span><em style=\"box-sizing: border-box; background-color: #ffffff; color: #222222; font-family: \'Gill Sans\', sans-serif; font-size: 10pt; white-space: pre-wrap;\">)</em><span style=\"box-sizing: border-box; background-color: #ffffff; color: #222222; font-family: \'Gill Sans\', sans-serif; font-size: 10pt; white-space: pre-wrap;\">. </span></p>', 1, '2021-11-14'),
(56, '0071', 'cse', 'International Journal', '<p>Jaynarayan Tudu, Satyadev Ahlawat, Sonali Shukla, and Virendra Singh, `A framework for configurable for joint-scan design-for-test architecture`, Springer Journal of Electronic Testing: Theory and Application (JETTA), 2021</p>', 1, '2021-12-10'),
(61, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Agrahari, V., &amp; <strong>Chimalakonda, S.</strong> (2022, February). A Catalogue of Game-Specific Anti-Patterns. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">15th Innovations in Software Engineering Conference</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 1-10).</span></p>', 1, '2022-02-24'),
(60, '0038', 'cse', 'International Conference', '<p>Manish Kumar Srivastava, Dileep Reddy, Bhargav Kurma and <strong>Kalidas Yeturu</strong>, \"Signature2Vec - An algorithm for reference frame agnostic vectorization of handwritten signatures\", Computer Vision and Image Processing (CVIP) 2021.</p>', 1, '2021-12-03'),
(59, '0038', 'cse', 'International Conference', '<p>Komuravelli Prashanth, Boyalakunta Kowndinya, Chilaka Vijay, Dande Teja, Vidya Rodge, Ramya Velaga, Reena Abasaheb Deshmukh and <strong>Yeturu Kalidas</strong>, \"A platform for large scale auto annotation of scanned documents featuring real-time model building and model pooling\", Computer Vision and Image Processing (CVIP) 2021.</p>', 1, '2021-12-03'),
(62, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, A. S. M., Vagavolu, D., &amp; <strong>Chimalakonda, S.</strong> (2022). SurviveCovid-19-an educational game to facilitate habituation of social distancing and other health measures for covid-19 pandemic.&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">International Journal of Human&ndash;Computer Interaction</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, 1-13.</span></p>', 1, '2022-01-13'),
(63, '0036', 'cse', 'International Conference', '<p>Venigalla, Akhila Sri Manasa, Kowndinya Boyalakuntla, and <strong>Sridhar Chimalakonda</strong>. \"GitQ-Towards Using Badges as Visual Cues for GitHub Projects. \" In Proceedings of the 2022 IEEE/ACM 30th International Conference on Program Comprehension (ICPC), pp. 157-161. IEEE, 2022.</p>\r\n', 1, '2022-05-16'),
(64, '0036', 'cse', 'International Conference', '<p>Gupta, Nakshatra, Ashutosh Rajput, and <strong>Sridhar Chimalakonda</strong>. \"COSPEX: A Program Comprehension Tool for Novice Programmers. \" In Proceedings of the IEEE/ACM 44th International Conference on Software Engineering: Companion Proceedings (ICSE-Companion), pp. 41-45. IEEE, 2022</p>\r\n', 1, '2022-05-22'),
(65, '0036', 'cse', 'International Conference', '<p>Shanbhag, Shriram, <strong>Sridhar Chimalakonda</strong>, Vibhu Saujanya Sharma, and Vikrant Kaulgud. \"Towards a Catalog of Energy Patterns in Deep Learning Development. \" In Proceedings of the International Conference on Evaluation and Assessment in Software Engineering 2022, pp. 150-159. 2022.</p>\r\n', 1, '2022-06-13'),
(66, '0036', 'cse', 'International Conference', '<p>Das, Debeshee, Noble Saji Mathews, and <strong>Sridhar Chimalakonda</strong>. \"Exploring Security Vulnerabilities in Competitive Programming: An Empirical Study.\" In Proceedings of the International Conference on Evaluation and Assessment in Software Engineering 2022, pp. 110-119. 2022.</p>\r\n', 1, '2022-06-13'),
(67, '0036', 'cse', 'International Journal', '<p><span class=\"author\" style=\"box-sizing: border-box; font-family: \'Open Sans\', sans-serif; font-size: 14px; background-color: #ffffff;\">Priya, Shruti, Shubhankar Bhadra, <strong>Sridhar Chimalakonda</strong>, and Akhila Sri Manasa Venigalla., \"<span class=\"articleTitle\" style=\"box-sizing: border-box; color: #1c1d1e;\">ML-Quest: a game for introducing machine learning concepts to K-12 students.</span><span style=\"color: #1c1d1e;\">.</span>\", Interactive Learning Environments, p. 1-16, 9 Jun 2022, doi</span><span style=\"background-color: #ffffff; font-family: \'Open Sans\', sans-serif; font-size: 14px;\">: https://doi.org/10.1080/10494820.2022.2084115</span></p>', 1, '2022-06-09'),
(68, '0057', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-b700aa9d-7fff-46e7-c845-dce4a3d0de96\"><span style=\"font-size: 15pt; font-family: \'Times New Roman\'; font-variant-ligatures: normal; font-variant-east-asian: normal; font-variant-position: normal; vertical-align: baseline; white-space: pre-wrap;\">Chirayu Anant Haryan, G. Ramakrishna, Kishore Kothapalli and Dip Sankar Banerjee, &ldquo;Shared-Memory Parallel Algorithms for Fully Dynamic Maintenance of 2-Connected Components&rdquo;, International parallel and distributed processing symposium (IPDPS), Fully Online.</span></span></p>', 1, '2022-06-03'),
(69, '0015', 'cse', 'International Conference', '<p>Prabhleen Kukreja, and V. Mahendran, \"Communication Efficient Synchronous Federated Learning Framework - An RL Perspective\", N2Women \'22: ACM SIGCOMM Networking Networking Professional Workshop, Amsterdam, Aug 2022.</p>', 1, '2022-08-22'),
(70, '0036', 'cse', 'International Conference', '<p>Sarmah, Prantik Parashar, and <strong>Sridhar Chimalakonda</strong>. \"API+ code= better code summary? insights from an exploratory study.\" In&nbsp; Proceedings of the 18th International Conference on Predictive Models and Data Analytics in Software Engineering, pp. 92-101. 2022.</p>', 1, '2022-11-09'),
(79, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, Akhila Sri Manasa, and <strong>Sridhar Chimalakonda</strong>. \"TAnnotator: Towards Annotating Programming E-textbooks with Facts and Examples.\"&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Smart Learning Environments</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;10, no. 1 (2023): 1-17.</span></p>', 1, '2023-01-25'),
(71, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Shanbhag, Shriram, and <strong>Sridhar Chimalakonda</strong>. \"Exploring the under-explored terrain of non-open source data for software engineering through the lens of federated learning.\" In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Proceedings of the 30th ACM Joint European Software Engineering Conference and Symposium on the Foundations of Software Engineering</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, pp. 1610-1614. 2022.</span></p>', 1, '2022-11-09'),
(72, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Boyalakuntla, Kowndinya, Marimuthu Chinnakali, <strong>Sridhar Chimalakonda</strong> and&nbsp;</span><span style=\"background-color: #ffffff; color: #222222; font-family: Arial, sans-serif; font-size: 13px;\">K Chandrasekharan</span><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">. \"eGEN: an energy-saving modeling language and code generator for location-sensing of mobile apps.\" In </span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Proceedings of the 30th ACM Joint European Software Engineering Conference and Symposium on the Foundations of Software Engineering</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, pp. 1697-1700. 2022.</span></p>', 1, '2022-11-09'),
(73, '0036', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-250b1647-7fff-9b1f-fbdd-bd0c59c2e630\"><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Shanbhag, S., </span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-weight: bold; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Chimalakonda, S.</span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">, Sharma, V. S., &amp; Kaulgud, V. (October, 2022). &ldquo;eTagger - An Energy Pattern Tagging Tool for GitHub Issues in Android Projects..&rdquo; In </span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-style: italic; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Proceedings of the 38th IEEE International Conference on Software Maintenance and Evolution (ICSME)</span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">, Cyprus.</span></span></p>', 1, '2022-10-11'),
(74, '0036', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-1f3d475c-7fff-a4fc-07ef-14046a8faa23\"><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Ali, S., Manjunath, N., </span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-weight: bold; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Chimalakonda, S.</span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\"> (October, 2022). &ldquo;COBREX: A Tool for Extracting Business Rules from COBOL.&rdquo; In </span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-style: italic; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">Proceedings of the 38th IEEE International Conference on Software Maintenance and Evolution (ICSME)</span><span style=\"font-size: 10pt; font-family: \'Gill Sans\', sans-serif; font-variant-numeric: normal; font-variant-east-asian: normal; vertical-align: baseline; white-space: pre-wrap;\">, Cyprus.</span></span></p>', 1, '2022-10-11'),
(75, '0036', 'cse', 'International Conference', '<p>Eashaan Rao, A., &amp; Chimalakonda, S. &ldquo;Apples, Oranges &amp; Fruits - Understanding Similarity of Software Repositories Through The Lens of Dissimilar Artifacts.&rdquo;, In Proceedings of the 38th IEEE International Conference on Software Maintenance and Evolution (ICSME), Cyprus.</p>', 1, '2022-10-11'),
(85, '0015', 'cse', 'International Conference', '<p>Vamshi Vijay Krishna Jeripotula, <strong>V. Mahendran</strong>, and B. Venkataramana, \"Optimal D2D Learning-Based Neighbor Selection in mmWave Networks using Gittins Indices\", STWiMob \' 23, IEEE Workshop on Selected Topics in Wireless and Mobile Computing, Montreal, Canada, June, 2023.</p>', 1, '2023-06-21'),
(86, '0015', 'cse', 'International Conference', '<p>Naresh Babu Kakarla and <strong>V. Mahendran</strong>, \"Lyapunov Meets Thompson: Learning-Based Energy-Efficient UAV Communication with Queuing Stability Constraints\", Infocom DroneCom \'23: IEEE Infocom Workshop on Drone-Assisted Wireless Communications for 5G and Beyond, New York, USA, May, 2023.</p>', 1, '2023-05-20'),
(87, '0015', 'cse', 'International Conference', '<p>Naresh Babu Kakarla, and <strong>V. Mahendran</strong>, \"How to Learn on the Fly? On Improving the Uplink Throughput&nbsp;Performance of UAV-Assisted Sensor Networks\", MobiSys DroNet \'23: ACM MobiSys Workshop on Micro-Aerial Vehicle Networks, Systems, and Applications, Helsinki, Finland, June 2023.</p>', 1, '2023-06-18'),
(88, '0015', 'cse', 'International Conference', '<p>Prabhleen Kukreja and V. Mahendran, \"Contention Matters: Modeling and Analyzing the Performance of Federated Learning Over WiFi\", in PiMRC \'23: Proceedings of the 34th IEEE Annual International Symposium on Personal, Indoor and Mobile Radio Communications. Toronto, ON, Canada.</p>', 1, '2023-09-06'),
(89, '0036', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-bbfe0967-7fff-6e1e-5c26-4b97951a3d3e\"><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Kumar, A., Ghadiyali, D., </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: bold; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Chimalakonda, S</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">., &amp; Venigalla, A. S. M. (2023, February). SOCluster-Towards Answering Unanswered Questions on Stack Overflow via Answered Questions. In </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-style: italic; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Proceedings of the 16th Innovations in Software Engineering Conference</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\"> (pp. 1-5).</span></span></p>', 1, '2023-02-23'),
(76, '0036', 'cse', 'International Conference', '<p>Boyalakuntla, K., Nagappan, M., <strong>Chimalakonda, S.</strong>&nbsp; &amp; Munaiah, N. (October, 2022). &ldquo;RepoQuester: A Tool Towards Evaluating GitHub Projects&rdquo;, In Proceedings of 38th IEEE International Conference on Software Maintenance and Evolution (ICSME), Cyprus.</p>', 1, '2022-10-11'),
(80, '0136', 'cse', 'International Conference', '<p>Greedy Actor-Critic: A New Conditional Cross-Entropy Method for Policy Improvement, Samuel Neumann, Sungsu Lim, Ajin George Joseph, Yangchen Pan, Adam White, Martha White, Internation Conference on Learning Representation (ICLR) 2023.</p>', 1, '2023-01-27'),
(81, '0038', 'cse', 'International Journal', '<p>Sai Prem Kumar Ayyagari and Aakash Deep Komuravelli Prashanth, Lakshay Kalra, <strong>Yeturu Kalidas</strong>, Jay Rathod Bharat Kumar, \"An Algorithm for Semantic Vectorization of Video Scenes: Applications to Retrieval and Anomaly Detection\", S N Computer Science, vol. 4, no. 24, Oct. 2022, https://doi.org/10.1007/s42979-022-01408-2</p>', 1, '2022-10-20');
INSERT INTO `publications` (`sno`, `eid`, `dept`, `type`, `details`, `affliated_to_iit_tirupati`, `publication_date`) VALUES
(90, '0036', 'cse', 'International Conference', '<p>&nbsp;</p>\n<p dir=\"ltr\" style=\"line-height: 1.3800000000000001; margin-top: 0pt; margin-bottom: 0pt;\"><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: bold; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Chimalakonda, S</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">., Das, D., Mathai, A., Tamilselvam, S., &amp; Kumar, A. (2023, May). The Landscape of Source Code Representation Learning in AI-Driven Software Engineering Tasks. In </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: italic; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Proceedings of</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\"> the 45th </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: italic; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">ACM/IEEE International Conference on Software Engineering</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">.</span></p>', 1, '2023-05-17'),
(83, '0043', 'cse', 'International Journal', '<p>Bhaskara S. Egala, Ashok K. Pradhan, Prasenjit Dey, Venkataramana Badarla, and Saraju P. Mohanty, &ldquo;Fortified-Chain 2.0: Intelligent Blockchain for Decentralized Smart Healthcare System,&rdquo; IEEE Internet of Things Journal, Feb 2023, 10.1109/JIOT.2023.3247452.</p>', 1, '2023-02-26'),
(84, '0043', 'cse', 'International Journal', '<p>Dipti Trivedi, Venkataramana Badarla and Ravi Bhandari, \"Occupancy Inference using In- frastructure Elements in Indoor Environment: A Multi-Sensor Data Fusion\", CCF Transactons on Pervasive Computing and Interaction (2023). https://doi.org/10.1007/s42486-023-00130-z</p>', 1, '2023-04-02'),
(77, '0038', 'cse', 'International Conference', '<p>Sripranav Mannepalli, Ravi Venkata Sai Maheswara Reddy Satti, Rohit Shakya, <strong>Kalidas Yeturu</strong>, \"Multiple object tracking based on temporal local slice representation of subregions\", 7th International Conference on Computer Vision and Image Processing <strong>CVIP 2022</strong>. (<em>Also oral presentation</em>)</p>', 1, '2022-11-06'),
(78, '00017', 'me', 'International Journal', '<p>Suryawanshi, Sarabh, and Sriram Sundar. \"Non-linear dynamics of system with combined rolling-sliding contact and clearance.\" Nonlinear Dynanmics, (2022).</p>', 1, '2022-12-13'),
(91, '0036', 'cse', 'International Conference', '<p>&nbsp;</p>\n<p dir=\"ltr\" style=\"line-height: 1.3800000000000001; margin-top: 0pt; margin-bottom: 0pt;\"><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Venigalla, A. S. M., Ali, M. S., Manjunath, N., &amp; </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: bold; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Chimalakonda, S</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">. (2023, May). RCGraph - A Tool to Integrate Readme and Commits through Temporal Knowledge Graphs. In </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: italic; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Proceedings of the 31th IEEE/ACM International Conference on Program Comprehension</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">.</span></p>', 1, '2023-05-15'),
(92, '0036', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-ee5ab150-7fff-1608-9af1-1b55991f9293\"><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Shanbhag, S., &amp; </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: bold; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Chimalakonda, S</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">. (2023, May). An Exploratory Study on Energy Consumption of Dataframe Processing Libraries. In </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-style: italic; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Proceedings of the 19th International Conference on Mining Software Repositories</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">.</span></span></p>', 1, '2023-05-16'),
(93, '0036', 'cse', 'International Conference', '<p><span id=\"docs-internal-guid-8b96ce6f-7fff-8c0a-32ba-154ddfb2e61f\"><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Venigalla, A. S. M., &amp; </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-weight: bold; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Chimalakonda, S</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">. (2023, May). DocMine: A Software Documentation-Related Dataset of 950 GitHub Repositories. In </span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-style: italic; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">Proceedings of the 19th International Conference on Mining Software Repositories</span><span style=\"font-size: 10pt; font-family: Arial; color: #222222; background-color: #ffffff; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; vertical-align: baseline; white-space-collapse: preserve;\">.</span></span></p>', 1, '2023-05-16'),
(94, '0043', 'cse', 'International Conference', '<p>Avinash C Pandey, Salakram Nagwanshi, Venkataramana Badarla and Kalidas Yeturu, &ldquo;An Efficient Indoor Positioning and Navigation System Based on Bluetooth and Magnetometer&rdquo;, in Proc. 13th International Conference on Indoor Position and Indoor Navigation, September, 2023, Nuremberg, Germany</p>', 1, '2023-07-20'),
(95, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Agrahari, V., Shanbhag, S., <strong>Chimalakonda, S.</strong>, &amp; Rao, A. E. (2023). A catalogue of game-specific anti-patterns based on GitHub and game development stack exchange.&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Journal of Systems and Software</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, 111789.</span></p>', 1, '2023-06-15'),
(96, '0136', 'cse', 'International Conference', '<p>Monotonic Model Improvement Self-play Algorithm for Adversarial Games IEEE CDC 2023</p>', 1, '2023-12-13'),
(97, '0071', 'cse', 'International Conference', '<p><cite class=\"data tts-content\"><a href=\"https://dblp.org/pid/321/5778.html\"><span title=\"Anjum Riaz\"><em>Anjum</em> Riaz</span></a>, <em><a href=\"https://dblp.org/pid/24/6847.html\"><span title=\"Gaurav Kumar\">Gaurav Kumar,&nbsp;</span></a> <span class=\"this-person\">Jaynarayan T. Tudu</span>, <a href=\"https://dblp.org/pid/177/1140.html\"><span title=\"Satyadev Ahlawat\">Satyadev Ahlawat,</span></a></em><br />\"<span class=\"title\">On Protecting IJTAG from Data Sniffing and Alteration Attacks.\"</span> <a href=\"https://dblp.org/db/conf/isvlsi/isvlsi2022.html#RiazKTA22\">ISVLSI 2022</a>: 146-151</cite></p>', 1, '2022-07-04'),
(99, '0015', 'cse', 'International Conference', '<p>Tharakeswararaju Buchipalli, <strong>V. Mahendran, </strong>and B. Venkataramana, \"How Fresh is the Data? &nbsp;An Optimal Learning-Based End-to-End&nbsp;Pull-Based Forwarding Framework for NDNoTs\", MSWIM 23: Proceedings of the 26th International Conference on Modeling, Analysis, and Simulation of Mobile and Wireless Systems, Montreal, Canada, Oct. 2023.</p>', 1, '2023-10-30'),
(100, '0038', 'cse', 'International Conference', '<p>Salakram N., Avinash Pandey, Venkataramana Badarla, <strong>Kalidas, Y.</strong> (2023). An Efficient Indoor Positioning and Navigation System Based on Bluetooth and Magnetometer (ACCEPTED) IPIN 2023 (Germany) (IITT)</p>', 1, '2023-09-25'),
(101, '0038', 'cse', 'International Journal', '<p>Prashanth, K., Kalra, L., <strong>Kalidas, Y.</strong>&nbsp;(2023) An Algorithm for Semantic Vectorization of Video Scenes: Applications to Retrieval and Anomaly Detection. SN COMPUT. SCI. 4, 24. https://doi.org/10.1007/s42979-022-01408-2</p>', 1, '2022-10-20'),
(102, '0043', 'cse', 'International Conference', '<p>Tharakeswararaju Buchipalli, V. Mahendran, Venkataramana Badarla, \"How Fresh is the Data? An Optimal Learning-Based End-to-End Pull-Based Forwarding Framework for NDNoTs\", 26th ACM International Conference on Modeling, Analysis and Simulation of Wireless and Mobile Systems (ACM MSWiM 2023), Aug 2023.&nbsp;&nbsp;</p>', 1, '2023-08-28'),
(103, '0015', 'cse', 'International Conference', '<p>Prabhleen Kukreja and <strong>V. Mahendran,</strong> \'\'PraaKrum: A Practical Byzantine-Resilient Federated Learning Algorithm\", COMSNETS \'24: 16th IEEE International Conference on Communication Systems and Networks, India, January 2024</p>', 1, '2024-01-04'),
(104, '0015', 'cse', 'International Conference', '<p>Rohit Gupta, <strong>V. Mahendran</strong>, and B. Venkataramana, \"vStream IT: Video Streaming for Resource Constrained IoTs - An Optimal Control Approach\", COMSNETS MINDS \'24, IEEE COMSNETS Workshop on Machine Intelligence on Networked Data and Systems, India, January 2024</p>', 1, '2024-01-08'),
(105, '0038', 'cse', 'International Conference', '<p>Anil P., <strong>Kalidas Y.</strong>, Venkata R. B. (2023), GAN-Based Super Resolution for Disease Detection in Aerial Images: A Case Study of Potato Crop, CVIP 2023.</p>', 1, '2023-11-03'),
(106, '0038', 'cse', 'International Conference', '<p>Sai Pragna N., Aditi Palit, <strong>Kalidas, Y.</strong> (2023). Swift Convergence: Federated Learning Enhanced with GMMs for Image Classification (ACCEPTED) CVIP 2023.</p>', 1, '2023-11-03'),
(107, '0038', 'cse', 'National Journal', '<p>Aditi P., Himanshu D., <strong>Kalidas Y.</strong> (2024), Agrinet: A Hyperspectral Image Based Precise Crop Classification Model, VISAPP 2024</p>', 1, '2024-02-27'),
(108, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, A. S. M., &amp;&nbsp;<strong>Chimalakonda, S</strong>. (2023, December). FlowARP-Using Augmented Reality for Visualizing Control Flows in Programs. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Proceedings of the ACM Conference on Global Computing Education Vol 1</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\"> (pp. 161-167).</span></p>', 1, '2023-12-07'),
(109, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Shanbhag, S., <strong>Chimalakonda, S</strong>., Sharma, V. S., &amp; Kaulgud, V. (2023, November). DENT: A Tool for Tagging Stack Overflow Posts with Deep Learning Energy Patterns. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Proceedings of the 31st ACM Joint European Software Engineering Conference and Symposium on the Foundations of Software Engineering</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 2157-2161).</span></p>', 1, '2023-11-30'),
(110, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Chattaraj, R., &amp; <strong>Chimalakonda, S</strong>. (2023, September). RJoules: An Energy Measurement Tool for R. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">2023 38th IEEE/ACM International Conference on Automated Software Engineering (ASE)</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 2026-2029). IEEE.</span></p>', 1, '2023-11-08'),
(111, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Das, D., Mathews, N. S., Mathai, A., Tamilselvam, S., Sedamaki, K., <strong>Chimalakonda, S</strong>., &amp; Kumar, A. (2023, September). COMEX: A Tool for Generating Customized Source Code Representations. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">2023 38th IEEE/ACM International Conference on Automated Software Engineering (ASE)</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 2054-2057). IEEE.</span></p>', 1, '2023-11-08'),
(112, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Swarna, K. C., Mathews, N. S., Vagavolu, D., &amp; <strong>Chimalakonda, S</strong>. (2023). On the impact of multiple source code representations on software engineering tasks&mdash;An empirical study.&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Journal of Systems and Software</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, 111941. (In Press, Journal Pre-Proof)</span></p>', 1, '2023-12-29'),
(113, '0015', 'cse', 'International Conference', '<p>Vamshi Vijay Krishna, <strong>V. Mahendran,</strong> B. Venkataramana, \"On or Move On? Optimal Mobile Data Collection in mmWave Sensor Networks\" IEEE VTC-Spring \'24: 99th Vehicular Technology Convference, Singapore, June 2024.</p>', 1, '2024-06-24'),
(114, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, A. S. M., &amp; <strong>Chimalakonda, S</strong>. (2024). An exploratory study of software artifacts on GitHub from the lens of documentation.&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Information and Software Technology</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, 107425.</span></p>', 1, '2024-02-17'),
(115, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Swarna, K. C., Mathews, N. S., Vagavolu, D., &amp; <strong>Chimalakonda, S</strong>. (2024). On the impact of multiple source code representations on software engineering tasks&mdash;An empirical study.&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Journal of Systems and Software</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">,&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">210</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, 111941.</span></p>', 1, '2024-01-10'),
(116, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Agarwal, S., <strong>Chimalakonda, S</strong>., Krishnan, S., Kanvar, V., &amp; Shah, S. (2024, February). Tutorial Report on Legacy Software Modernization: A Journey From Non-AI to Generative AI Approaches. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Proceedings of the 17th Innovations in Software Engineering Conference</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 1-3).</span></p>', 1, '2024-02-22'),
(117, '0071', 'cse', 'International Conference', '<p><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\"><a style=\"color: #7d848a; text-decoration-line: none;\" href=\"https://dblp.org/pid/345/0641.html\">Haripriya R. S</a></span><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\">,&nbsp;</span><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\"><a style=\"color: #7d848a; text-decoration-line: none;\" href=\"https://dblp.org/pid/306/4234.html\">Soumitro Vyapari</a></span><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\">,&nbsp;</span><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\"><span class=\"this-person\">Jaynarayan T. Tudu</span></span><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\">:</span><br style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\" /><span class=\"title\" style=\"color: #666666; font-weight: bold; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\">Near-Threshold-at-Gate based Test for Stuck-on Fault in Scan-chain Testing.</span><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\">&nbsp;</span><a style=\"color: #7d848a; text-decoration-line: none; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\" href=\"https://dblp.org/db/conf/vlsid/vlsid2024.html#SVT24\">VLSID&nbsp;2024</a><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\">:&nbsp;</span><span style=\"color: #505b62; font-family: \'Open Sans\', sans-serif; font-size: 14.6667px; background-color: #ffffff;\">712-717</span></p>', 1, '2024-04-02'),
(124, '0057', 'cse', 'International Conference', '<p>&nbsp;</p>\n<p dir=\"ltr\" style=\"line-height: 1.38; margin-top: 12pt; margin-bottom: 12pt;\"><a style=\"text-decoration: none;\" href=\"https://dblp.org/pid/376/1562.html\"><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Mithinti Srikanth</span></a>, <a style=\"text-decoration: none;\" href=\"https://dblp.org/pid/02/5130.html\"><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Prashant Singh</span></a><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">, <strong>G. Ramakrishna,</strong> &ldquo;</span><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: italic; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">GPU Algorithms for Fastest Path Problem in Temporal Graphs</span><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: bold; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">&rdquo;, </span><a style=\"text-decoration: none;\" href=\"https://dblp.org/db/conf/icpp/icpp2024.html#SrikanthSR24\"><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">53rd International Conference on Parallel Processing</span></a><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">: 587-596, August 2024, doi: </span><a style=\"box-sizing: border-box; background-color: #ffffff; cursor: pointer; color: #6b6b6b; transition: background 0.15s ease-in-out, color 0.15s ease-in-out; font-family: \'Open Sans\', sans-serif; font-size: 14px; text-indent: -20px;\" href=\"https://doi.org/10.1145/3673038.3673105\">https://doi.org/10.1145/3673038.3673105</a></p>', 1, '2024-08-12'),
(119, '0134', 'cse', 'International Conference', '<p><strong>Raghavendra Kanakagiri</strong> and Edgar Solomonik. 2024. Minimum Cost Loop Nests for Contraction of a Sparse Tensor with a Tensor Network. In Proceedings of the 36th ACM Symposium on Parallelism in Algorithms and Architectures (SPAA \'24). Association for Computing Machinery, New York, NY, USA, 169&ndash;181. https://doi.org/10.1145/3626183.3659985</p>', 1, '2024-06-17'),
(120, '0262', 'cse', 'International Journal', '<div class=\"gs_citr\" tabindex=\"0\">Kumar, K. Naveen, Debaditya Roy, Thakur Ashutosh Suman, <strong>Chalavadi Vishnu</strong>, and C. Krishna Mohan. \"TSANet: Forecasting traffic congestion patterns from aerial videos using graphs and transformers.\" <em>Pattern Recognition</em> (2024): 110721.</div>\n<p>&nbsp;</p>', 1, '2024-06-22'),
(121, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Lella, H. S., Chattaraj, R., <strong>Chimalakonda, S</strong>., &amp; Kurra, M. (2024, June). Towards Comprehending Energy Consumption of Database Management Systems-A Tool and Empirical Study. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Proceedings of the 28th International Conference on Evaluation and Assessment in Software Engineering</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 272-281).</span></p>', 1, '2024-06-18'),
(122, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Kumar, J., &amp; <strong>Chimalakonda, S</strong>. (2024, June). Code Summarization without Direct Access to Code-Towards Exploring Federated LLMs for Software Engineering. In&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Proceedings of the 28th International Conference on Evaluation and Assessment in Software Engineering</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 100-109).</span></p>', 1, '2024-06-18'),
(123, '0036', 'cse', 'International Conference', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, A. S. M., &amp; <strong>Chimalakonda, S</strong>. (2024). An exploratory study of software artifacts on GitHub from the lens of documentation.&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Information and Software Technology</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">,&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">169</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, 107425. [Journal First Track paper at 28th EASE 2024]</span></p>', 1, '2024-06-18'),
(125, '0057', 'cse', 'International Conference', '<p dir=\"ltr\" style=\"line-height: 1.38; margin-top: 12pt; margin-bottom: 12pt;\"><a style=\"text-decoration: none;\" href=\"https://dblp.org/pid/376/1562.html\"><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Mithinti Srikanth</span></a><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">, Aditya Pandey, G. Ramakrishna: &ldquo;</span><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: italic; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">Efficient Data Structure and Algorithms for Minimum Transfers in Public Transportation Network</span><span style=\"font-size: 12pt; font-family: Lora,serif; color: #000000; background-color: #ffffff; font-weight: 400; font-style: normal; font-variant: normal; text-decoration: none; vertical-align: baseline; white-space: pre-wrap;\">&rdquo;, International Conference on Contemporary Computing, August 2024.</span></p>', 1, '2024-08-10'),
(126, '0134', 'cse', 'International Conference', '<p>Rohan Basu Roy, Raghavendra Kanakagiri,&nbsp;Yankai Jiang and Devesh Tiwari, \"The Unexplored Carbon Cost of Serverless Computing\", ACM Symposium on Cloud Computing, November 2024 (Accepted).</p>', 1, '2024-11-20'),
(127, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, A. S. M., &amp; <strong>Chimalakonda, S</strong>. (2024).&nbsp;</span><span style=\"color: #222222; font-family: Arial, Helvetica, sans-serif; font-size: small; background-color: #ffffff;\">Is there a correlation between Readme Content and Project Meta-Characteristics?</span><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">. </span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Software: Practice and Experience</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, <em>Volume </em></span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">54 (In Production)</em></p>', 1, '2024-10-29'),
(128, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Venigalla, A. S. M., &amp; <strong>Chimalakonda, S</strong>. (2025). What are the emotions of developers towards deep learning documentation?&mdash;An exploratory study on Stack Overflow posts.&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Information and Software Technology</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">,&nbsp;</span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">179</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">, 107655.</span></p>', 1, '2024-12-22'),
(129, '0262', 'cse', 'International Journal', '<p>Damalla, Rambabu, Pratik Abhijeet Bendre, C. Gayathri, Rajeshreddy Datla, and Vishnu Chalavadi. \"TransRefine: Transformer-augmented feature refinement for zero-shot scene classification in remote sensing images.\" <em>Pattern Recognition</em> (2025): 111406.</p>', 1, '2025-01-20'),
(130, '0038', 'cse', 'National Journal', '<p><span style=\"color: #001d35; font-family: Google Sans, Arial, sans-serif;\"><span style=\"font-size: 18px; background-color: #ffffff;\">Academic Offerings to Temple Operations, Management and Knowledge Systems at IIT Tirupati</span></span></p>\n<p><em><span style=\"color: #001d35; font-family: \'Google Sans\', Arial, sans-serif; font-size: 18px; background-color: #ffffff;\">The International Temples Convention and Expo <strong>(ITCX) 2025</strong></span></em></p>', 1, '2025-02-18'),
(131, '0134', 'cse', 'International Conference', '<p>Yankai Jiang, Rohan Basu Roy, <strong>Raghavendra Kanakagiri</strong>, and Devesh Tiwari. International Symposium on Principles and Practice of Parallel Programming.</p>', 1, '2025-03-01'),
(132, '0134', 'cse', 'International Conference', '<p><span style=\"caret-color: #55595c; color: #55595c; font-family: \'Nunito Sans\', -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, \'Helvetica Neue\', Arial, sans-serif, \'Apple Color Emoji\', \'Segoe UI Emoji\', \'Segoe UI Symbol\'; font-size: 17px; letter-spacing: 1px; background-color: #ffffff;\">Marati Bhaskar and <strong>Raghavendra Kanakagiri</strong>.&nbsp;</span><em style=\"box-sizing: border-box; caret-color: #55595c; color: #55595c; font-family: \'Nunito Sans\', -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, \'Helvetica Neue\', Arial, sans-serif, \'Apple Color Emoji\', \'Segoe UI Emoji\', \'Segoe UI Symbol\'; font-size: 17px; letter-spacing: 1px;\">Parallel Breadth-First Search Optimization Strategies</em><span style=\"caret-color: #55595c; color: #55595c; font-family: \'Nunito Sans\', -apple-system, BlinkMacSystemFont, \'Segoe UI\', Roboto, \'Helvetica Neue\', Arial, sans-serif, \'Apple Color Emoji\', \'Segoe UI Emoji\', \'Segoe UI Symbol\'; font-size: 17px; letter-spacing: 1px; background-color: #ffffff;\">. FCPC Workshop at PPoPP, 2025.</span></p>', 1, '2025-03-01'),
(133, '0071', 'cse', 'International Conference', '<p><span style=\"color: #333333; font-family: \'HelveticaNeue Regular\', sans-serif; font-size: 13.6px; background-color: #ffffff;\">N. Kalra and J. T. Tudu, \"AI-Driven Power Gating for Enhanced Energy Efficiency in Superscalar Processors,\"&nbsp;</span><em style=\"box-sizing: border-box; color: #333333; font-family: \'HelveticaNeue Regular\', sans-serif; font-size: 13.6px; background-color: #ffffff;\">2024 IEEE 31st International Conference on High Performance Computing, Data and Analytics Workshop (HiPCW)</em><span style=\"color: #333333; font-family: \'HelveticaNeue Regular\', sans-serif; font-size: 13.6px; background-color: #ffffff;\">, Bangalore, India, 2024, pp. 155-156, doi: 10.1109/HiPCW63042.2024.00055.</span></p>', 1, '2025-03-28'),
(134, '0036', 'cse', 'International Journal', '<p><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Shanbhag, S., &amp; <strong>Chimalakonda, S</strong>. (2024). JestViz: Towards Supporting Novice Web Developers Debug JavaScript. In </span><em style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">Annual ACM India Compute Conference</em><span style=\"color: #222222; font-family: Arial, sans-serif; font-size: 13px; background-color: #ffffff;\">&nbsp;(pp. 99-112). Cham: Springer Nature Switzerland.</span></p>', 1, '2025-03-13'),
(135, '0134', 'cse', 'International Conference', 'Rohan Basu Roy, Raghavendra Kanakagiri, Yankai Jiang, and Devesh Tiwari, \"ForgetMeNot: Understanding and Modeling the Impact of Forever Chemicals Toward Sustainable Large-Scale Computing\", International Conference on Measurement and Modeling of Computer Systems (SIGMETRICS).', 1, '2025-06-09'),
(136, '0071', 'cse', 'International Conference', 'Naman Kalra, Jaynarayan T Tudu; RL-Driven Fine-Grained Power Gating for Modern Processors Using Multi-Layer Perceptron Models. ISQED 2025: 1-6', 1, '2025-06-24'),
(137, '0071', 'cse', 'International Conference', 'SiFFS: A Scalable in-Fault Functional Simulation Framework for Fault Criticality Analysis\n\nR S Haripriya;Naveen Kollepara;Jaynarayan T Tudu\n\n2025 IEEE European Test Symposium (ETS)\n\nYear: 2025 | Conference Paper | Publisher: IEEE', 1, '2025-06-26'),
(138, '0036', 'cse', 'International Journal', 'Chattaraj, R., & Chimalakonda, S. (2025). NLP Libraries, Energy Consumption and Runtime: An Empirical Study. Proceedings of the ACM on Software Engineering, 2(FSE), 2850-2873.', 1, '2025-06-20'),
(139, '0036', 'cse', 'International Conference', 'Kumar, J., Gandu, S., & Chimalakonda, S. (2025, April). LLM2FedLLM-A Tool for Simulating Federated LLMs for Software Engineering Tasks. In 2025 IEEE/ACM 33rd International Conference on Program Comprehension (ICPC) (pp. 414-418). IEEE Computer Society.', 1, '2025-04-27'),
(140, '0036', 'cse', 'International Conference', 'Chiranjeevi, B. S., & Chimalakonda, S. (2025). LLM vs rule-based - The COBRAIN Tool and An Empirical Study on Extracting Business Rules from COBOL. In Proceedings of the 29th International Conference on Evaluation and Assessment in Software Engineering. ACM.', 1, '2025-06-17'),
(141, '0036', 'cse', 'International Conference', 'Shah, S., Agarwal, S., Krishnan, S., Kanvar, V., & Chimalakonda, S. (2025, April). A-COBREX: A Tool for Identifying Business Rules in COBOL Programs. In 2025 IEEE/ACM 47th International Conference on Software Engineering: Companion Proceedings (ICSE-Companion) (pp. 5-8). IEEE.', 1, '2025-04-27'),
(142, '0071', 'cse', 'International Conference', 'Rohit Badjatya, N. S. Vinay, Rahul Kumar, Jaynarayan T. Tudu, Masahiro Fujita, Virendra Singh:\nPhysical-Design Aware Scan Cell Reordering for Low Power Testing. EWDTS 2024: 1-6', 1, '2024-11-14'),
(143, '0057', 'cse', 'International Conference', 'Abhijeet Sahu, Andaluri S. P. V. M. Aditya, G. Ramakrishna, Malleti Sai Nikhil, Kishore Kothapalli, Dip Sankar Banerjee, \"External GPU Biconnected Components\", Euro-Par (3) 2025: 139-153', 1, '2025-08-25'),
(144, '0057', 'cse', 'International Conference', 'Lokesh Venkatachalam, Kishore Kothapalli, Abhijit Sahu, G. Ramakrishna, Dip Sankar Banerjee, Balavarun Pedapudi, Aditya Harikrish, Aditya S. P. V. M. Andaluri, PHEM: A Computational Model for Designing Parallel Algorithms for Very Large Graphs, ICPPW 2025', 1, '2025-09-08'),
(145, '0066', 'cse', 'International Journal', 'G V Sumukha Bharadwaj and S Raja, \"A Simple Inclusion-Exclusion Based\nAlgorithm for (k, n)-MLC and Related Problems\", accepted  to ACM Transactions on Computation Theory (Journal),\n https://doi.org/10.1145/3756324', 1, '2025-07-21'),
(146, '0066', 'cse', 'International Conference', 'G V Sumukha Bharadwaj and S Raja, \"Randomized Black-Box PIT for Small Depth+-\nRegular Non-commutative Circuits.\", Accepted to 45th IARCS Annual Conference on\nFoundations of Software Technology and Theoretical Computer Science(FSTTCS 2025), 55 pages, arXiv preprint arXiv:2411.06569,', 1, '2025-09-16'),
(147, '0310', 'cse', 'International Journal', 'Andreas Brüggemann, Nishat Koti, Varsha Bhat Kukkala, and Thomas Schneider, \"Multicent: Secure and Scalable Computation of Centrality Measures on Multilayer Graphs\", Proceedings on Privacy Enhancing Technologies (2025), vol 2025, issue 4, pp. 944–968, doi: https://doi.org/10.56553/popets-2025-0166', 1, '2025-07-19'),
(148, '0310', 'cse', 'International Journal', 'Nishat Koti, Varsha Bhat Kukkala, Arpita Patra, and Bhavish Raj Gopal, \"Match Quest: Fast and Secure Pattern Matching\", Proceedings on Privacy Enhancing Technologies (2025), vol 2025, issue 4, pp. 308–328, doi: https://doi.org/10.56553/popets-2025-0132', 1, '2025-07-19'),
(149, '0036', 'cse', 'International Conference', 'Kowshik, R. C., Sonith, M. V., Chiranjeevi, B. S., & Chimalakonda, S. (2025, September). COB2PY - A Non-AI, Rule-Based COBOL to Python Translator. In 2025 IEEE International Conference on Software Maintenance and Evolution (ICSME) (Tool Demo Track).', 1, '2025-09-07'),
(150, '0038', 'cse', 'International Conference', 'Sharma, C., Narayanam, R., Pal, S., Yeturu, K., Saini, S. K., & Mukherjee, K. (2025). TTD-SQL: Tree-guided token decoding for efficient and schema-aware SQL generation. In Proceedings of the 2025 Conference on Empirical Methods in Natural Language Processing: Industry Track (pp. 1287–1298, November 4–9, 2025). Association for Computational Linguistics.', 1, '2025-11-08'),
(151, '0038', 'cse', 'National Conference', 'Palit, A.,& Yeturu, K. (2025).Pooling Diverse Voices: Logarithmic Binary Fusion for Server-Side Pseudo-Labeling in Federated Learning. In Proceedings of the Sixteenth Indian Conference on Computer Vision, Graphics and Image Processing (pages 7) Dec 17 - 20, 2025', 1, '2025-12-17'),
(152, '0038', 'cse', 'National Journal', 'Palit, A.,& Yeturu, K. (2025). Mask What Matters: Action-Specific Privacy via Object-Layer Transformation. In Proceedings of the Sixteenth Indian Conference on Computer Vision, Graphics and Image Processing (pages 9) Dec 17 - 20 2025', 1, '2025-12-17'),
(153, '0038', 'cse', 'National Conference', 'Kashyap N R, M., Kalidas Y., & Asaithambi G. (December 2025). \"Data-Driven Models for Car-Following Behavior of Vehicles under Disordered Traffic Conditions\", 8th Conference of Transportation Research Group of India (CTRG).', 1, '2025-12-17');

-- --------------------------------------------------------

--
-- Table structure for table `rbic_projects`
--

CREATE TABLE `rbic_projects` (
  `sno` int NOT NULL,
  `eid` varchar(255) NOT NULL,
  `dept` varchar(25) NOT NULL,
  `title` varchar(255) NOT NULL,
  `industry` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `rbic_projects`
--

INSERT INTO `rbic_projects` (`sno`, `eid`, `dept`, `title`, `industry`, `amount`, `date`) VALUES
(1, '0036', 'cse', 'An Approach for Incremental Generation of Knowledge Graphs from Source Code and Requirements', 'Robert Bosch Engineering and Business Solutions, Bengaluru, India', '1573530', '2020-11-12'),
(2, '0036', 'cse', 'A Novel Approach for Bug Localization', 'Robert Bosch Engineering and Business Solutions, Bengaluru, India', '14,49,630', '2020-05-01'),
(3, '0036', 'cse', 'SurviveCovid-19++ - A Game for Improving Awareness of Social Distancing and Health Measures for Covid-19 Pandemic', 'Richard Lounsbery Foundation, USA', '$12,000', '2020-05-01'),
(4, '0036', 'cse', 'Discovering Energy-Hungry Patterns in Machine Learning Driven Software Systems', 'Accenture Labs, USA', '$25,000 (Unrestricted Gift)', '2021-05-19'),
(5, '0038', 'cse', 'A software platform for explainability based anomaly detection', 'Toshiba Software India Pvt. Ltd.', '1155000', '2021-05-01'),
(6, '0038', 'cse', 'Machine learning algorithm design for anomaly detection in multivariate time series data', 'Toshiba Software India Pvt. Ltd.', '1155000', '2020-05-01'),
(7, '0038', 'cse', 'Design and development of algorithms for waveform characterization for anomaly detection under sparse data scenarios', 'Toshiba Software India Pvt. Ltd.', '1391250', '2019-07-01'),
(8, '0036', 'cse', 'Online Facilitation of Debugging Skills through Game Based Learning', 'Commonwealth of Learning\'s Commonwealth Educational Media Centre for Asia (COL/CEMCA)', '7,37,500', '2021-07-09'),
(9, '0036', 'cse', 'Towards Comprehending COBOL Programs through Knowledge Graphs', 'Exafluence', '$25,000 (Unrestricted Gift)', '2021-10-01'),
(10, '0036', 'cse', 'An Approach for Generation of Source Code Centric Knowledge Graphs for Test Specification', 'Robert Bosch R&D', '1498350+GST', '2021-12-07'),
(11, '0038', 'cse', 'Disaster response dashboard for India (CSE2122001FACEKALI)', 'Facebook', '2600000', '2022-05-30'),
(12, '0036', 'cse', 'Green AI Frameworks - Comparing Energy Consumption of Deep Learning Frameworks', 'Accenture', '$25,000', '2023-07-07'),
(13, '0036', 'cse', 'Trustworthy and Explainable Agents for Secure Software Engineering', 'Accenture Labs', '$25,000', '2025-08-25');

-- --------------------------------------------------------

--
-- Table structure for table `retainer_consultancy`
--

CREATE TABLE `retainer_consultancy` (
  `sno` int NOT NULL,
  `eid` varchar(255) NOT NULL,
  `dept` varchar(25) NOT NULL,
  `title` varchar(255) NOT NULL,
  `industry` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int NOT NULL,
  `setting_name` varchar(255) NOT NULL,
  `setting_value` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `setting_name`, `setting_value`) VALUES
(1, 'cse_period', 'Jul 2025 - Sep 2025'),
(2, 'me_period', 'Oct - Nov 2022');

-- --------------------------------------------------------

--
-- Table structure for table `sponsored_projects`
--

CREATE TABLE `sponsored_projects` (
  `sno` int NOT NULL,
  `eid` varchar(255) NOT NULL,
  `dept` varchar(25) NOT NULL,
  `project_title` varchar(255) NOT NULL,
  `duration` varchar(255) NOT NULL,
  `funding_agency` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL,
  `coordinators` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `sponsored_projects`
--

INSERT INTO `sponsored_projects` (`sno`, `eid`, `dept`, `project_title`, `duration`, `funding_agency`, `amount`, `coordinators`, `date`) VALUES
(1, '0038', 'cse', 'Deep learning algorithms for molecular structural data analysis with applications in drug discovery and bioinformatics', '2 years', 'DST/SERB/SRG', '1917710', 'Dr. Kalidas Yeturu', '2020-05-01'),
(2, '0071', 'cse', 'Intelligent Fault-tolerant Architecture for Low-power Testing of IoT Nodes', '3 years', 'SERB', '32,00,000/-', 'Jaynarayan T Tudu', '2020-05-01'),
(3, '0043', 'cse', 'A Scalable Secure Architecture Model for privacy and Performance in IoT', '3 years', 'DST, TARE', '10,05,000/-', 'Venkata Ramana Badarla', '2020-05-01'),
(5, '0036', 'cse', 'A Virtual AR/VR Museum for Science and Technology Literacy', '2 years', 'Department of Science and Technology', '25,31,000', 'Sridhar Chimalakonda', '2022-03-11'),
(6, '0036', 'cse', 'Semi-Automatically Generating Documentation to Facilitate Software Maintenance in Legacy Software Systems', '2 years', 'Core Research Grant, SERB', '29,51,998', '', '2022-12-29'),
(7, '0071', 'cse', 'C2S System Design', '5 years', 'MEITY', '8500000', 'Dr Vikram and Dr. Jaynarayan', '2023-06-12'),
(8, '0057', 'cse', 'PHEM for D³ – Parallel Heterogeneous External Memory Algorithms for Dealing with the Data Deluge', '3 years', 'SERB', 'Rs.74,85,000', 'PI: Dr. G. Ramakrishna , CO-PIs: Prof. Kishore Kothapalli, Dr. Dip Banerjee', '2023-11-09'),
(9, '0038', 'cse', 'ShreeAkshara - A highly scalable algorithmic suite and platform for semantic annotation, search and indexing of digital cultural heritage documents', '3 years', 'DST/SHRI', '79 Lakhs', 'Kalidas Y', '2023-11-15'),
(10, '0038', 'cse', 'Configurable learning through dynamic fusion of light-weight few-class object detectors – Applications to EHR from clinical records', '3 years', 'DST/CRG', '30 Lakhs', 'Kalidas Y', '2023-11-15'),
(11, '0134', 'cse', 'Accelerating Tensor Computations', 'May 2024 to June 2025', 'AMD AI & HPC fund', 'Access to HPC cluster', 'Raghavendra Kanakagiri', '2024-05-01'),
(12, '0036', 'cse', 'AR Storytelling for Srimad Bhagavatam - An Immersive Experience Through Time and Scale', '2 years', 'DST Science Heritage and Research Initiative (SHRI) Scheme', '32,50,400', 'Dr. Sridhar Chimalakonda, Prof. Venkata Ramana Badarla, Prof. Suryanarayana Korada', '2024-10-31'),
(13, '0038', 'cse', 'OCR for Epigraphy App', '01/June/2024 to 31/Mar/2025', 'Indian Knowledge Systems (IKS)', '2.8 Lakhs', 'Dr. Yeturu Kalidas (IITT) and Prof. S. Ganti (IITI)', '2024-11-09'),
(14, '0262', 'cse', 'Building Optimized Deep Learning Architectures for Real-time Analysis in Drones & Autonomous Vehicles', '3 Years', 'Prime Minister Early Career Research Grant (ANRF)', '42,93,696', 'Self', '2025-01-06'),
(15, '0262', 'cse', 'Robust Adversarial Attacks and Defense Mechanisms on 2D & 3D Object Detection Models', '3 Years', 'Inclusivity Research Grant (ANRF)', '43,43,196', 'Self', '2024-12-31'),
(16, '0262', 'cse', 'Design and Development of Efficient Road Object Detection Methods in Extreme Weather Conditions for Secure Autonomous Driving', '8 Months', 'TiHAN (IIT Hyderabad)', '8,30,500', 'Dr. Yeturu Kalidas', '2025-02-03'),
(17, '0038', 'cse', 'Design and development of efficient road object detection in extreme weather conditions for secure autonomous driving', '8 months 16/Apr/2025 to 15/Dec/2025', 'TiHAN - IIT Hyderabad TIH', '830500', 'PI: Dr. Ch. Vishnu, Co-PI : Dr. Y. Kalidas', '2025-04-16');

-- --------------------------------------------------------

--
-- Table structure for table `update_status`
--

CREATE TABLE `update_status` (
  `empid` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `is_completed` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `update_status`
--

INSERT INTO `update_status` (`empid`, `is_completed`) VALUES
('00004', 0),
('00010', 0),
('00017', 0),
('00024', 0),
('00035', 0),
('00053', 0),
('00058', 0),
('00065', 0),
('00075', 0),
('00119', 0),
('00133', 0),
('00140', 0),
('0015', 1),
('00184', 0),
('00188', 0),
('00231', 0),
('0036', 1),
('0038', 1),
('0043', 0),
('0057', 1),
('0066', 1),
('0071', 1),
('0134', 1),
('0136', 1),
('0262', 1),
('0276', 0),
('0310', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `sno` int NOT NULL,
  `empid` varchar(25) NOT NULL,
  `empname` varchar(255) NOT NULL,
  `empdesg` varchar(255) NOT NULL,
  `dept` varchar(255) NOT NULL,
  `deptcode` enum('ce','che','cse','ece','me','mme','bio','chem','phy','maths','it','eng','mgmt','tel','pa','pe') DEFAULT NULL,
  `deptcategory` enum('Engineering','Humanities','Sciences') DEFAULT NULL,
  `emptype` enum('Faculty','Staff') DEFAULT NULL,
  `qualification` varchar(255) DEFAULT NULL,
  `gender` varchar(1) NOT NULL DEFAULT 'M',
  `email` varchar(255) DEFAULT NULL,
  `contactno` varchar(255) DEFAULT NULL,
  `doj` date DEFAULT NULL,
  `experience` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `lastupdated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`sno`, `empid`, `empname`, `empdesg`, `dept`, `deptcode`, `deptcategory`, `emptype`, `qualification`, `gender`, `email`, `contactno`, `doj`, `experience`, `slug`) VALUES
(1, '0154', 'P Vamshi Seshasayan', 'JTS', 'CSE', 'cse', 'Engineering', 'Staff', 'M.Tech', 'M', 'vamshi@iittp.ac.in', NULL, NULL, NULL, NULL),
(2, '0038', 'Dr. Y. Kalidas', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'ykalidas@iittp.ac.in', NULL, NULL, NULL, NULL),
(3, '0066', 'Dr. S. Raja', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'raja@iittp.ac.in', NULL, NULL, NULL, NULL),
(4, '0071', 'Dr. Jaynarayan T Tudu', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'jtt@iittp.ac.in', NULL, NULL, NULL, NULL),
(5, '0015', 'Dr. V. Mahendran', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'mahendran@iittp.ac.in', NULL, NULL, NULL, NULL),
(6, '0043', 'Dr. Venkata Ramana Badarla', 'Associate Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'ramana@iittp.ac.in', NULL, NULL, NULL, NULL),
(7, '0036', 'Dr. Sridhar Chimalakonda', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'ch@iittp.ac.in', NULL, NULL, NULL, NULL),
(8, '0057', 'Dr. G. Ramakrishna', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'rama@iittp.ac.in', NULL, NULL, NULL, NULL),
(9, '9001', 'Dr. Ravi Prakash Iyer', 'Visiting Faculty', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'iyerravi@iittp.ac.in', NULL, NULL, NULL, NULL),
(10, '9002', 'Dr. Srinivas Padmanabhuni', 'Guest Faculty', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'srinivasp@iittp.ac.in', NULL, NULL, NULL, NULL),
(11, '0134', 'Dr. Raghavendra Kanakagiri', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'raghavendra@iittp.ac.in', NULL, NULL, NULL, NULL),
(12, '0136', 'Dr. Ajin George Joseph', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'ajin@iittp.ac.in', NULL, NULL, NULL, NULL),
(13, 'hod_cse', 'Dr. B. Venkataramana', 'HOD', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'hod_cse@iittp.ac.in', NULL, NULL, NULL, NULL),
(15, 'webmaster_cse', 'Webmaster, CSE', 'Webmaster', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'webmaster_cse@iittp.ac.in', NULL, NULL, NULL, NULL),
(16, '0175', 'Dr. Konda Reddy Mopuri', 'Assistant Professor', 'CSE', NULL, 'Engineering', 'Faculty', NULL, 'M', 'kmopuri@iittp.ac.in', NULL, NULL, NULL, NULL),
(17, '0162', 'UdaiyaKumar R', 'JA', 'CSE', 'cse', 'Engineering', 'Staff', 'M.Tech', 'M', 'udaya@iittp.ac.in', '9597248335', NULL, NULL, NULL),
(18, 'cse_office', 'CSE Office', 'Office', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'cse_office@iittp.ac.in', NULL, NULL, NULL, NULL),
(19, 'me_office', 'ME Office', 'ME Office', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'me_office@iittp.ac.in', '9597248335', NULL, NULL, NULL),
(20, '0101', 'R Nagarajan', 'JTS', 'CSE', 'cse', 'Engineering', 'Staff', 'M.Tech', 'M', 'nagarajan@iittp.ac.in', NULL, NULL, NULL, NULL),
(21, '00004', 'N.N.Kishore', 'Prof', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'nnk@iittp.ac.in', '9450137884', '2017-11-01', NULL, NULL),
(22, '00010', 'Madan Mohan A', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'madan.avulapati@iittp.ac.in', '73373 57384', NULL, NULL, NULL),
(23, '00017', 'Sriram Sundar', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'sriram@iittp.ac.in', '95383 43956', NULL, NULL, NULL),
(24, '00024', 'Nasina Venkaiah', 'Associate Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'venkaiah@iittp.ac.in', '94419 33382', NULL, NULL, NULL),
(25, '00035', 'Degala Venkata Kiran', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'dvkiran@iittp.ac.in', '96524 03553', NULL, NULL, NULL),
(26, '00058', 'Dr. Venkatraman Pandurangan', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'raman@iittp.ac.in', '73580 06637', NULL, NULL, NULL),
(27, '00053', 'Anil Kumar E', 'Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'anil@iittp.ac.in', '78797 79188', NULL, NULL, NULL),
(28, '00065', 'Balaji Subramanian', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'balaji@iittp.ac.in', '99627 14606', NULL, NULL, NULL),
(29, '00075', 'Girish Kumar Rajan', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'gkrajan@iittp.ac.in', '94453 65930', NULL, NULL, NULL),
(30, '00119', 'Mamila Ravi Sakar', 'Associate Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'evmrs@iittp.ac.in', '63602 01557', NULL, NULL, NULL),
(31, '00133', 'Anup Basak', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'abasak@iittp.ac.in', '81275 85168', NULL, NULL, NULL),
(32, '00140', 'Subba Reddy D', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'subbareddy.daggumati@iittp.ac.in', '80088 90497', NULL, NULL, NULL),
(33, '00184', 'Yujendra Mitikiri', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'yujendra@iittp.ac.in', '9945704056', NULL, NULL, NULL),
(34, '00188', 'Thiyagarajan R', 'Assistant Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'thiyagu@iittp.ac.in', '9677165334', NULL, NULL, NULL),
(35, '00231', 'Muthu Kumar P', 'Professor', 'ME', 'me', 'Engineering', 'Faculty', NULL, 'M', 'pmkumar@iittp.ac.in', '9435407780', NULL, NULL, NULL),
(36, '0262', 'Dr. Chalavadi Vishnu', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'M', 'chalavadivishnu@iittp.ac.in', NULL, NULL, NULL, NULL),
(37, '00276', 'G Sai Raj', 'JTS CSE', 'CSE', 'cse', 'Engineering', 'Staff', NULL, 'M', 'sairaj@iittp.ac.in', NULL, NULL, NULL, NULL),
(38, '0310', 'Dr. Varsha Bhat Kukkala', 'Assistant Professor', 'CSE', 'cse', 'Engineering', 'Faculty', NULL, 'F', 'varshabhat@iittp.ac.in', '9464303646', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(255) NOT NULL,
  `visitor_details` varchar(255) NOT NULL,
  `purpose` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `visitors`
--

INSERT INTO `visitors` (`sno`, `eid`, `dept`, `visitor_details`, `purpose`, `date`) VALUES
(1, '0038', 'cse', 'Dr. Alok Nath De, CTO/SVP of Samsung Research India', 'To deliver keynote lecture for Machine Learning Summer School 2021', '2021-07-26'),
(2, '0015', 'cse', 'Dr. S. Lakshmivarahan, Emeritus Professor, School of Computer Science, University of Oklahoma,', 'Invited to give full semester 3-credit online lecture on \"Foundations of Data Science\" elective course', '2022-01-17'),
(3, '0036', 'cse', 'Dr. Mei Nagappan, Associate Professor, University of Waterloo, Canada', 'Collaboration with Dr. Sridhar Chimalakonda, RISHA Lab, and CSE Department', '2023-01-02'),
(4, '0036', 'cse', 'Professor Ram D. Sriram, Chief of the Software and Systems Division, Information Technology Laboratory, National Institute of Standards and Technology, US Department of Commerce.', 'Interaction', '2024-07-15'),
(5, '0057', 'cse', 'Prof. Krishna Nandivada, CSE Department, IIT Madras', 'To Deliver a guest lecture on Analyzing and Optimizing Parallel Programs', '2025-02-18');

-- --------------------------------------------------------

--
-- Table structure for table `visits_abroad`
--

CREATE TABLE `visits_abroad` (
  `sno` int NOT NULL,
  `eid` varchar(25) NOT NULL,
  `dept` varchar(20) NOT NULL,
  `country_visited` varchar(255) NOT NULL,
  `funding_from` varchar(255) NOT NULL,
  `date` date DEFAULT NULL,
  `purpose` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `visits_abroad`
--

INSERT INTO `visits_abroad` (`sno`, `eid`, `dept`, `country_visited`, `funding_from`, `date`, `purpose`, `type`) VALUES
(2, '0134', 'cse', 'France', 'University of Illinois Urbana-Champaign', '2024-06-17', 'To present a research paper at a conference (SPAA)', 'talks_given'),
(3, '0262', 'cse', 'Australia', 'CPDA', '2024-06-04', '10 days visit on discussing potential collaboration with IIT Tirupati to Swinburne University of Technology, Melbourne, Australia.', 'talks_given'),
(4, '0134', 'cse', 'USA', 'Personal', '2024-12-03', 'Research Collaboration (Northeastern University)', 'talks_given'),
(5, '0036', 'cse', 'Canada', 'Google Research Project', '2025-04-24', 'Collaboration, ICSE 2025, ICPC 2025', 'talks_given'),
(6, '0036', 'cse', 'Thailand', 'Bureau of Indian Standards', '2025-06-08', 'Expert in Software and Systems Engineering', 'talks_given');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `activities_attended`
--
ALTER TABLE `activities_attended`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `activities_organized`
--
ALTER TABLE `activities_organized`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `consultancy_projects`
--
ALTER TABLE `consultancy_projects`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `depthome`
--
ALTER TABLE `depthome`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `designed_and_developed`
--
ALTER TABLE `designed_and_developed`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `exchange_programme`
--
ALTER TABLE `exchange_programme`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `facilities_equipment`
--
ALTER TABLE `facilities_equipment`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `faculty_exchange`
--
ALTER TABLE `faculty_exchange`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `fellowships`
--
ALTER TABLE `fellowships`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `honours_awards`
--
ALTER TABLE `honours_awards`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `journal_editorial_boards`
--
ALTER TABLE `journal_editorial_boards`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `lectures_delivered`
--
ALTER TABLE `lectures_delivered`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `others`
--
ALTER TABLE `others`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eid` (`eid`);

--
-- Indexes for table `patents_awarded`
--
ALTER TABLE `patents_awarded`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `patents_filed`
--
ALTER TABLE `patents_filed`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `project_proposals`
--
ALTER TABLE `project_proposals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eid` (`eid`);

--
-- Indexes for table `publications`
--
ALTER TABLE `publications`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `rbic_projects`
--
ALTER TABLE `rbic_projects`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `retainer_consultancy`
--
ALTER TABLE `retainer_consultancy`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_name` (`setting_name`);

--
-- Indexes for table `sponsored_projects`
--
ALTER TABLE `sponsored_projects`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `update_status`
--
ALTER TABLE `update_status`
  ADD PRIMARY KEY (`empid`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`sno`) USING BTREE,
  ADD UNIQUE KEY `EID` (`empid`);

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `visits_abroad`
--
ALTER TABLE `visits_abroad`
  ADD PRIMARY KEY (`sno`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `activities_attended`
--
ALTER TABLE `activities_attended`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `activities_organized`
--
ALTER TABLE `activities_organized`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `consultancy_projects`
--
ALTER TABLE `consultancy_projects`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `depthome`
--
ALTER TABLE `depthome`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `designed_and_developed`
--
ALTER TABLE `designed_and_developed`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `exchange_programme`
--
ALTER TABLE `exchange_programme`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `facilities_equipment`
--
ALTER TABLE `facilities_equipment`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `faculty_exchange`
--
ALTER TABLE `faculty_exchange`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `fellowships`
--
ALTER TABLE `fellowships`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `honours_awards`
--
ALTER TABLE `honours_awards`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `journal_editorial_boards`
--
ALTER TABLE `journal_editorial_boards`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `lectures_delivered`
--
ALTER TABLE `lectures_delivered`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT for table `others`
--
ALTER TABLE `others`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `patents_awarded`
--
ALTER TABLE `patents_awarded`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `patents_filed`
--
ALTER TABLE `patents_filed`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `project_proposals`
--
ALTER TABLE `project_proposals`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `publications`
--
ALTER TABLE `publications`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT for table `rbic_projects`
--
ALTER TABLE `rbic_projects`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `retainer_consultancy`
--
ALTER TABLE `retainer_consultancy`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sponsored_projects`
--
ALTER TABLE `sponsored_projects`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `visits_abroad`
--
ALTER TABLE `visits_abroad`
  MODIFY `sno` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
