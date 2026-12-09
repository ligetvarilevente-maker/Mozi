-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Dec 09. 20:58
-- Kiszolgáló verziója: 10.11.19-MariaDB
-- PHP verzió: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `mozi`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `bufe_termek`
--

CREATE TABLE `bufe_termek` (
  `id` int(11) NOT NULL,
  `nev` varchar(50) NOT NULL,
  `fajta` varchar(50) NOT NULL,
  `meret` varchar(20) NOT NULL,
  `ar` int(10) NOT NULL,
  `kategoria` varchar(20) NOT NULL,
  `kep_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `bufe_termek`
--

INSERT INTO `bufe_termek` (`id`, `nev`, `fajta`, `meret`, `ar`, `kategoria`, `kep_url`) VALUES
(1, 'Popcorn', 'sos', 'kicsi', 700, 'sos', 'https://i.postimg.cc/mhGX18HL/sos-popcorn.jpg'),
(2, 'Popcorn', 'sos', 'kozepes', 1000, 'sos', 'https://i.postimg.cc/mhGX18HL/sos-popcorn.jpg'),
(3, 'Popcorn', 'sos', 'nagy', 1300, 'sos', 'https://i.postimg.cc/mhGX18HL/sos-popcorn.jpg'),
(4, 'Popcorn', 'baconos', 'kicsi', 800, 'sos', 'https://i.postimg.cc/ctm8vs8z/baconos-popcorn.jpg'),
(5, 'Popcorn', 'baconos', 'kozepes', 1100, 'sos', 'https://i.postimg.cc/ctm8vs8z/baconos-popcorn.jpg'),
(6, 'Popcorn', 'baconos', 'nagy', 1400, 'sos', 'https://i.postimg.cc/ctm8vs8z/baconos-popcorn.jpg'),
(7, 'Popcorn', 'sajtos', 'kicsi', 800, 'sos', 'https://i.postimg.cc/ThX75CDT/sajtos-popcorn.jpg'),
(8, 'Popcorn', 'sajtos', 'kozepes', 1100, 'sos', 'https://i.postimg.cc/ThX75CDT/sajtos-popcorn.jpg'),
(9, 'Popcorn', 'sajtos', 'nagy', 1400, 'sos', 'https://i.postimg.cc/ThX75CDT/sajtos-popcorn.jpg'),
(10, 'Nachos', 'sos', 'kicsi', 900, 'sos', 'https://i.postimg.cc/RJRnWMHr/nachos-sos.jpg'),
(11, 'Nachos', 'sos', 'kozepes', 1200, 'sos', 'https://i.postimg.cc/RJRnWMHr/nachos-sos.jpg'),
(12, 'Nachos', 'sos', 'nagy', 1500, 'sos', 'https://i.postimg.cc/RJRnWMHr/nachos-sos.jpg'),
(13, 'Nachos', 'baconos', 'kicsi', 1000, 'sos', 'https://i.postimg.cc/sGcZMVZt/nachos-baconos.jpg'),
(14, 'Nachos', 'baconos', 'kozepes', 1300, 'sos', 'https://i.postimg.cc/sGcZMVZt/nachos-baconos.jpg'),
(15, 'Nachos', 'baconos', 'nagy', 1600, 'sos', 'https://i.postimg.cc/sGcZMVZt/nachos-baconos.jpg'),
(16, 'Nachos', 'sajtos', 'kicsi', 1000, 'sos', 'https://i.postimg.cc/q6LCNkCP/nachos-sajtos.jpg'),
(17, 'Nachos', 'sajtos', 'kozepes', 1300, 'sos', 'https://i.postimg.cc/q6LCNkCP/nachos-sajtos.jpg'),
(18, 'Nachos', 'sajtos', 'nagy', 1600, 'sos', 'https://i.postimg.cc/q6LCNkCP/nachos-sajtos.jpg'),
(19, 'Ital', 'Buborék Kóla', 'kicsi', 500, 'ital', 'https://i.postimg.cc/N24rKgrZ/buborek-kula.jpg'),
(20, 'Ital', 'Buborék Kóla', 'kozepes', 700, 'ital', 'https://i.postimg.cc/N24rKgrZ/buborek-kula.jpg'),
(21, 'Ital', 'Buborék Kóla', 'nagy', 900, 'ital', 'https://i.postimg.cc/N24rKgrZ/buborek-kula.jpg'),
(22, 'Ital', 'Citrom Limonádé', 'kicsi', 500, 'ital', 'https://i.postimg.cc/SYrznyz3/citrom-limonade.jpg'),
(23, 'Ital', 'Citrom Limonádé', 'kozepes', 700, 'ital', 'https://i.postimg.cc/SYrznyz3/citrom-limonade.jpg'),
(24, 'Ital', 'Citrom Limonádé', 'nagy', 900, 'ital', 'https://i.postimg.cc/SYrznyz3/citrom-limonade.jpg'),
(25, 'Ital', 'Narancs Szóda', 'kicsi', 500, 'ital', 'https://i.postimg.cc/p5Znm2Fb/narancs.jpg'),
(26, 'Ital', 'Narancs Szóda', 'kozepes', 700, 'ital', 'https://i.postimg.cc/p5Znm2Fb/narancs.jpg'),
(27, 'Ital', 'Narancs Szóda', 'nagy', 900, 'ital', 'https://i.postimg.cc/p5Znm2Fb/narancs.jpg'),
(28, 'Ital', 'Alma Friss', 'kicsi', 500, 'ital', 'https://i.postimg.cc/WqnJd2JH/alma-friss.jpg'),
(29, 'Ital', 'Alma Friss', 'kozepes', 700, 'ital', 'https://i.postimg.cc/WqnJd2JH/alma-friss.jpg'),
(30, 'Ital', 'Alma Friss', 'nagy', 900, 'ital', 'https://i.postimg.cc/WqnJd2JH/alma-friss.jpg'),
(31, 'Ital', 'Szölő Buborék', 'kicsi', 500, 'ital', 'https://i.postimg.cc/RqzsJXHV/szolos-udi.jpg'),
(32, 'Ital', 'Szölő Buborék', 'kozepes', 700, 'ital', 'https://i.postimg.cc/RqzsJXHV/szolos-udi.jpg'),
(33, 'Ital', 'Szölő Buborék', 'nagy', 900, 'ital', 'https://i.postimg.cc/RqzsJXHV/szolos-udi.jpg'),
(34, 'Ital', 'Tropi Mix', 'kicsi', 500, 'ital', 'https://i.postimg.cc/f37TN2cv/tropi.jpg'),
(35, 'Ital', 'Tropi Mix', 'kozepes', 700, 'ital', 'https://i.postimg.cc/f37TN2cv/tropi.jpg'),
(36, 'Ital', 'Tropi Mix', 'nagy', 900, 'ital', 'https://i.postimg.cc/f37TN2cv/tropi.jpg'),
(37, 'Szósz', 'sajtos', 'kicsi', 300, 'szosz', 'https://i.postimg.cc/HjCZ8Byd/sajt-szosz.jpg'),
(38, 'Szósz', 'sajtos', 'nagy', 500, 'szosz', 'https://i.postimg.cc/HjCZ8Byd/sajt-szosz.jpg'),
(39, 'Szósz', 'salsa', 'kicsi', 300, 'szosz', 'https://i.postimg.cc/JtW6HPk1/salsa.jpg'),
(40, 'Szósz', 'salsa', 'nagy', 500, 'szosz', 'https://i.postimg.cc/JtW6HPk1/salsa.jpg'),
(45, 'Jégkása', 'cseresznyés', 'kicsi', 500, 'ital', 'https://i.postimg.cc/75Yp6BrT/cseresznyes-jegkasa.jpg'),
(46, 'Jégkása', 'cseresznyés', 'nagy', 700, 'ital', 'https://i.postimg.cc/75Yp6BrT/cseresznyes-jegkasa.jpg'),
(47, 'Jégkása', 'szőlős', 'kicsi', 500, 'ital', 'https://i.postimg.cc/hXPHjCRm/jegkasa-szolo.jpg'),
(48, 'Jégkása', 'szőlős', 'nagy', 700, 'ital', 'https://i.postimg.cc/hXPHjCRm/jegkasa-szolo.jpg'),
(49, 'Film Falat', 'cseresznyés', 'kicsi', 400, 'edes', 'https://i.postimg.cc/9D6rVwvc/cseresznyes.jpg'),
(50, 'Film Falat', 'cseresznyés', 'nagy', 600, 'edes', 'https://i.postimg.cc/9D6rVwvc/cseresznyes.jpg'),
(51, 'Film Falat', 'kekszes', 'kicsi', 400, 'edes', 'https://i.postimg.cc/Yv5hkLJw/kekszesz.jpg'),
(52, 'Film Falat', 'kekszes', 'nagy', 600, 'edes', 'https://i.postimg.cc/Yv5hkLJw/kekszesz.jpg'),
(53, 'Film Falat', 'csokis', 'kicsi', 400, 'edes', 'https://i.postimg.cc/QF2HsKR3/csokkeros.jpg'),
(54, 'Film Falat', 'csokis', 'nagy', 600, 'edes', 'https://i.postimg.cc/QF2HsKR3/csokkeros.jpg'),
(55, 'Film Falat', 'vaníliás', 'kicsi', 400, 'edes', 'https://i.postimg.cc/SnBJqYw4/vanillia.jpg'),
(56, 'Film Falat', 'vaníliás', 'nagy', 600, 'edes', 'https://i.postimg.cc/SnBJqYw4/vanillia.jpg');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
