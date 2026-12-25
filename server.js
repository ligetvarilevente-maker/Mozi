require('dotenv').config();
const express = require('express');
const mysql = require('mysql2/promise');
const fs = require('fs');
const path = require('path');
const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 3001;

const LOG_DIR = path.join(__dirname, 'logs');
const DATA_DIR = path.join(__dirname, 'data');
if (!fs.existsSync(LOG_DIR)) fs.mkdirSync(LOG_DIR);
if (!fs.existsSync(DATA_DIR)) fs.mkdirSync(DATA_DIR);

const LOG_FILE = path.join(LOG_DIR, 'server.log');
const JSON_FILE = path.join(DATA_DIR, 'adatok.json');

function log(statusCode, method, url, message = '') {
    const timestamp = new Date().toISOString();
    const line = `[${timestamp}] [${statusCode}] [${method}] ${url} ${message}`;
    console.log(line);
    fs.appendFileSync(LOG_FILE, line + '\n');
}

function writeToJsonFile(action, data) {
    let records = [];
    if (fs.existsSync(JSON_FILE)) {
        try {
            records = JSON.parse(fs.readFileSync(JSON_FILE, 'utf8'));
        } catch (e) {
            records = [];
        }
    }
    records.push({
        timestamp: new Date().toISOString(),
        action,
        data
    });
    fs.writeFileSync(JSON_FILE, JSON.stringify(records, null, 2));
}

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use(express.static(path.join(__dirname, 'login')));
app.use(express.static(path.join(__dirname, 'public')));
app.use('/kepek', express.static('E:/kepek'));

app.use((req, res, next) => {
    res.on('finish', () => {
        log(res.statusCode, req.method, req.originalUrl);
    });
    next();
});

let pool;
async function initDb() {
    pool = mysql.createPool({
        host: process.env.DB_HOST || 'localhost',
        port: process.env.DB_PORT || 3306,
        user: process.env.DB_USER || 'root',
        password: process.env.DB_PASSWORD || '',
        database: process.env.DB_NAME || 'Mozi',
        waitForConnections: true,
        connectionLimit: 10
    });

    try {
        const conn = await pool.getConnection();
        console.log(`✅ Adatbázis kapcsolat OK: ${process.env.DB_NAME || 'Mozi'}`);
        log(200, 'DB', 'CONNECT', `Adatbázis: ${process.env.DB_NAME || 'Mozi'}`);
        conn.release();
    } catch (err) {
        console.error('❌ Adatbázis kapcsolat hiba:', err.message);
        log(500, 'DB', 'CONNECT', err.message);
    }
}

// ===== REGISZTRÁCIÓS VÉGPONT =====
app.post('/api/register', async (req, res) => {
    try {
        const { nev, emailcim, telszam, szuletesi_datum, jelszo } = req.body;

        if (!nev || !emailcim || !telszam || !szuletesi_datum || !jelszo) {
            return res.status(400).json({ success: false, error: 'Minden mező kitöltése kötelező!' });
        }

        // Név formázása a háttérben (így akkor is formázott lesz, ha valaki API-ból küldi)
        const formattedNev = nev.trim().split(' ').map(word => {
            if (word.length === 0) return '';
            return word.charAt(0).toUpperCase() + word.slice(1).toLowerCase();
        }).join(' ');

        const [result] = await pool.query(
            'INSERT INTO regisztracio (nev, emailcim, telszam, szuletesi_datum, jelszo) VALUES (?, ?, ?, ?, ?)',
            [formattedNev, emailcim, telszam, szuletesi_datum, jelszo]
        );
        
        const newUser = { id: result.insertId, nev: formattedNev, emailcim, telszam, szuletesi_datum };
        writeToJsonFile('REGISZTRACIO', newUser);
        res.status(201).json({ success: true, message: 'Sikeres regisztráció!', data: newUser });
    } catch (err) {
        if (err.code === 'ER_DUP_ENTRY') {
            if (err.message.includes('telszam')) {
                return res.status(409).json({ success: false, error: 'Ezzel a telefonszámmal már regisztráltak!' });
            }
            return res.status(409).json({ success: false, error: 'Ezzel az email címmel már regisztráltak!' });
        }
        log(500, 'POST', '/api/register', err.message);
        res.status(500).json({ success: false, error: err.message });
    }
});

