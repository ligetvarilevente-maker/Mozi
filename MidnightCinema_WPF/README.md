# Midnight Cinema – WPF Admin

A webes adminfelülethez illeszkedő, magyar nyelvű, sötét-arany asztali alkalmazás. A már meglévő `mozi` MySQL/MariaDB adatbázist használja, közvetlenül, a Node.js szerver indítása nélkül. A kód a megadott C# ADO.NET mintára épül (MySqlConnection, MySqlCommand, DataTable, DataGrid), az adatbázis-műveletek aszinkronok.

## Indítás Visual Studio-ban (Windows)

1. Csomagold ki a teljes ZIP-et egy mappába.
2. A Visual Studio Installerben legyen telepítve a **.NET desktop development / .NET asztali fejlesztés** munkaterhelés, valamint a .NET 8 SDK. A projekthez Visual Studio 2022 17.8 vagy újabb használható; szükség esetén frissítsd a Visual Studio-t. A .NET 8 célkeretrendszert az iskolai VS 2022 kompatibilitás miatt választottuk; éles használathoz támogatott .NET-verzió ajánlott.
3. Indítsd el a helyi MySQL/MariaDB szervert (például XAMPP vagy Laragon).
4. Ha még nincs meg a `mozi` adatbázis, phpMyAdminban hozz létre egy `mozi` nevű adatbázist, válaszd ki, majd importáld a saját `moziminden(1).sql` fájlodat. Ha már a weboldal ugyanazt az adatbázist használja, NEM kell újra importálni. A ZIP nem tartalmazza a jelszavakat és személyes adatokat tároló eredeti SQL dump másolatát.
5. Nyisd meg a `MidnightCinema.sln` fájlt. A `WpfApp.csproj` tartalmazza a MySqlConnector **2.6.2** NuGet-hivatkozást. A Visual Studio az első fordításkor automatikusan letölti a csomagot (internet szükséges). Ha nem, jobb kattintás a Solution-re → Restore NuGet Packages. Nem kell telepíteni a MySql.Data csomagot.
6. A `WpfApp/appsettings.json` alapértelmezésben a következő kapcsolatra van állítva: `server=localhost;port=3306;user=root;password=;database=mozi;`. Ha nálad eltér, módosítsd a fájlt, majd fordítsd újra. Alternatívaként a `MIDNIGHT_DB_CONNECTION` környezeti változóval is megadható a kapcsolat; ez felülírja a JSON-t. Ha a `bin` mappából indítod az EXE-t, az ott található appsettings.json érvényes.
7. F5 vagy Ctrl+F5. A belépéshez a meglévő `regisztracio` tábla egyik `admin` szerepkörű fiókjának e-mail-címe és jelszava szükséges. A normál `user` fiókok nem léphetnek be.

Parancssori fordítás Windows alatt (a megoldás mappájában):

```powershell
dotnet restore MidnightCinema.sln
dotnet build MidnightCinema.sln -c Debug
dotnet run --project WpfApp/WpfApp.csproj
```

## Funkciók

- **Felhasználók:** listázás, keresés minden megjelenített oszlopban, szűrés szerepkör és születési év szerint, rendezés név/regisztráció/ID szerint; név, e-mail, telefon, születési dátum és szerepkör szerkesztése; törlés. Jelszó nem jelenik meg a listában, és nem szerkeszthető. Új fiók a webes regisztrációból hozható létre, ahogy a webes adminfelületnél is. A saját adminfiók törlése és saját szerepkör visszavonása tiltott.
- **Filmek:** listázás, keresés, műfaj/korhatár szűrés, ID/cím/játékidő/korhatár rendezés, új film felvétele, szerkesztés és törlés. Törlésnél a program ellenőrzi a vetítéseket és foglalásokat. Ha vannak, a megerősítés pontosan jelzi, hogy az igen gomb azokat is törli. A törlés egy tranzakcióban történik. Még használat előtt készíts adatbázis-mentést.
- **Büfétermékek:** listázás, keresés, kategória/méret szűrés, ID/név/ár rendezés, új termék felvétele, módosítás, törlés, kép URL szerkesztése. Kategóriaértékek az eredeti adatbázis szerint: `sos`, `ital`, `szosz`, `edes`. A külön `menu` tábla nem része a három kért adminmodulnak.
- Minden oszlop rendezhető a táblázat fejlécére kattintva. A szűrők törlése visszaállítja az alapértelmezett rendezést. A Frissítés gomb az adatbázisból tölti újra az aktuális listát és a három számlálót.
- A keresés kis-/nagybetűtől és ékezetektől független, a szűrők kombinálhatók.
- A mentés és törlés után automatikus frissítés történik; ha a weboldalon közben módosul valami, a Frissítés gombbal olvasható be.

