# 🌙 Lunix OS 1.0

**מערכת הפעלה אמיתית וחינמית.** מורידים קובץ ISO, צורבים לדיסק און קי ומתקינים על המחשב במקום ווינדוס או לצידו.
Lunix מבוססת על Debian 13, בסיס הלינוקס היציב שעליו בנויות גם Ubuntu ו־Linux Mint.

*A real, free operating system. Download the ISO, write it to a USB stick, install it next to Windows or instead of it. English guide below.*

---

## מה יש בלוניקס

| | |
|---|---|
| שולחן עבודה | KDE Plasma: שורת משימות, תפריט התחל וחלונות, מאוד דומה לווינדוס |
| דפדפנים אמיתיים | Chromium ו־Firefox מותקנים מראש. Google Chrome מותקן באשף ההגדרה |
| אופיס | LibreOffice מותקן באשף ההגדרה |
| משחקים | Steam, ‏Epic Games (דרך Heroic Games Launcher), ‏Minecraft, ‏Lutris |
| חנות אפליקציות | Discover עם Flathub: אלפי אפליקציות ומשחקים בחינם |
| שפות | המתקין והמערכת זמינים בכל השפות, כולל עברית וערבית מימין לשמאל |
| מתקין | Calamares: מתקין גרפי פשוט, עם אפשרות להתקנה לצד ווינדוס |
| אשף הגדרה | בכניסה הראשונה בוחרים שפה ומסמנים אפליקציות להתקנה |
| מחיר | ‎₪0, לתמיד |

---

## שלב 1: בניית קובץ ה־ISO (בלי מחשב לינוקס)

הבנייה רצה בחינם בענן של GitHub:

1. פתח חשבון ב־github.com וצור מאגר חדש מסוג **Public** בשם `lunix-os`.
2. העלה אליו את כל הקבצים מהתיקייה הזאת, כולל התיקייה הנסתרת `.github`.
3. היכנס ללשונית **Actions**, בחר **Build Lunix ISO** ולחץ **Run workflow**.
4. אחרי 40 עד 60 דקות, היכנס לריצה שהסתיימה והורד מ־**Artifacts** את `lunix-iso`.
5. בגלל מגבלת גודל, הקובץ מגיע בחלקים. כדי לחבר אותם ב־Windows, פתח את שורת הפקודה (cmd) בתיקייה והרץ:
   ```
   copy /b lunix-1.0-amd64.hybrid.iso.part00 + lunix-1.0-amd64.hybrid.iso.part01 lunix.iso
   ```
   אם יש חלק `part02`, הוסף עוד `+` ואת שם החלק.

אם יש לך כבר מחשב לינוקס עם Docker, אפשר פשוט להריץ `sudo ./build.sh`.

## שלב 2: נסה קודם במחשב וירטואלי (מומלץ מאוד)

התקן את **VirtualBox** (חינם) וצור מכונה חדשה עם הקובץ `lunix.iso`: מערכת Linux / Debian 64-bit, ‏4GB זיכרון, ‏40GB דיסק.
כך אפשר לראות שהכל עובד בלי לגעת במחשב האמיתי.

## שלב 3: צריבה לדיסק און קי

השתמש ב־**Rufus** או ב־**balenaEtcher** (שניהם חינם) עם דיסק און קי של 8GB לפחות. כל מה שיש על הדיסק און קי יימחק.

## שלב 4: התקנה במחשב

1. ⚠️ **גבה את כל הקבצים החשובים** לדיסק חיצוני או לענן.
2. הפעל את המחשב מהדיסק און קי (בהדלקה לוחצים F12, ‏F11 או Esc, תלוי ביצרן).
3. לוניקס תעלה במצב ניסיון, ושום דבר במחשב עוד לא השתנה. לחץ **התקן את לוניקס**.
4. במתקין:
   - **"התקן לצד ווינדוס"**: מומלץ. בכל הדלקה תבחר באיזו מערכת להשתמש.
   - **"מחק דיסק"**: ווינדוס וכל הקבצים יימחקו לגמרי, ואין דרך חזרה.
5. בכניסה הראשונה ייפתח **אשף ההגדרה**. בחר שפה, סמן Chrome, ‏Steam, ‏Epic Games וכל מה שתרצה, ולחץ התקן.

---

## חשוב לדעת (בלי הפתעות)

- **Epic Games:** ל־Epic אין אפליקציה רשמית ללינוקס, ולכן לוניקס משתמשת ב־**Heroic Games Launcher**. מתחברים בו לחשבון Epic הרגיל, ורוב המשחקים עובדים.
- **משחקים עם מערכת נגד רמאות** (כמו Fortnite, ‏Valorant וחלק מ־Call of Duty) **לא רצים בלינוקס**. החברות חוסמות זאת, וזה לא תלוי בנו. בדוק כל משחק ב־protondb.com וב־areweanticheatyet.com.
- **Steam:** רוב המשחקים עובדים דרך Proton, שמובנה ב־Steam.
- **אחסון:** המערכת משתמשת בכל הדיסק שיש במחשב, בין אם הוא 500GB או 4TB. אין שום תשלום או הגבלה מצד לוניקס.
- **Chrome** לא נארז בתוך קובץ ה־ISO, כי Google לא מתירה להפיץ אותו. האשף מוריד אותו ישירות מ־google.com, וזה Chrome האמיתי והרשמי.

## פרסום המערכת

- השאר את המאגר ב־GitHub פומבי. לוניקס בנויה מתוכנה חופשית (GPL), והקוד צריך להיות זמין לכולם.
- אפשר לכתוב "מבוסס על Debian", אבל אסור להשתמש בלוגו של Debian או של Windows.
- כדי לפרסם גרסה רשמית: ב־GitHub צור תגית בשם `v1.0`. המערכת תבנה את ה־ISO ותצרף אותו לעמוד **Releases** להורדה.

---

## English

**Build:** push this folder to a public GitHub repo → Actions → *Build Lunix ISO* → Run workflow → download the `lunix-iso` artifact and join the parts (`copy /b a.part00 + a.part01 lunix.iso` on Windows, `cat *.part* > lunix.iso` on Linux/macOS). Or, on Linux with Docker: `sudo ./build.sh`.
**Test** in VirtualBox first. **Write** to USB with Rufus or balenaEtcher. **Install** with "Install alongside Windows" (recommended) or "Erase disk" (deletes Windows and all files, so back up first).
**First login:** the setup wizard (8 languages) installs Google Chrome (from google.com), Steam, Heroic (Epic Games/GOG), Discord, Minecraft (Prism Launcher), Lutris, Spotify, OBS and GIMP from their official sources.
**Limits:** games with kernel anti-cheat (Fortnite, Valorant…) do not run on Linux. Storage is whatever disk the PC has.

### Project layout
```
auto/config                     live-build settings (Debian 13, firmware, ISO name)
config/package-lists/           everything preinstalled
config/hooks/normal/            branding + Flathub setup during build
config/includes.chroot/         files copied into the system:
  usr/local/bin/lunix-welcome      first-run setup wizard (Python/GTK, 8 languages)
  usr/local/sbin/lunix-install-apps  installs the chosen apps (root)
  etc/calamares/branding/lunix/    installer look
  usr/share/backgrounds/lunix/     wallpaper
.github/workflows/build-iso.yml free cloud build
build.sh                        local build with Docker
```