// ===== BEJELENTKEZÉSI VÉGPONT =====
app.post('/api/login', async (req, res) => {
    try {
        const { emailcim, jelszo } = req.body;

        if (!emailcim || !jelszo) {
            return res.status(400).json({ success: false, error: 'Az email és a jelszó megadása kötelező!' });
        }

        const [rows] = await pool.query(
            'SELECT id, nev, emailcim, telszam, szuletesi_datum, jelszo, szerepkor FROM regisztracio WHERE emailcim = ?',
            [emailcim]
        );

        if (rows.length === 0) {
            return res.status(401).json({ success: false, error: 'Hibás email cím vagy jelszó!' });
        }

        const user = rows[0];

        if (user.jelszo !== jelszo) {
            return res.status(401).json({ success: false, error: 'Hibás email cím vagy jelszó!' });
        }

        writeToJsonFile('BEJELENTKEZES', { id: user.id, emailcim: user.emailcim });

        res.status(200).json({
            success: true,
            message: 'Sikeres bejelentkezés!',
            user: {
                id: user.id,
                nev: user.nev,
                emailcim: user.emailcim,
                telszam: user.telszam,
                szuletesi_datum: user.szuletesi_datum,
                szerepkor: user.szerepkor
            }
        });

    } catch (err) {
        log(500, 'POST', '/api/login', err.message);
        res.status(500).json({ success: false, error: err.message });
    }
});

// ===== PROFIL FRISSÍTÉSE VÉGPONT (PATCH - Sima felhasználóknak, email NEM módosítható) =====
app.patch('/api/update-profile', async (req, res) => {
    try {
        const { id, nev, telszam, szuletesi_datum, jelszo } = req.body;

        if (!id) {
            return res.status(400).json({ success: false, error: 'Hiányzó felhasználó azonosító!' });
        }

        const [rows] = await pool.query('SELECT * FROM regisztracio WHERE id = ?', [id]);
        if (rows.length === 0) {
            return res.status(404).json({ success: false, error: 'Felhasználó nem található!' });
        }
        const currentUser = rows[0];

        const ujNev = nev !== undefined && nev.trim() !== '' ? nev : currentUser.nev;
        const ujTel = telszam !== undefined ? telszam : currentUser.telszam;
        const ujDatum = szuletesi_datum !== undefined && szuletesi_datum !== '' ? szuletesi_datum : currentUser.szuletesi_datum;

        let ujJelszo = currentUser.jelszo;
        if (jelszo && jelszo.trim() !== '') {
            ujJelszo = jelszo;
        }

        // Itt az emailcim szándékosan NINCS benne a frissítésben!
        await pool.query(
            'UPDATE regisztracio SET nev = ?, telszam = ?, szuletesi_datum = ?, jelszo = ? WHERE id = ?',
            [ujNev, ujTel, ujDatum, ujJelszo, id]
        );

        res.status(200).json({
            success: true,
            message: 'Profil sikeresen frissítve!',
            user: {
                id,
                nev: ujNev,
                emailcim: currentUser.emailcim, // Változatlan email
                telszam: ujTel,
                szuletesi_datum: ujDatum,
                szerepkor: currentUser.szerepkor
            }
        });

    } catch (err) {
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(409).json({ success: false, error: 'Ezzel a telefonszámmal már létezik felhasználó!' });
        }
        log(500, 'PATCH', '/api/update-profile', err.message);
        res.status(500).json({ success: false, error: err.message });
    }
});

