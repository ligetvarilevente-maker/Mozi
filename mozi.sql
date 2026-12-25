-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Dec 25. 20:56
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

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `filmek`
--

CREATE TABLE `filmek` (
  `film_id` int(11) NOT NULL,
  `cim` varchar(100) NOT NULL,
  `mufaj` varchar(50) NOT NULL,
  `hossz_perc` int(11) NOT NULL,
  `korhatar` int(11) NOT NULL,
  `leiras` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `filmek`
--

INSERT INTO `filmek` (`film_id`, `cim`, `mufaj`, `hossz_perc`, `korhatar`, `leiras`) VALUES
(1, 'A jöttment bohóc Attila', 'Vígjáték', 95, 12, 'Attila, a különös bohóc váratlanul egy kisvárosba érkezik, ahol felforgatja a lakók mindennapjait. Furcsa kalandjai és humoros helyzetei során mindenki életét megváltoztatja.'),
(2, 'Orrbajnok kalandjai', 'Kaland-vígjáték', 105, 6, 'Egy különleges képességekkel rendelkező hős izgalmas és humoros kalandokba keveredik. Hatalmas orra segítségével olyan nyomokat szagol ki, amelyek mások képtelenek lettek volna.'),
(3, 'Pancser Botond és társai', 'Vígjáték', 110, 12, 'Botond és barátai mindig jó szándékkal vágnak bele a dolgokba, de valahogy minden tervük katasztrófába fullad. Vajon sikerül egyszer végre valamit elrontás nélkül megoldaniuk?'),
(4, 'Sárga lapos', 'Animációs családi film', 85, 6, 'Egy különleges sárga focilap kalandos útra indul, miután megelégeli, hogy egész életében csak szabálytalanságok büntetésére használják. Új barátaival együtt megtanulja, hogy mindenkinek jár egy második esély.'),
(5, 'Kéményseprő, füstjeles sánta Sántha mindennapjai', 'Horror', 130, 18, 'Sántha, a különösen kétbalkezes kéményseprő egy elhagyatott házba kap megbízást. Hamarosan hátborzongató hangokat hall a kéményből, és rájön, hogy valami sötét és természetfeletti dolog rejtőzik a falak között.'),
(6, 'Fogyesz mogyesz Bencic', 'Dokumentumfilm', 225, 12, 'A film egy különleges személyiség, Bencic mindennapjait mutatja be. A dokumentumfilm betekintést nyújt szokásaiba, életének meghatározó pillanataiba és azokba a történetekbe, amelyek igazán egyedivé teszik. Barátok és ismerősök visszaemlékezésein keresztül egy humoros, mégis elgondolkodtató portré rajzolódik ki róla.'),
(7, 'Cicafiú Krisztián', 'Romantikus vígjáték', 95, 16, 'A film Krisztián különleges személyiségét és önelfogadáshoz vezető útját követi végig. A macskafülek, a dorombolás és a cicaszerű viselkedés mögött egy olyan fiatalember története bontakozik ki, aki próbálja megtalálni önmagát és elfogadni sajátos vonzalmait. Barátai visszaemlékezései és humoros élethelyzetek segítségével a film bemutatja, milyen érzés catboyként élni egy olyan világban, amely nem mindig érti meg őt.'),
(8, 'Kaki Man Norbika', 'Szuperhős-akciófilm', 125, 16, 'Norbika egész életében emésztési problémákkal küzdött, és szokatlanul gyakran kellett megküzdenie a kellemetlen következményekkel. Egy nap azonban különös változás következik be: a problémái következtében rendkívüli szupererőre tesz szert. Kaki Man néven úgy dönt, hogy képességeit a jó szolgálatába állítja, és felveszi a harcot a várost fenyegető gonosztevőkkel. Ám hamar kiderül, hogy a bűnözés elleni küzdelem még az ő különleges adottságaival sem lesz egyszerű.'),
(9, 'Lacika, az interaktív goblin', 'Fantasy-kalandfilm', 110, 12, 'Lacika, az interaktív goblin egy különleges képességgel rendelkezik: képtelen abbahagyni a beszédet. Folyamatosan kommentálja a körülötte zajló eseményeket, mindenbe beleszól, és még a legveszélyesebb helyzetekben is megállás nélkül pampog. Amikor egy sötét erő fenyegetni kezdi a goblinok birodalmát, Lacikának útra kell kelnie, és társaival együtt meg kell mentenie a világot. Egyetlen kérdés marad: vajon a végtelen beszédkészsége lesz a birodalom megmentője, vagy mindenki türelmét próbára teszi?'),
(10, 'Az önkéntes tűzoltók', 'Vígjáték', 100, 12, 'Két jó barát úgy dönt, hogy önkéntes tűzoltónak állnak. Bár a tűzoltói munka komoly felelősséggel jár, ők ketten még a legátlagosabb szolgálatból is képesek kalandot csinálni. Együtt nevetnek, ugratják egymást, és minden helyzetben számíthatnak a másikra. A bevetések, a váratlan fordulatok és a rengeteg humor közepette bebizonyítják, hogy az igazi barátság még a legnagyobb lángokat is túléli.');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `foglalt_helyek`
--

CREATE TABLE `foglalt_helyek` (
  `foglalas_id` int(11) NOT NULL,
  `vetites_id` int(11) NOT NULL,
  `ules_id` int(11) NOT NULL,
  `foglalas_datum` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `foglalt_helyek`
--

INSERT INTO `foglalt_helyek` (`foglalas_id`, `vetites_id`, `ules_id`, `foglalas_datum`) VALUES
(1, 3, 1122, '2026-12-09 17:26:35'),
(2, 3, 1144, '2026-12-09 17:27:24'),
(3, 3, 1145, '2026-12-09 17:27:24'),
(4, 3, 1146, '2026-12-09 17:27:24'),
(5, 17, 969, '2026-12-09 20:22:58'),
(6, 17, 970, '2026-12-09 20:22:58'),
(7, 17, 986, '2026-12-09 20:22:58');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `nev` varchar(100) NOT NULL,
  `leiras` varchar(255) DEFAULT NULL,
  `ar` int(11) NOT NULL,
  `kategoria` varchar(20) DEFAULT NULL,
  `kep_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `menu`
--

INSERT INTO `menu` (`id`, `nev`, `leiras`, `ar`, `kategoria`, `kep_url`) VALUES
(1, 'Popcorn menü kicsi', 'Kicsi popcorn + kicsi üdítő (ital)', 1150, 'menu', 'https://i.postimg.cc/4m7YC29B/kis-popcorn-menu.jpg'),
(2, 'Popcorn menü közepes', 'Közepes popcorn + közepes üdítő (ital)', 1600, 'menu', NULL),
(3, 'Popcorn menü nagy', 'Nagy popcorn + nagy üdítő (ital)', 2050, 'menu', 'https://i.postimg.cc/FYSkSCFy/nagy-popcorn-menu.jpg'),
(4, 'Nachos menü kicsi', 'Kicsi nachos + kicsi üdítő (ital)', 1350, 'menu', NULL),
(5, 'Nachos menü közepes', 'Közepes nachos + közepes üdítő (ital)', 1800, 'menu', NULL),
(6, 'Nachos menü nagy', 'Nagy nachos + nagy üdítő (ital)', 2250, 'menu', NULL),
(7, 'Családi menü 1', '2 nagy popcorn + 4 nagy üdítő (ital)', 5900, 'csaladi', NULL),
(8, 'Családi menü 2', '4 nagy nachos + 4 nagy üdítő (ital)', 9200, 'csaladi', NULL),
(9, 'Páros menü', '2 közepes popcorn + 2 nagy üdítő (ital)', 3650, 'paros', NULL),
(10, 'Jégkása menü', '1 jégkása (cseresznyés vagy szőlő) + 1 közepes üdítő (ital)', 1100, 'jegkas', NULL),
(11, 'Dupla jégkása menü', '2 jégkása (cseresznyés vagy szőlő), kedvezményes áron', 1300, 'jegkas', NULL),
(12, 'Film Falat menü', '1 Film Falat (cseresznyés, kekszes, csokis vagy vaníliás) + 1 közepes üdítő (ital)', 1000, 'edes', NULL),
(13, 'Páros menü 2', '2 közepes nachos + 2 nagy üdítő (ital)', 4000, 'paros', NULL);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `mozik`
--

CREATE TABLE `mozik` (
  `mozi_id` int(11) NOT NULL,
  `nev` varchar(100) NOT NULL,
  `varos` varchar(80) NOT NULL,
  `cim` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `mozik`
--

INSERT INTO `mozik` (`mozi_id`, `nev`, `varos`, `cim`, `latitude`, `longitude`) VALUES
(1, 'Midnight Cinema Westend', 'Budapest', 'Váci út 1-3.', 47.5149000, 19.0585000),
(2, 'Midnight Cinema Allee', 'Budapest', 'Október huszonharmadika utca 8-10.', 47.4762000, 19.0476000),
(3, 'Midnight Cinema Aréna', 'Budapest', 'Kerepesi út 9.', 47.4985000, 19.0985000),
(4, 'Midnight Cinema Debrecen', 'Debrecen', NULL, 47.5316000, 21.6273000),
(5, 'Midnight Cinema Győr', 'Győr', NULL, 47.6875000, 17.6504000),
(6, 'Midnight Cinema Pécs', 'Pécs', NULL, 46.0727000, 18.2323000),
(7, 'Midnight Cinema Szolnok', 'Szolnok', NULL, 47.1754000, 20.1949000),
(8, 'Midnight Cinema Mammut', 'Budapest', 'Lövőház utca 2-6.', 47.5088000, 19.0254000),
(9, 'Midnight Cinema Sopron', 'Sopron', NULL, 47.6817000, 16.5845000);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `mozitermek`
--

CREATE TABLE `mozitermek` (
  `terem_id` int(11) NOT NULL,
  `terem_nev` varchar(50) NOT NULL,
  `terem_tipus` varchar(30) NOT NULL,
  `sorok_szama` int(11) NOT NULL,
  `ferohely` int(11) NOT NULL,
  `mozi_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `mozitermek`
--

INSERT INTO `mozitermek` (`terem_id`, `terem_nev`, `terem_tipus`, `sorok_szama`, `ferohely`, `mozi_id`) VALUES
(1, '1-es terem', 'Normál terem', 10, 160, 1),
(2, '2-es terem', 'Normál terem', 10, 160, 1),
(3, '3-as terem', 'Normál terem', 10, 160, 1),
(4, 'MADMINI terem', 'Kisterem', 6, 60, 1),
(5, 'MADMAX terem', 'Nagyterem', 14, 252, 1),
(6, '1-es terem', 'Normál terem', 10, 160, 2),
(7, '2-es terem', 'Normál terem', 10, 160, 2),
(8, '3-as terem', 'Normál terem', 10, 160, 2),
(9, 'MADMINI terem', 'Kisterem', 6, 60, 2),
(10, 'MADMAX terem', 'Nagyterem', 14, 252, 2),
(11, '1-es terem', 'Normál terem', 10, 160, 3),
(12, '2-es terem', 'Normál terem', 10, 160, 3),
(13, '3-as terem', 'Normál terem', 10, 160, 3),
(14, 'MADMINI terem', 'Kisterem', 6, 60, 3),
(15, 'MADMAX terem', 'Nagyterem', 14, 252, 3),
(16, '1-es terem', 'Normál terem', 10, 160, 4),
(17, '2-es terem', 'Normál terem', 10, 160, 4),
(18, '3-as terem', 'Normál terem', 10, 160, 4),
(19, 'MADMINI terem', 'Kisterem', 6, 60, 4),
(20, 'MADMAX terem', 'Nagyterem', 14, 252, 4),
(21, '1-es terem', 'Normál terem', 10, 160, 5),
(22, '2-es terem', 'Normál terem', 10, 160, 5),
(23, '3-as terem', 'Normál terem', 10, 160, 5),
(24, 'MADMINI terem', 'Kisterem', 6, 60, 5),
(25, 'MADMAX terem', 'Nagyterem', 14, 252, 5),
(26, '1-es terem', 'Normál terem', 10, 160, 6),
(27, '2-es terem', 'Normál terem', 10, 160, 6),
(28, '3-as terem', 'Normál terem', 10, 160, 6),
(29, 'MADMINI terem', 'Kisterem', 6, 60, 6),
(30, 'MADMAX terem', 'Nagyterem', 14, 252, 6),
(31, '1-es terem', 'Normál terem', 10, 160, 7),
(32, '2-es terem', 'Normál terem', 10, 160, 7),
(33, '3-as terem', 'Normál terem', 10, 160, 7),
(34, 'MADMINI terem', 'Kisterem', 6, 60, 7),
(35, 'MADMAX terem', 'Nagyterem', 14, 252, 7),
(36, '1-es terem', 'Normál terem', 10, 160, 8),
(37, '2-es terem', 'Normál terem', 10, 160, 8),
(38, '3-as terem', 'Normál terem', 10, 160, 8),
(39, 'MADMINI terem', 'Kisterem', 6, 60, 8),
(40, 'MADMAX terem', 'Nagyterem', 14, 252, 8),
(41, '1-es terem', 'Normál terem', 10, 160, 9),
(42, '2-es terem', 'Normál terem', 10, 160, 9),
(43, '3-as terem', 'Normál terem', 10, 160, 9),
(44, 'MADMINI terem', 'Kisterem', 6, 60, 9),
(45, 'MADMAX terem', 'Nagyterem', 14, 252, 9);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `regisztracio`
--

CREATE TABLE `regisztracio` (
  `id` int(11) NOT NULL,
  `nev` varchar(100) NOT NULL,
  `emailcim` varchar(150) NOT NULL,
  `telszam` varchar(30) NOT NULL,
  `szuletesi_datum` date NOT NULL,
  `jelszo` varchar(255) NOT NULL,
  `szerepkor` varchar(20) NOT NULL DEFAULT 'user',
  `regisztralt_datum` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `regisztracio`
--

INSERT INTO `regisztracio` (`id`, `nev`, `emailcim`, `telszam`, `szuletesi_datum`, `jelszo`, `szerepkor`, `regisztralt_datum`) VALUES
(1, 'Teszt', 'teszt@gmail.com', '06204588854', '2000-11-29', 'Teszt123@', 'user', '2026-11-24 20:37:51'),
(2, 'ligetvari levente ', 'levente@gmail.com', '06204588855', '2000-02-02', 'Levente123@', 'admin', '2026-12-06 11:35:08'),
(7, 'bandi bandi ', 'bandi@gmail.com', '06204588856', '2000-12-12', 'Bandi123@', 'user', '2026-12-06 12:24:44');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `sorok`
--

CREATE TABLE `sorok` (
  `sor_id` int(11) NOT NULL,
  `terem_id` int(11) NOT NULL,
  `sor_szam` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `sorok`
--

INSERT INTO `sorok` (`sor_id`, `terem_id`, `sor_szam`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4),
(5, 1, 5),
(6, 1, 6),
(7, 1, 7),
(8, 1, 8),
(9, 1, 9),
(10, 1, 10),
(11, 2, 1),
(12, 2, 2),
(13, 2, 3),
(14, 2, 4),
(15, 2, 5),
(16, 2, 6),
(17, 2, 7),
(18, 2, 8),
(19, 2, 9),
(20, 2, 10),
(21, 3, 1),
(22, 3, 2),
(23, 3, 3),
(24, 3, 4),
(25, 3, 5),
(26, 3, 6),
(27, 3, 7),
(28, 3, 8),
(29, 3, 9),
(30, 3, 10),
(31, 4, 1),
(32, 4, 2),
(33, 4, 3),
(34, 4, 4),
(35, 4, 5),
(36, 4, 6),
(37, 5, 1),
(38, 5, 2),
(39, 5, 3),
(40, 5, 4),
(41, 5, 5),
(42, 5, 6),
(43, 5, 7),
(44, 5, 8),
(45, 5, 9),
(46, 5, 10),
(47, 5, 11),
(48, 5, 12),
(49, 5, 13),
(50, 5, 14);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `ulesek`
--

CREATE TABLE `ulesek` (
  `ules_id` int(11) NOT NULL,
  `sor_id` int(11) NOT NULL,
  `ules_szam` int(11) NOT NULL,
  `ules_tipus` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `ulesek`
--

INSERT INTO `ulesek` (`ules_id`, `sor_id`, `ules_szam`, `ules_tipus`) VALUES
(781, 1, 1, 'Normál'),
(782, 1, 2, 'Normál'),
(783, 1, 3, 'Normál'),
(784, 1, 4, 'Normál'),
(785, 1, 5, 'Normál'),
(786, 1, 6, 'Normál'),
(787, 1, 7, 'Normál'),
(788, 1, 8, 'Normál'),
(789, 1, 9, 'Normál'),
(790, 1, 10, 'Normál'),
(791, 1, 11, 'Normál'),
(792, 1, 12, 'Normál'),
(793, 1, 13, 'Normál'),
(794, 1, 14, 'Normál'),
(795, 2, 1, 'Normál'),
(796, 2, 2, 'Normál'),
(797, 2, 3, 'Normál'),
(798, 2, 4, 'Normál'),
(799, 2, 5, 'Normál'),
(800, 2, 6, 'Normál'),
(801, 2, 7, 'Normál'),
(802, 2, 8, 'Normál'),
(803, 2, 9, 'Normál'),
(804, 2, 10, 'Normál'),
(805, 2, 11, 'Normál'),
(806, 2, 12, 'Normál'),
(807, 2, 13, 'Normál'),
(808, 2, 14, 'Normál'),
(809, 2, 15, 'Normál'),
(810, 2, 16, 'Normál'),
(811, 3, 1, 'Normál'),
(812, 3, 2, 'Normál'),
(813, 3, 3, 'Normál'),
(814, 3, 4, 'Normál'),
(815, 3, 5, 'Normál'),
(816, 3, 6, 'Normál'),
(817, 3, 7, 'Normál'),
(818, 3, 8, 'Normál'),
(819, 3, 9, 'Normál'),
(820, 3, 10, 'Normál'),
(821, 3, 11, 'Normál'),
(822, 3, 12, 'Normál'),
(823, 3, 13, 'Normál'),
(824, 3, 14, 'Normál'),
(825, 3, 15, 'Normál'),
(826, 3, 16, 'Normál'),
(827, 4, 1, 'Normál'),
(828, 4, 2, 'Normál'),
(829, 4, 3, 'Normál'),
(830, 4, 4, 'Normál'),
(831, 4, 5, 'Normál'),
(832, 4, 6, 'Normál'),
(833, 4, 7, 'Normál'),
(834, 4, 8, 'Normál'),
(835, 4, 9, 'Normál'),
(836, 4, 10, 'Normál'),
(837, 4, 11, 'Normál'),
(838, 4, 12, 'Normál'),
(839, 4, 13, 'Normál'),
(840, 4, 14, 'Normál'),
(841, 4, 15, 'Normál'),
(842, 4, 16, 'Normál'),
(843, 5, 1, 'Normál'),
(844, 5, 2, 'Normál'),
(845, 5, 3, 'Normál'),
(846, 5, 4, 'Normál'),
(847, 5, 5, 'Normál'),
(848, 5, 6, 'Normál'),
(849, 5, 7, 'Normál'),
(850, 5, 8, 'Normál'),
(851, 5, 9, 'Normál'),
(852, 5, 10, 'Normál'),
(853, 5, 11, 'Normál'),
(854, 5, 12, 'Normál'),
(855, 5, 13, 'Normál'),
(856, 5, 14, 'Normál'),
(857, 5, 15, 'Normál'),
(858, 5, 16, 'Normál'),
(859, 6, 1, 'Normál'),
(860, 6, 2, 'Normál'),
(861, 6, 3, 'Normál'),
(862, 6, 4, 'Normál'),
(863, 6, 5, 'Normál'),
(864, 6, 6, 'Normál'),
(865, 6, 7, 'Normál'),
(866, 6, 8, 'Normál'),
(867, 6, 9, 'Normál'),
(868, 6, 10, 'Normál'),
(869, 6, 11, 'Normál'),
(870, 6, 12, 'Normál'),
(871, 6, 13, 'Normál'),
(872, 6, 14, 'Normál'),
(873, 6, 15, 'Normál'),
(874, 6, 16, 'Normál'),
(875, 7, 1, 'Normál'),
(876, 7, 2, 'Normál'),
(877, 7, 3, 'Normál'),
(878, 7, 4, 'Normál'),
(879, 7, 5, 'Normál'),
(880, 7, 6, 'Normál'),
(881, 7, 7, 'Normál'),
(882, 7, 8, 'Normál'),
(883, 7, 9, 'Normál'),
(884, 7, 10, 'Normál'),
(885, 7, 11, 'Normál'),
(886, 7, 12, 'Normál'),
(887, 7, 13, 'Normál'),
(888, 7, 14, 'Normál'),
(889, 7, 15, 'Normál'),
(890, 7, 16, 'Normál'),
(891, 8, 1, 'Normál'),
(892, 8, 2, 'Normál'),
(893, 8, 3, 'Normál'),
(894, 8, 4, 'Normál'),
(895, 8, 5, 'Normál'),
(896, 8, 6, 'Normál'),
(897, 8, 7, 'Normál'),
(898, 8, 8, 'Normál'),
(899, 8, 9, 'Normál'),
(900, 8, 10, 'Normál'),
(901, 8, 11, 'Normál'),
(902, 8, 12, 'Normál'),
(903, 8, 13, 'Normál'),
(904, 8, 14, 'Normál'),
(905, 8, 15, 'Normál'),
(906, 8, 16, 'Normál'),
(907, 9, 1, 'Normál'),
(908, 9, 2, 'Normál'),
(909, 9, 3, 'Normál'),
(910, 9, 4, 'Normál'),
(911, 9, 5, 'Normál'),
(912, 9, 6, 'Normál'),
(913, 9, 7, 'Normál'),
(914, 9, 8, 'Normál'),
(915, 9, 9, 'Normál'),
(916, 9, 10, 'Normál'),
(917, 9, 11, 'Normál'),
(918, 9, 12, 'Normál'),
(919, 9, 13, 'Normál'),
(920, 9, 14, 'Normál'),
(921, 10, 1, 'Normál'),
(922, 10, 2, 'Normál'),
(923, 10, 3, 'Normál'),
(924, 10, 4, 'Normál'),
(925, 10, 5, 'Normál'),
(926, 10, 6, 'Normál'),
(927, 10, 7, 'Normál'),
(928, 10, 8, 'Normál'),
(929, 10, 9, 'Normál'),
(930, 10, 10, 'Normál'),
(931, 10, 11, 'Normál'),
(932, 10, 12, 'Normál'),
(933, 10, 13, 'Normál'),
(934, 10, 14, 'Normál'),
(935, 11, 1, 'Normál'),
(936, 11, 2, 'Normál'),
(937, 11, 3, 'Normál'),
(938, 11, 4, 'Normál'),
(939, 11, 5, 'Normál'),
(940, 11, 6, 'Normál'),
(941, 11, 7, 'Normál'),
(942, 11, 8, 'Normál'),
(943, 11, 9, 'Normál'),
(944, 11, 10, 'Normál'),
(945, 11, 11, 'Normál'),
(946, 11, 12, 'Normál'),
(947, 11, 13, 'Normál'),
(948, 11, 14, 'Normál'),
(949, 12, 1, 'Normál'),
(950, 12, 2, 'Normál'),
(951, 12, 3, 'Normál'),
(952, 12, 4, 'Normál'),
(953, 12, 5, 'Normál'),
(954, 12, 6, 'Normál'),
(955, 12, 7, 'Normál'),
(956, 12, 8, 'Normál'),
(957, 12, 9, 'Normál'),
(958, 12, 10, 'Normál'),
(959, 12, 11, 'Normál'),
(960, 12, 12, 'Normál'),
(961, 12, 13, 'Normál'),
(962, 12, 14, 'Normál'),
(963, 12, 15, 'Normál'),
(964, 12, 16, 'Normál'),
(965, 13, 1, 'Normál'),
(966, 13, 2, 'Normál'),
(967, 13, 3, 'Normál'),
(968, 13, 4, 'Normál'),
(969, 13, 5, 'Normál'),
(970, 13, 6, 'Normál'),
(971, 13, 7, 'Normál'),
(972, 13, 8, 'Normál'),
(973, 13, 9, 'Normál'),
(974, 13, 10, 'Normál'),
(975, 13, 11, 'Normál'),
(976, 13, 12, 'Normál'),
(977, 13, 13, 'Normál'),
(978, 13, 14, 'Normál'),
(979, 13, 15, 'Normál'),
(980, 13, 16, 'Normál'),
(981, 14, 1, 'Normál'),
(982, 14, 2, 'Normál'),
(983, 14, 3, 'Normál'),
(984, 14, 4, 'Normál'),
(985, 14, 5, 'Normál'),
(986, 14, 6, 'Normál'),
(987, 14, 7, 'Normál'),
(988, 14, 8, 'Normál'),
(989, 14, 9, 'Normál'),
(990, 14, 10, 'Normál'),
(991, 14, 11, 'Normál'),
(992, 14, 12, 'Normál'),
(993, 14, 13, 'Normál'),
(994, 14, 14, 'Normál'),
(995, 14, 15, 'Normál'),
(996, 14, 16, 'Normál'),
(997, 15, 1, 'Normál'),
(998, 15, 2, 'Normál'),
(999, 15, 3, 'Normál'),
(1000, 15, 4, 'Normál'),
(1001, 15, 5, 'Normál'),
(1002, 15, 6, 'Normál'),
(1003, 15, 7, 'Normál'),
(1004, 15, 8, 'Normál'),
(1005, 15, 9, 'Normál'),
(1006, 15, 10, 'Normál'),
(1007, 15, 11, 'Normál'),
(1008, 15, 12, 'Normál'),
(1009, 15, 13, 'Normál'),
(1010, 15, 14, 'Normál'),
(1011, 15, 15, 'Normál'),
(1012, 15, 16, 'Normál'),
(1013, 16, 1, 'Normál'),
(1014, 16, 2, 'Normál'),
(1015, 16, 3, 'Normál'),
(1016, 16, 4, 'Normál'),
(1017, 16, 5, 'Normál'),
(1018, 16, 6, 'Normál'),
(1019, 16, 7, 'Normál'),
(1020, 16, 8, 'Normál'),
(1021, 16, 9, 'Normál'),
(1022, 16, 10, 'Normál'),
(1023, 16, 11, 'Normál'),
(1024, 16, 12, 'Normál'),
(1025, 16, 13, 'Normál'),
(1026, 16, 14, 'Normál'),
(1027, 16, 15, 'Normál'),
(1028, 16, 16, 'Normál'),
(1029, 17, 1, 'Normál'),
(1030, 17, 2, 'Normál'),
(1031, 17, 3, 'Normál'),
(1032, 17, 4, 'Normál'),
(1033, 17, 5, 'Normál'),
(1034, 17, 6, 'Normál'),
(1035, 17, 7, 'Normál'),
(1036, 17, 8, 'Normál'),
(1037, 17, 9, 'Normál'),
(1038, 17, 10, 'Normál'),
(1039, 17, 11, 'Normál'),
(1040, 17, 12, 'Normál'),
(1041, 17, 13, 'Normál'),
(1042, 17, 14, 'Normál'),
(1043, 17, 15, 'Normál'),
(1044, 17, 16, 'Normál'),
(1045, 18, 1, 'Normál'),
(1046, 18, 2, 'Normál'),
(1047, 18, 3, 'Normál'),
(1048, 18, 4, 'Normál'),
(1049, 18, 5, 'Normál'),
(1050, 18, 6, 'Normál'),
(1051, 18, 7, 'Normál'),
(1052, 18, 8, 'Normál'),
(1053, 18, 9, 'Normál'),
(1054, 18, 10, 'Normál'),
(1055, 18, 11, 'Normál'),
(1056, 18, 12, 'Normál'),
(1057, 18, 13, 'Normál'),
(1058, 18, 14, 'Normál'),
(1059, 18, 15, 'Normál'),
(1060, 18, 16, 'Normál'),
(1061, 19, 1, 'Normál'),
(1062, 19, 2, 'Normál'),
(1063, 19, 3, 'Normál'),
(1064, 19, 4, 'Normál'),
(1065, 19, 5, 'Normál'),
(1066, 19, 6, 'Normál'),
(1067, 19, 7, 'Normál'),
(1068, 19, 8, 'Normál'),
(1069, 19, 9, 'Normál'),
(1070, 19, 10, 'Normál'),
(1071, 19, 11, 'Normál'),
(1072, 19, 12, 'Normál'),
(1073, 19, 13, 'Normál'),
(1074, 19, 14, 'Normál'),
(1075, 20, 1, 'Normál'),
(1076, 20, 2, 'Normál'),
(1077, 20, 3, 'Normál'),
(1078, 20, 4, 'Normál'),
(1079, 20, 5, 'Normál'),
(1080, 20, 6, 'Normál'),
(1081, 20, 7, 'Normál'),
(1082, 20, 8, 'Normál'),
(1083, 20, 9, 'Normál'),
(1084, 20, 10, 'Normál'),
(1085, 20, 11, 'Normál'),
(1086, 20, 12, 'Normál'),
(1087, 20, 13, 'Normál'),
(1088, 20, 14, 'Normál'),
(1089, 21, 1, 'Normál'),
(1090, 21, 2, 'Normál'),
(1091, 21, 3, 'Normál'),
(1092, 21, 4, 'Normál'),
(1093, 21, 5, 'Normál'),
(1094, 21, 6, 'Normál'),
(1095, 21, 7, 'Normál'),
(1096, 21, 8, 'Normál'),
(1097, 21, 9, 'Normál'),
(1098, 21, 10, 'Normál'),
(1099, 21, 11, 'Normál'),
(1100, 21, 12, 'Normál'),
(1101, 21, 13, 'Normál'),
(1102, 21, 14, 'Normál'),
(1103, 22, 1, 'Normál'),
(1104, 22, 2, 'Normál'),
(1105, 22, 3, 'Normál'),
(1106, 22, 4, 'Normál'),
(1107, 22, 5, 'Normál'),
(1108, 22, 6, 'Normál'),
(1109, 22, 7, 'Normál'),
(1110, 22, 8, 'Normál'),
(1111, 22, 9, 'Normál'),
(1112, 22, 10, 'Normál'),
(1113, 22, 11, 'Normál'),
(1114, 22, 12, 'Normál'),
(1115, 22, 13, 'Normál'),
(1116, 22, 14, 'Normál'),
(1117, 22, 15, 'Normál'),
(1118, 22, 16, 'Normál'),
(1119, 23, 1, 'Normál'),
(1120, 23, 2, 'Normál'),
(1121, 23, 3, 'Normál'),
(1122, 23, 4, 'Normál'),
(1123, 23, 5, 'Normál'),
(1124, 23, 6, 'Normál'),
(1125, 23, 7, 'Normál'),
(1126, 23, 8, 'Normál'),
(1127, 23, 9, 'Normál'),
(1128, 23, 10, 'Normál'),
(1129, 23, 11, 'Normál'),
(1130, 23, 12, 'Normál'),
(1131, 23, 13, 'Normál'),
(1132, 23, 14, 'Normál'),
(1133, 23, 15, 'Normál'),
(1134, 23, 16, 'Normál'),
(1135, 24, 1, 'Normál'),
(1136, 24, 2, 'Normál'),
(1137, 24, 3, 'Normál'),
(1138, 24, 4, 'Normál'),
(1139, 24, 5, 'Normál'),
(1140, 24, 6, 'Normál'),
(1141, 24, 7, 'Normál'),
(1142, 24, 8, 'Normál'),
(1143, 24, 9, 'Normál'),
(1144, 24, 10, 'Normál'),
(1145, 24, 11, 'Normál'),
(1146, 24, 12, 'Normál'),
(1147, 24, 13, 'Normál'),
(1148, 24, 14, 'Normál'),
(1149, 24, 15, 'Normál'),
(1150, 24, 16, 'Normál'),
(1151, 25, 1, 'Normál'),
(1152, 25, 2, 'Normál'),
(1153, 25, 3, 'Normál'),
(1154, 25, 4, 'Normál'),
(1155, 25, 5, 'Normál'),
(1156, 25, 6, 'Normál'),
(1157, 25, 7, 'Normál'),
(1158, 25, 8, 'Normál'),
(1159, 25, 9, 'Normál'),
(1160, 25, 10, 'Normál'),
(1161, 25, 11, 'Normál'),
(1162, 25, 12, 'Normál'),
(1163, 25, 13, 'Normál'),
(1164, 25, 14, 'Normál'),
(1165, 25, 15, 'Normál'),
(1166, 25, 16, 'Normál'),
(1167, 26, 1, 'Normál'),
(1168, 26, 2, 'Normál'),
(1169, 26, 3, 'Normál'),
(1170, 26, 4, 'Normál'),
(1171, 26, 5, 'Normál'),
(1172, 26, 6, 'Normál'),
(1173, 26, 7, 'Normál'),
(1174, 26, 8, 'Normál'),
(1175, 26, 9, 'Normál'),
(1176, 26, 10, 'Normál'),
(1177, 26, 11, 'Normál'),
(1178, 26, 12, 'Normál'),
(1179, 26, 13, 'Normál'),
(1180, 26, 14, 'Normál'),
(1181, 26, 15, 'Normál'),
(1182, 26, 16, 'Normál'),
(1183, 27, 1, 'Normál'),
(1184, 27, 2, 'Normál'),
(1185, 27, 3, 'Normál'),
(1186, 27, 4, 'Normál'),
(1187, 27, 5, 'Normál'),
(1188, 27, 6, 'Normál'),
(1189, 27, 7, 'Normál'),
(1190, 27, 8, 'Normál'),
(1191, 27, 9, 'Normál'),
(1192, 27, 10, 'Normál'),
(1193, 27, 11, 'Normál'),
(1194, 27, 12, 'Normál'),
(1195, 27, 13, 'Normál'),
(1196, 27, 14, 'Normál'),
(1197, 27, 15, 'Normál'),
(1198, 27, 16, 'Normál'),
(1199, 28, 1, 'Normál'),
(1200, 28, 2, 'Normál'),
(1201, 28, 3, 'Normál'),
(1202, 28, 4, 'Normál'),
(1203, 28, 5, 'Normál'),
(1204, 28, 6, 'Normál'),
(1205, 28, 7, 'Normál'),
(1206, 28, 8, 'Normál'),
(1207, 28, 9, 'Normál'),
(1208, 28, 10, 'Normál'),
(1209, 28, 11, 'Normál'),
(1210, 28, 12, 'Normál'),
(1211, 28, 13, 'Normál'),
(1212, 28, 14, 'Normál'),
(1213, 28, 15, 'Normál'),
(1214, 28, 16, 'Normál'),
(1215, 29, 1, 'Normál'),
(1216, 29, 2, 'Normál'),
(1217, 29, 3, 'Normál'),
(1218, 29, 4, 'Normál'),
(1219, 29, 5, 'Normál'),
(1220, 29, 6, 'Normál'),
(1221, 29, 7, 'Normál'),
(1222, 29, 8, 'Normál'),
(1223, 29, 9, 'Normál'),
(1224, 29, 10, 'Normál'),
(1225, 29, 11, 'Normál'),
(1226, 29, 12, 'Normál'),
(1227, 29, 13, 'Normál'),
(1228, 29, 14, 'Normál'),
(1229, 30, 1, 'Normál'),
(1230, 30, 2, 'Normál'),
(1231, 30, 3, 'Normál'),
(1232, 30, 4, 'Normál'),
(1233, 30, 5, 'Normál'),
(1234, 30, 6, 'Normál'),
(1235, 30, 7, 'Normál'),
(1236, 30, 8, 'Normál'),
(1237, 30, 9, 'Normál'),
(1238, 30, 10, 'Normál'),
(1239, 30, 11, 'Normál'),
(1240, 30, 12, 'Normál'),
(1241, 30, 13, 'Normál'),
(1242, 30, 14, 'Normál'),
(1243, 31, 1, 'Normál'),
(1244, 31, 2, 'Normál'),
(1245, 31, 3, 'Normál'),
(1246, 31, 4, 'Normál'),
(1247, 31, 5, 'Normál'),
(1248, 31, 6, 'Normál'),
(1249, 31, 7, 'Normál'),
(1250, 31, 8, 'Normál'),
(1251, 32, 1, 'Normál'),
(1252, 32, 2, 'Normál'),
(1253, 32, 3, 'Normál'),
(1254, 32, 4, 'Normál'),
(1255, 32, 5, 'Normál'),
(1256, 32, 6, 'Normál'),
(1257, 32, 7, 'Normál'),
(1258, 32, 8, 'Normál'),
(1259, 32, 9, 'Normál'),
(1260, 32, 10, 'Normál'),
(1261, 33, 1, 'Normál'),
(1262, 33, 2, 'Normál'),
(1263, 33, 3, 'Normál'),
(1264, 33, 4, 'Normál'),
(1265, 33, 5, 'Normál'),
(1266, 33, 6, 'Normál'),
(1267, 33, 7, 'Normál'),
(1268, 33, 8, 'Normál'),
(1269, 33, 9, 'Normál'),
(1270, 33, 10, 'Normál'),
(1271, 34, 1, 'Normál'),
(1272, 34, 2, 'Normál'),
(1273, 34, 3, 'Normál'),
(1274, 34, 4, 'Normál'),
(1275, 34, 5, 'Normál'),
(1276, 34, 6, 'Normál'),
(1277, 34, 7, 'Normál'),
(1278, 34, 8, 'Normál'),
(1279, 34, 9, 'Normál'),
(1280, 34, 10, 'Normál'),
(1281, 35, 1, 'Normál'),
(1282, 35, 2, 'Normál'),
(1283, 35, 3, 'Normál'),
(1284, 35, 4, 'Normál'),
(1285, 35, 5, 'Normál'),
(1286, 35, 6, 'Normál'),
(1287, 35, 7, 'Normál'),
(1288, 35, 8, 'Normál'),
(1289, 35, 9, 'Normál'),
(1290, 35, 10, 'Normál'),
(1291, 36, 1, 'Normál'),
(1292, 36, 2, 'Normál'),
(1293, 36, 3, 'Normál'),
(1294, 36, 4, 'Normál'),
(1295, 36, 5, 'Normál'),
(1296, 36, 6, 'Normál'),
(1297, 36, 7, 'Normál'),
(1298, 36, 8, 'Normál'),
(1299, 37, 1, 'Normál'),
(1300, 37, 2, 'Normál'),
(1301, 37, 3, 'Normál'),
(1302, 37, 4, 'Normál'),
(1303, 37, 5, 'Normál'),
(1304, 37, 6, 'Normál'),
(1305, 37, 7, 'Normál'),
(1306, 37, 8, 'Normál'),
(1307, 37, 9, 'Normál'),
(1308, 37, 10, 'Normál'),
(1309, 37, 11, 'Normál'),
(1310, 37, 12, 'Normál'),
(1311, 37, 13, 'Normál'),
(1312, 37, 14, 'Normál'),
(1313, 37, 15, 'Normál'),
(1314, 37, 16, 'Normál'),
(1315, 37, 17, 'Normál'),
(1316, 38, 1, 'Normál'),
(1317, 38, 2, 'Normál'),
(1318, 38, 3, 'Normál'),
(1319, 38, 4, 'Normál'),
(1320, 38, 5, 'Normál'),
(1321, 38, 6, 'Normál'),
(1322, 38, 7, 'Normál'),
(1323, 38, 8, 'Normál'),
(1324, 38, 9, 'Normál'),
(1325, 38, 10, 'Normál'),
(1326, 38, 11, 'Normál'),
(1327, 38, 12, 'Normál'),
(1328, 38, 13, 'Normál'),
(1329, 38, 14, 'Normál'),
(1330, 38, 15, 'Normál'),
(1331, 38, 16, 'Normál'),
(1332, 38, 17, 'Normál'),
(1333, 39, 1, 'Normál'),
(1334, 39, 2, 'Normál'),
(1335, 39, 3, 'Normál'),
(1336, 39, 4, 'Normál'),
(1337, 39, 5, 'Normál'),
(1338, 39, 6, 'Normál'),
(1339, 39, 7, 'Normál'),
(1340, 39, 8, 'Normál'),
(1341, 39, 9, 'Normál'),
(1342, 39, 10, 'Normál'),
(1343, 39, 11, 'Normál'),
(1344, 39, 12, 'Normál'),
(1345, 39, 13, 'Normál'),
(1346, 39, 14, 'Normál'),
(1347, 39, 15, 'Normál'),
(1348, 39, 16, 'Normál'),
(1349, 39, 17, 'Normál'),
(1350, 39, 18, 'Normál'),
(1351, 39, 19, 'Normál'),
(1352, 40, 1, 'Normál'),
(1353, 40, 2, 'Normál'),
(1354, 40, 3, 'Normál'),
(1355, 40, 4, 'Normál'),
(1356, 40, 5, 'Normál'),
(1357, 40, 6, 'Normál'),
(1358, 40, 7, 'Normál'),
(1359, 40, 8, 'Normál'),
(1360, 40, 9, 'Normál'),
(1361, 40, 10, 'Normál'),
(1362, 40, 11, 'Normál'),
(1363, 40, 12, 'Normál'),
(1364, 40, 13, 'Normál'),
(1365, 40, 14, 'Normál'),
(1366, 40, 15, 'Normál'),
(1367, 40, 16, 'Normál'),
(1368, 40, 17, 'Normál'),
(1369, 40, 18, 'Normál'),
(1370, 40, 19, 'Normál'),
(1371, 41, 1, 'Normál'),
(1372, 41, 2, 'Normál'),
(1373, 41, 3, 'Normál'),
(1374, 41, 4, 'Normál'),
(1375, 41, 5, 'Normál'),
(1376, 41, 6, 'Normál'),
(1377, 41, 7, 'Normál'),
(1378, 41, 8, 'Normál'),
(1379, 41, 9, 'Normál'),
(1380, 41, 10, 'Normál'),
(1381, 41, 11, 'Normál'),
(1382, 41, 12, 'Normál'),
(1383, 41, 13, 'Normál'),
(1384, 41, 14, 'Normál'),
(1385, 41, 15, 'Normál'),
(1386, 41, 16, 'Normál'),
(1387, 41, 17, 'Normál'),
(1388, 41, 18, 'Normál'),
(1389, 41, 19, 'Normál'),
(1390, 42, 1, 'Normál'),
(1391, 42, 2, 'Normál'),
(1392, 42, 3, 'Normál'),
(1393, 42, 4, 'Normál'),
(1394, 42, 5, 'Normál'),
(1395, 42, 6, 'Normál'),
(1396, 42, 7, 'Normál'),
(1397, 42, 8, 'Normál'),
(1398, 42, 9, 'Normál'),
(1399, 42, 10, 'Normál'),
(1400, 42, 11, 'Normál'),
(1401, 42, 12, 'Normál'),
(1402, 42, 13, 'Normál'),
(1403, 42, 14, 'Normál'),
(1404, 42, 15, 'Normál'),
(1405, 42, 16, 'Normál'),
(1406, 42, 17, 'Normál'),
(1407, 42, 18, 'Normál'),
(1408, 42, 19, 'Normál'),
(1409, 43, 1, 'Normál'),
(1410, 43, 2, 'Normál'),
(1411, 43, 3, 'Normál'),
(1412, 43, 4, 'Normál'),
(1413, 43, 5, 'Normál'),
(1414, 43, 6, 'Normál'),
(1415, 43, 7, 'Normál'),
(1416, 43, 8, 'Normál'),
(1417, 43, 9, 'Normál'),
(1418, 43, 10, 'Normál'),
(1419, 43, 11, 'Normál'),
(1420, 43, 12, 'Normál'),
(1421, 43, 13, 'Normál'),
(1422, 43, 14, 'Normál'),
(1423, 43, 15, 'Normál'),
(1424, 43, 16, 'Normál'),
(1425, 43, 17, 'Normál'),
(1426, 43, 18, 'Normál'),
(1427, 43, 19, 'Normál'),
(1428, 44, 1, 'Normál'),
(1429, 44, 2, 'Normál'),
(1430, 44, 3, 'Normál'),
(1431, 44, 4, 'Normál'),
(1432, 44, 5, 'Normál'),
(1433, 44, 6, 'Normál'),
(1434, 44, 7, 'Normál'),
(1435, 44, 8, 'Normál'),
(1436, 44, 9, 'Normál'),
(1437, 44, 10, 'Normál'),
(1438, 44, 11, 'Normál'),
(1439, 44, 12, 'Normál'),
(1440, 44, 13, 'Normál'),
(1441, 44, 14, 'Normál'),
(1442, 44, 15, 'Normál'),
(1443, 44, 16, 'Normál'),
(1444, 44, 17, 'Normál'),
(1445, 44, 18, 'Normál'),
(1446, 44, 19, 'Normál'),
(1447, 45, 1, 'Normál'),
(1448, 45, 2, 'Normál'),
(1449, 45, 3, 'Normál'),
(1450, 45, 4, 'Normál'),
(1451, 45, 5, 'Normál'),
(1452, 45, 6, 'Normál'),
(1453, 45, 7, 'Normál'),
(1454, 45, 8, 'Normál'),
(1455, 45, 9, 'Normál'),
(1456, 45, 10, 'Normál'),
(1457, 45, 11, 'Normál'),
(1458, 45, 12, 'Normál'),
(1459, 45, 13, 'Normál'),
(1460, 45, 14, 'Normál'),
(1461, 45, 15, 'Normál'),
(1462, 45, 16, 'Normál'),
(1463, 45, 17, 'Normál'),
(1464, 45, 18, 'Normál'),
(1465, 45, 19, 'Normál'),
(1466, 46, 1, 'Normál'),
(1467, 46, 2, 'Normál'),
(1468, 46, 3, 'Normál'),
(1469, 46, 4, 'Normál'),
(1470, 46, 5, 'Normál'),
(1471, 46, 6, 'Normál'),
(1472, 46, 7, 'Normál'),
(1473, 46, 8, 'Normál'),
(1474, 46, 9, 'Normál'),
(1475, 46, 10, 'Normál'),
(1476, 46, 11, 'Normál'),
(1477, 46, 12, 'Normál'),
(1478, 46, 13, 'Normál'),
(1479, 46, 14, 'Normál'),
(1480, 46, 15, 'Normál'),
(1481, 46, 16, 'Normál'),
(1482, 46, 17, 'Normál'),
(1483, 46, 18, 'Normál'),
(1484, 46, 19, 'Normál'),
(1485, 47, 1, 'Normál'),
(1486, 47, 2, 'Normál'),
(1487, 47, 3, 'Normál'),
(1488, 47, 4, 'Normál'),
(1489, 47, 5, 'Normál'),
(1490, 47, 6, 'Normál'),
(1491, 47, 7, 'Normál'),
(1492, 47, 8, 'Normál'),
(1493, 47, 9, 'Normál'),
(1494, 47, 10, 'Normál'),
(1495, 47, 11, 'Normál'),
(1496, 47, 12, 'Normál'),
(1497, 47, 13, 'Normál'),
(1498, 47, 14, 'Normál'),
(1499, 47, 15, 'Normál'),
(1500, 47, 16, 'Normál'),
(1501, 47, 17, 'Normál'),
(1502, 47, 18, 'Normál'),
(1503, 47, 19, 'Normál'),
(1504, 48, 1, 'Normál'),
(1505, 48, 2, 'Normál'),
(1506, 48, 3, 'Normál'),
(1507, 48, 4, 'Normál'),
(1508, 48, 5, 'Normál'),
(1509, 48, 6, 'Normál'),
(1510, 48, 7, 'Normál'),
(1511, 48, 8, 'Normál'),
(1512, 48, 9, 'Normál'),
(1513, 48, 10, 'Normál'),
(1514, 48, 11, 'Normál'),
(1515, 48, 12, 'Normál'),
(1516, 48, 13, 'Normál'),
(1517, 48, 14, 'Normál'),
(1518, 48, 15, 'Normál'),
(1519, 48, 16, 'Normál'),
(1520, 48, 17, 'Normál'),
(1521, 48, 18, 'Normál'),
(1522, 48, 19, 'Normál'),
(1523, 49, 1, 'Normál'),
(1524, 49, 2, 'Normál'),
(1525, 49, 3, 'Normál'),
(1526, 49, 4, 'Normál'),
(1527, 49, 5, 'Normál'),
(1528, 49, 6, 'Normál'),
(1529, 49, 7, 'Normál'),
(1530, 49, 8, 'Normál'),
(1531, 49, 9, 'Normál'),
(1532, 49, 10, 'Normál'),
(1533, 49, 11, 'Normál'),
(1534, 49, 12, 'Normál'),
(1535, 49, 13, 'Normál'),
(1536, 49, 14, 'Normál'),
(1537, 49, 15, 'Normál'),
(1538, 49, 16, 'Normál'),
(1539, 49, 17, 'Normál'),
(1540, 49, 18, 'Normál'),
(1541, 49, 19, 'Normál'),
(1542, 50, 1, 'Normál'),
(1543, 50, 2, 'Normál'),
(1544, 50, 3, 'Normál'),
(1545, 50, 4, 'Normál'),
(1546, 50, 5, 'Normál'),
(1547, 50, 6, 'Normál'),
(1548, 50, 7, 'Normál'),
(1549, 50, 8, 'Normál'),
(1550, 50, 9, 'Normál'),
(1551, 50, 10, 'Normál'),
(1552, 50, 11, 'Normál'),
(1553, 50, 12, 'Normál'),
(1554, 50, 13, 'Normál'),
(1555, 50, 14, 'Normál'),
(1556, 50, 15, 'Normál'),
(1557, 50, 16, 'Normál'),
(1558, 50, 17, 'Normál'),
(1559, 50, 18, 'Normál'),
(1560, 50, 19, 'Normál');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `vetitesek`
--

CREATE TABLE `vetitesek` (
  `vetites_id` int(11) NOT NULL,
  `film_id` int(11) NOT NULL,
  `terem_id` int(11) NOT NULL,
  `kezdes` datetime NOT NULL,
  `befejezes` datetime NOT NULL,
  `jegyar` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `vetitesek`
--

INSERT INTO `vetitesek` (`vetites_id`, `film_id`, `terem_id`, `kezdes`, `befejezes`, `jegyar`) VALUES
(1, 1, 1, '2027-06-12 15:00:00', '2027-06-12 16:35:00', 3375.00),
(2, 2, 2, '2027-06-15 08:00:00', '2027-06-15 09:45:00', 3600.00),
(3, 3, 3, '2027-06-16 12:00:00', '2027-06-16 13:50:00', 3150.00),
(4, 4, 4, '2027-06-20 19:00:00', '2027-06-20 20:25:00', 2000.00),
(5, 5, 5, '2027-06-22 22:00:00', '2027-06-23 00:10:00', 4500.00),
(16, 6, 1, '2027-06-13 11:00:00', '2027-06-13 14:45:00', 3100.00),
(17, 7, 2, '2027-06-14 16:30:00', '2027-06-14 18:05:00', 3900.00),
(18, 8, 3, '2027-06-19 19:00:00', '2027-06-19 21:05:00', 4200.00),
(19, 9, 4, '2027-06-21 13:00:00', '2027-06-21 14:50:00', 3750.00),
(20, 10, 5, '2027-06-20 07:00:00', '2027-06-20 08:40:00', 4100.00);

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `filmek`
--
ALTER TABLE `filmek`
  ADD PRIMARY KEY (`film_id`);

--
-- A tábla indexei `foglalt_helyek`
--
ALTER TABLE `foglalt_helyek`
  ADD PRIMARY KEY (`foglalas_id`),
  ADD UNIQUE KEY `egyedi_vetites_ules` (`vetites_id`,`ules_id`),
  ADD KEY `ules_id` (`ules_id`);

--
-- A tábla indexei `mozik`
--
ALTER TABLE `mozik`
  ADD PRIMARY KEY (`mozi_id`);

--
-- A tábla indexei `mozitermek`
--
ALTER TABLE `mozitermek`
  ADD PRIMARY KEY (`terem_id`);

--
-- A tábla indexei `regisztracio`
--
ALTER TABLE `regisztracio`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `emailcim` (`emailcim`),
  ADD UNIQUE KEY `telszam_egyedi` (`telszam`);

--
-- A tábla indexei `sorok`
--
ALTER TABLE `sorok`
  ADD PRIMARY KEY (`sor_id`),
  ADD KEY `terem_id` (`terem_id`);

--
-- A tábla indexei `ulesek`
--
ALTER TABLE `ulesek`
  ADD PRIMARY KEY (`ules_id`),
  ADD KEY `sor_id` (`sor_id`);

--
-- A tábla indexei `vetitesek`
--
ALTER TABLE `vetitesek`
  ADD PRIMARY KEY (`vetites_id`),
  ADD KEY `film_id` (`film_id`),
  ADD KEY `terem_id` (`terem_id`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `filmek`
--
ALTER TABLE `filmek`
  MODIFY `film_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT a táblához `foglalt_helyek`
--
ALTER TABLE `foglalt_helyek`
  MODIFY `foglalas_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT a táblához `mozik`
--
ALTER TABLE `mozik`
  MODIFY `mozi_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT a táblához `mozitermek`
--
ALTER TABLE `mozitermek`
  MODIFY `terem_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT a táblához `regisztracio`
--
ALTER TABLE `regisztracio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT a táblához `sorok`
--
ALTER TABLE `sorok`
  MODIFY `sor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT a táblához `ulesek`
--
ALTER TABLE `ulesek`
  MODIFY `ules_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1561;

--
-- AUTO_INCREMENT a táblához `vetitesek`
--
ALTER TABLE `vetitesek`
  MODIFY `vetites_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