## Adatbázis-kompatibilitás

A feltöltött SQL dump alapján a `bufe_termek.id` mező nem elsődleges kulcs és nem AUTO_INCREMENT. Ezért a WPF új büfétermék felvételekor megvizsgálja az oszlopot; ha nem automatikus, a következő ID-t `MAX(id)+1` alapján, sorosítható tranzakcióban állapítja meg. Ha már AUTO_INCREMENT-es, az adatbázis osztja ki az azonosítót. Meglévő duplikált ID esetén a több rekordot érintő módosítás vagy törlés visszavonásra kerül. Az alkalmazás induláskor nem futtat DDL-t és nem módosít táblaszerkezetet.

A közös adatbázis módosítása valódi változás, nem demó. A filmek és a vetítések összekapcsolását az alkalmazás figyelembe veszi; az eredeti dump nem deklarál idegen kulcsokat. Más, párhuzamosan működő kliens is módosíthatja az adatokat, ezért éles többklienses rendszerben adatbázis-szintű kulcsok és szerveroldali API-jogosultságok szükségesek.

## Fájlok

- `App.xaml` / `App.xaml.cs` – alkalmazás, közös erőforrások, magyar kultúra.
- `Theme.xaml` – Midnight Cinema színpaletta, gombok, mezők, táblázat és navigáció.
- `LoginWindow.xaml` / `.cs` – admin belépés, hibakezelés.
- `MainWindow.xaml` / `.cs` – adminpanel, navigáció, keresés, szűrés, rendezés, adatkezelés.
- `EditWindow.xaml` / `.cs` – közös, mezőnkénti validációval ellátott szerkesztő ablak.
- `Sections.cs` – a három tábla oszlopainak, szűrőinek, rendezéseinek és szerkeszthető mezőinek leírása.
- `Database.cs` – MySqlConnector, paraméterezett SQL, tranzakciók, jogosultság-ellenőrzés, hibaüzenetek.
- `appsettings.json` – helyi adatbázis-kapcsolat.

## Biztonsági megjegyzés

A meglévő webes szerver és SQL dump nyers jelszavakat használ, ezért az alkalmazás pontos, kis-/nagybetűérzékeny összehasonlítással kompatibilis velük. A jelszót nem naplózza és nem tárolja külön. A szerepkört minden adatbázis-művelet előtt újra ellenőrzi. Ez egy helyi, megbízható admin gépre szánt oktatási projekt: a közvetlen adatbázis-kapcsolat, különösen a root felhasználó, nem biztosít valódi szerveroldali jogosultsági határt egy nem megbízható klienssel szemben. Éles használathoz korlátozott DB-fiók, HTTPS API és szerveroldali jogosultságkezelés, valamint biztonságos jelszóhash szükséges. Ne publikáld az eredeti SQL dumpot vagy a valódi DB-jelszót.

## Ellenőrzési javaslat

Teszt adatbázis-másolaton próbáld ki: helyes admin login; hibás jelszó; normál user elutasítása; szűrés és fejléc-rendezés; új film és büfétermék felvétele; meglévő rekord szerkesztése; törlés elutasítása és jóváhagyása; saját admin törlésének tiltása; kijelentkezés; leállított adatbázis esetén hibaüzenet.

A források és XAML-fájlok statikus ellenőrzését elvégeztük. A WPF grafikus futtatása és a tényleges Windows-fordítás nem történt meg a Linuxos készítési környezetben, így a Visual Studio-s fordítás és az élő adatbázis-teszt még szükséges.