// ===== ADMIN: FELHASZNÁLÓ FRISSÍTÉSE (PATCH - Adminoknak, MINDENT módosíthat) =====
app.patch('/api/admin/update-user', async (req, res) => {
    try {
        const { id, nev, emailcim, telszam, szuletesi_datum, szerepkor } = req.body;

        if (!id) {
            return res.status(400).json({ success: false, error: 'Hiányzó felhasználó azonosító!' });
        }

        const [rows] = await pool.query('SELECT * FROM regisztracio WHERE id = ?', [id]);
        if (rows.length === 0) {
            return res.status(404).json({ success: false, error: 'Felhasználó nem található!' });
        }
        const currentUser = rows[0];

        const ujNev = nev !== undefined && nev.trim() !== '' ? nev : currentUser.nev;
        const ujEmail = emailcim !== undefined && emailcim.trim() !== '' ? emailcim : currentUser.emailcim;
        const ujTel = telszam !== undefined ? telszam : currentUser.telszam;
        const ujDatum = szuletesi_datum !== undefined && szuletesi_datum !== '' ? szuletesi_datum : currentUser.szuletesi_datum;
        const ujSzerepkor = szerepkor !== undefined ? szerepkor : currentUser.szerepkor;

        await pool.query(
            'UPDATE regisztracio SET nev = ?, emailcim = ?, telszam = ?, szuletesi_datum = ?, szerepkor = ? WHERE id = ?',
            [ujNev, ujEmail, ujTel, ujDatum, ujSzerepkor, id]
        );

        res.status(200).json({
            success: true,
            message: 'Felhasználó sikeresen frissítve!',
            user: {
                id,
                nev: ujNev,
                emailcim: ujEmail,
                telszam: ujTel,
                szuletesi_datum: ujDatum,
                szerepkor: ujSzerepkor
            }
        });

    } catch (err) {
        if (err.code === 'ER_DUP_ENTRY') {
            if (err.message.includes('telszam')) {
                return res.status(409).json({ success: false, error: 'Ezzel a telefonszámmal már létezik felhasználó!' });
            }
            return res.status(409).json({ success: false, error: 'Ezzel az email címmel már létezik felhasználó!' });
        }
        log(500, 'PATCH', '/api/admin/update-user', err.message);
        res.status(500).json({ success: false, error: err.message });
    }
});

// ===== ELFELEJTETT JELSZÓ VÉGPONT =====
app.post('/api/forgot-password', async (req, res) => {
    try {
        const { emailcim } = req.body;

        if (!emailcim) {
            return res.status(400).json({ success: false, error: 'Az email cím megadása kötelező!' });
        }

        const [rows] = await pool.query('SELECT id FROM regisztracio WHERE emailcim = ?', [emailcim]);
        if (rows.length === 0) {
            return res.status(404).json({ success: false, error: 'Ezzel az email címmel nem található felhasználó!' });
        }

        const userId = rows[0].id;
        const ujJelszo = Math.random().toString(36).slice(-8);

        await pool.query('UPDATE regisztracio SET jelszo = ? WHERE id = ?', [ujJelszo, userId]);

        res.status(200).json({
            success: true,
            message: 'Sikeres jelszócsere!',
            ujJelszo: ujJelszo
        });

    } catch (err) {
        log(500, 'POST', '/api/forgot-password', err.message);
        res.status(500).json({ success: false, error: err.message });
    }
});

