# Містечко Справ (Android + Firebase)

## Як зібрати готовий `.apk` на GitHub за 5 хвилин

1. Розпакуйте цей архів на комп'ютері.
2. Зайдіть на [github.com](https://github.com) і створіть новий **приватний** репозиторій (натисніть `+` → `New repository`, назвіть `mistechko-sprav`, оберіть **Private**, натисніть `Create repository`).
3. Натисніть **uploading an existing file** і перетягніть усі файли та папки з розпакованого архіву (включно з папкою `.github`), потім натисніть **Commit changes**.
4. Перейдіть на вкладку **Actions** у вашому репозиторії — збірка `Build Android APK` запуститься автоматично (триває ~3–5 хвилин).
5. Коли біля неї з'явиться зелена галочка ✅, натисніть на неї, прокрутіть вниз до розділу **Artifacts** і скачайте **mistechko-sprav-apk**.
6. Перекиньте `app-release.apk` на телефон і встановіть!

## Як додавати власні ілюстрації (PNG)
- Покладіть фони локацій у `assets/locations/` (`evening_street_bg.png`, `quiet_embankment_bg.png`, `winter_square_bg.png`).
- Покладіть прозорі PNG-шари споруд туди ж (`es_lanterns.png`, `es_cafe.png` тощо).
- Покладіть наліпки у `assets/stickers/` (`sticker_1.png` ... `sticker_32.png`).
- Завантажте нові файли в GitHub — через 4 хвилини отримаєте оновлений `.apk`, а весь ваш прогрес залишиться у Firebase!