// ===== ADMIN API VÉGPONTOK =====
// Büfé termék módosítása
app.patch('/api/admin/bufe/:id', async (req, res) => {
    try {
        const { nev, fajta, meret, ar, kategoria } = req.body;
        const id = req.params.id;

        const [result] = await pool.query(
            'UPDATE bufe_termek SET nev = ?, fajta = ?, meret = ?, ar = ?, kategoria = ? WHERE id = ?',
            [nev, fajta, meret, ar, kategoria, id]
        );

        if (result.affectedRows === 0) {
            return res.status(404).json({ success: false, error: 'A termék nem található!' });
        }

        res.status(200).json({ success: true, message: 'Termék sikeresen frissítve!' });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// Büfé termék törlése
app.delete('/api/admin/bufe/:id', async (req, res) => {
    try {
        const [result] = await pool.query('DELETE FROM bufe_termek WHERE id = ?', [req.params.id]);

        if (result.affectedRows === 0) {
            return res.status(404).json({ success: false, error: 'A termék nem található!' });
        }

        res.status(200).json({ success: true, message: 'Termék sikeresen törölve!' });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});


// Film módosítása
app.patch('/api/admin/movies/:id', async (req, res) => {
    try {
        const { cim, mufaj, hossz_perc, korhatar, leiras } = req.body;
        const id = req.params.id;

        const [result] = await pool.query(
            'UPDATE filmek SET cim = ?, mufaj = ?, hossz_perc = ?, korhatar = ?, leiras = ? WHERE film_id = ?',
            [cim, mufaj, hossz_perc, korhatar, leiras, id]
        );

        if (result.affectedRows === 0) {
            return res.status(404).json({ success: false, error: 'A film nem található!' });
        }

        res.status(200).json({ success: true, message: 'Film sikeresen frissítve!' });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// Film törlése
app.delete('/api/admin/movies/:id', async (req, res) => {
    try {
        const [result] = await pool.query('DELETE FROM filmek WHERE film_id = ?', [req.params.id]);

        if (result.affectedRows === 0) {
            return res.status(404).json({ success: false, error: 'A film nem található!' });
        }

        res.status(200).json({ success: true, message: 'Film sikeresen törölve!' });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});


// Felhasználó törlése
app.delete('/api/admin/users/:id', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM regisztracio WHERE id = ?', [req.params.id]);
    if (rows.length === 0) {
      return res.status(404).json({ success: false, error: 'A felhasználó nem található!' });
    }
    
    await pool.query('DELETE FROM regisztracio WHERE id = ?', [req.params.id]);
    writeToJsonFile('DELETE_USER', rows[0]); // Feltételezem, hogy a writeToJsonFile függvény létezik nálad
    
    res.status(200).json({ success: true, message: 'Felhasználó sikeresen törölve!', data: rows[0] });
  } catch (err) {
    log(500, 'DELETE', `/api/admin/users/${req.params.id}`, err.message);
    res.status(500).json({ success: false, error: err.message });
  }
});

// Összes felhasználó lekérdezése
app.get('/api/admin/users', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT id, nev, emailcim, telszam, szuletesi_datum, szerepkor, regisztralt_datum FROM regisztracio');
        res.status(200).json({ success: true, data: rows });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// Felhasználó törlése
app.delete('/api/admin/users/:id', async (req, res) => {
    try {
        const [result] = await pool.query('DELETE FROM regisztracio WHERE id = ?', [req.params.id]);
        if (result.affectedRows === 0) {
            return res.status(404).json({ success: false, error: 'Felhasználó nem található!' });
        }
        res.status(200).json({ success: true, message: 'Felhasználó törölve!' });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// Összes film lekérdezése
app.get('/api/admin/movies', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM filmek');
        res.status(200).json({ success: true, data: rows });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// Új film hozzáadása
app.post('/api/admin/movies', async (req, res) => {
    try {
        const { cim, mufaj, hossz_perc, korhatar, leiras } = req.body;
        if (!cim || !mufaj || !hossz_perc || !korhatar) {
            return res.status(400).json({ success: false, error: 'Minden kötelező mezőt tölts ki!' });
        }
        const [result] = await pool.query(
            'INSERT INTO filmek (cim, mufaj, hossz_perc, korhatar, leiras) VALUES (?, ?, ?, ?, ?)',
            [cim, mufaj, hossz_perc, korhatar, leiras || '']
        );
        res.status(201).json({ success: true, message: 'Film sikeresen hozzáadva!', id: result.insertId });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// Összes büfé termék lekérdezése
app.get('/api/admin/bufe', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM bufe_termek');
        res.status(200).json({ success: true, data: rows });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// ÚJ VÉGPONT: A HTML oldal számára (nem adminnak)
app.get('/api/bufe', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM bufe_termek');
       
        res.status(200).json(rows); 
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// ÚJ VÉGPONT: A menük lekérése a HTML oldal számára
app.get('/api/menu', async (req, res) => {
    try {
        const [rows] = await pool.query('SELECT * FROM menu');
        res.status(200).json(rows); 
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});


// Új büfé termék hozzáadása
app.post('/api/admin/bufe', async (req, res) => {
    try {
        const { nev, fajta, meret, ar, kategoria } = req.body;
        if (!nev || !fajta || !meret || !ar || !kategoria) {
            return res.status(400).json({ success: false, error: 'Minden kötelező mezőt tölts ki!' });
        }
        const [result] = await pool.query(
            'INSERT INTO bufe_termek (nev, fajta, meret, ar, kategoria) VALUES (?, ?, ?, ?, ?)',
            [nev, fajta, meret, ar, kategoria]
        );
        res.status(201).json({ success: true, message: 'Termék sikeresen hozzáadva!', id: result.insertId });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});


// ===== FILMEK LEKÉRÉSE =====

app.get('/api/filmek', async (req, res) => {

    try {

        const [filmek] = await pool.query(
            'SELECT * FROM filmek ORDER BY film_id'
        );

        res.json(filmek);

    } catch (error) {

        console.error('Filmek lekérési hiba:', error);

        res.status(500).json({
            error: 'Nem sikerült lekérni a filmeket.'
        });

    }

});


// ===== EGY FILM LEKÉRÉSE =====

app.get('/api/filmek/:id', async (req, res) => {

    try {

        const filmId = Number(req.params.id);

        if (!Number.isInteger(filmId) || filmId <= 0) {
            return res.status(400).json({
                error: 'Érvénytelen filmazonosító.'
            });
        }

        const [filmek] = await pool.query(
            'SELECT * FROM filmek WHERE film_id = ?',
            [filmId]
        );

        if (filmek.length === 0) {
            return res.status(404).json({
                error: 'A film nem található.'
            });
        }

        res.json(filmek[0]);

    } catch (error) {

        console.error('Film lekérési hiba:', error);

        res.status(500).json({
            error: 'Nem sikerült lekérni a filmet.'
        });

    }

});

// Egy film jövőbeli vetítéseinek lekérése
app.get('/api/filmek/:id/vetitesek', async (req, res) => {
    try {
        const filmId = Number(req.params.id);

        if (!Number.isInteger(filmId) || filmId <= 0) {
            return res.status(400).json({
                error: 'Érvénytelen filmazonosító.'
            });
        }

        const [vetitesek] = await pool.query(`
            SELECT
                v.vetites_id,
                v.film_id,
                v.terem_id,
                DATE_FORMAT(v.kezdes, '%Y-%m-%d %H:%i') AS kezdes,
                DATE_FORMAT(v.befejezes, '%Y-%m-%d %H:%i') AS befejezes,
                v.jegyar,
                f.cim,
                m.terem_nev,
                m.terem_tipus
            FROM vetitesek v
            INNER JOIN filmek f ON v.film_id = f.film_id
            INNER JOIN mozitermek m ON v.terem_id = m.terem_id
            WHERE v.film_id = ?
            AND v.kezdes >= NOW()
            ORDER BY v.kezdes ASC
        `, [filmId]);

        res.json(vetitesek);

    } catch (error) {
        console.error('Vetítések lekérési hiba:', error);

        res.status(500).json({
            error: 'Nem sikerült lekérni a vetítéseket.'
        });
    }
});

// Egy vetítés adatainak és székeinek lekérése
app.get('/api/vetitesek/:id/ulesek', async (req, res) => {
    try {
        const vetitesId = Number(req.params.id);

        if (!Number.isInteger(vetitesId) || vetitesId <= 0) {
            return res.status(400).json({
                error: 'Érvénytelen vetítésazonosító.'
            });
        }

        const [vetitesek] = await pool.query(`
            SELECT
                v.vetites_id,
                v.terem_id,
                v.jegyar,
                DATE_FORMAT(v.kezdes, '%Y-%m-%d %H:%i') AS kezdes,
                f.cim,
                m.terem_nev
            FROM vetitesek v
            INNER JOIN filmek f ON v.film_id = f.film_id
            INNER JOIN mozitermek m ON v.terem_id = m.terem_id
            WHERE v.vetites_id = ?
        `, [vetitesId]);

        if (vetitesek.length === 0) {
            return res.status(404).json({
                error: 'A vetítés nem található.'
            });
        }

        const vetites = vetitesek[0];

        const [ulesek] = await pool.query(`
            SELECT
                u.ules_id,
                s.sor_szam,
                u.ules_szam,
                u.ules_tipus,
                IF(fh.foglalas_id IS NULL, 0, 1) AS foglalt
            FROM sorok s
            INNER JOIN ulesek u ON u.sor_id = s.sor_id
            LEFT JOIN foglalt_helyek fh
                ON fh.ules_id = u.ules_id
                AND fh.vetites_id = ?
            WHERE s.terem_id = ?
            ORDER BY s.sor_szam, u.ules_szam
        `, [vetitesId, vetites.terem_id]);

        res.json({
            vetites: vetites,
            ulesek: ulesek
        });

    } catch (error) {
        console.error('Ülések lekérési hiba:', error);

        res.status(500).json({
            error: 'Nem sikerült lekérni az üléseket.'
        });
    }
});


// Kiválasztott helyek lefoglalása
app.post('/api/vetitesek/:id/foglalas', async (req, res) => {
    let connection;

    try {
        const vetitesId = Number(req.params.id);
        const ulesek = req.body.ulesek;

        if (!Number.isInteger(vetitesId) || vetitesId <= 0) {
            return res.status(400).json({
                error: 'Érvénytelen vetítésazonosító.'
            });
        }

        if (!Array.isArray(ulesek) || ulesek.length === 0) {
            return res.status(400).json({
                error: 'Legalább egy helyet ki kell választani.'
            });
        }

        const ulesIds = ulesek.map(Number);

        if (
            ulesIds.some(id => !Number.isInteger(id) || id <= 0) ||
            new Set(ulesIds).size !== ulesIds.length
        ) {
            return res.status(400).json({
                error: 'Érvénytelen vagy ismétlődő ülésazonosító.'
            });
        }

        connection = await pool.getConnection();

        await connection.beginTransaction();

        const [vetitesek] = await connection.query(`
            SELECT vetites_id, terem_id, jegyar
            FROM vetitesek
            WHERE vetites_id = ?
            FOR UPDATE
        `, [vetitesId]);

        if (vetitesek.length === 0) {
            await connection.rollback();

            return res.status(404).json({
                error: 'A vetítés nem található.'
            });
        }

        const vetites = vetitesek[0];

        // Ellenőrizzük, hogy minden kiválasztott szék ehhez a teremhez tartozik-e.
        const [ervenyesUlesek] = await connection.query(`
            SELECT u.ules_id
            FROM ulesek u
            INNER JOIN sorok s ON u.sor_id = s.sor_id
            WHERE s.terem_id = ?
            AND u.ules_id IN (?)
        `, [vetites.terem_id, ulesIds]);

        if (ervenyesUlesek.length !== ulesIds.length) {
            await connection.rollback();

            return res.status(400).json({
                error: 'A kiválasztott helyek között érvénytelen ülés is van.'
            });
        }

        // Ellenőrizzük, hogy nincs-e már lefoglalva valamelyik szék.
        const [foglaltak] = await connection.query(`
            SELECT ules_id
            FROM foglalt_helyek
            WHERE vetites_id = ?
            AND ules_id IN (?)
        `, [vetitesId, ulesIds]);

        if (foglaltak.length > 0) {
            await connection.rollback();

            return res.status(409).json({
                error: 'A kiválasztott helyek közül időközben már lefoglaltak egyet.'
            });
        }

        // A kiválasztott székek mentése.
        const ertekek = ulesIds.map(ulesId => [vetitesId, ulesId]);

        await connection.query(`
            INSERT INTO foglalt_helyek (vetites_id, ules_id)
            VALUES ?
        `, [ertekek]);

        await connection.commit();

        res.json({
            success: true,
            ulesek_szama: ulesIds.length,
            fizetendo: ulesIds.length * Number(vetites.jegyar)
        });

    } catch (error) {

        if (connection) {
            await connection.rollback();
        }

        if (error.code === 'ER_DUP_ENTRY') {
            return res.status(409).json({
                error: 'Az egyik kiválasztott helyet időközben lefoglalták.'
            });
        }

        console.error('Foglalási hiba:', error);

        res.status(500).json({
            error: 'Nem sikerült elmenteni a foglalást.'
        });

    } finally {
        if (connection) {
            connection.release();
        }
    }
});

// ===== MOZIK LEKÉRÉSE =====

app.get('/api/mozik', async (req, res) => {
    try {
        const [mozik] = await pool.query(
            'SELECT * FROM mozik ORDER BY mozi_id'
        );

        res.json(mozik);

    } catch (error) {
        console.error('Mozik lekérési hiba:', error);
        res.status(500).json({ error: 'Nem sikerült lekérni a mozikat.' });
    }
});


// ===== EGY MOZI VETÍTÉSEINEK LEKÉRÉSE =====

app.get('/api/mozik/:id/vetitesek', async (req, res) => {
    try {
        const moziId = Number(req.params.id);

        const [vetitesek] = await pool.query(
            `SELECT
                v.vetites_id,
                v.kezdes,
                v.befejezes,
                v.jegyar,
                f.film_id,
                f.cim,
                f.mufaj,
                mt.terem_nev
            FROM vetitesek v
            JOIN mozitermek mt ON v.terem_id = mt.terem_id
            JOIN filmek f ON v.film_id = f.film_id
            WHERE mt.mozi_id = ?
            ORDER BY v.kezdes`,
            [moziId]
        );

        res.json(vetitesek);

    } catch (error) {
        console.error('Vetítések lekérési hiba:', error);
        res.status(500).json({ error: 'Nem sikerült lekérni a vetítéseket.' });
    }
});


// 404 kezelés
app.use((req, res) => {
    res.status(404).json({ success: false, error: 'Végpont nem található' });
});

initDb().then(() => {
    app.listen(PORT, () => {
        console.log(` Szerver fut: http://localhost:${PORT}/midnight.html`);
        log(200, 'SERVER', 'START', `Port: ${PORT}`);
    });
});

