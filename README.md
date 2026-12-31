# ProsvetaNet — официальные релизы приложений

Официальный репозиторий сборок **ProsvetaNet** для **Android**, **Windows**, **macOS**, **Linux** и **Android TV / Smart TV**.

> Сайт и личный кабинет: [prosvetanet.ru](https://prosvetanet.ru) · Telegram-бот: [@prosvetanet_bot](https://t.me/prosvetanet_bot) · Канал: [@prosvetanet_ru](https://t.me/prosvetanet_ru)

---

## Актуальные версии (2026-12-31)

Все файлы сборок и контрольные суммы публикуются в разделе **[Releases](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/latest)**.

| Платформа | Файл | Версия | Размер |
|---|---|---|---|
| **Android** (смартфоны, планшеты, автомагнитолы, Android 7.0+) | `ProsvetaNet-Android-1.1.20.apk` | `1.1.20` | 25.6 МБ |
| **Windows** (Windows 10/11 64-bit, установщик) | `ProsvetaNet-Setup-1.1.18.exe` | `1.1.18` | 90.7 МБ |
| **Android TV** (Google TV, Яндекс ТВ, приставки, Android 7.0+) | `ProsvetaNet-TV-1.1.12.apk` | `1.1.12` | 24.9 МБ |
| **macOS · Apple Silicon** (M1 / M2 / M3 / M4) | `ProsvetaNet-1.1.15-mac-arm64.dmg` | `1.1.15` | CI |
| **macOS · Intel** (x64) | `ProsvetaNet-1.1.15-mac-x64.dmg` | `1.1.15` | CI |
| **Linux · AppImage** (универсальный x64, включая SteamOS) | `ProsvetaNet-1.1.15-linux-x86_64.AppImage` | `1.1.15` | CI |
| **Linux · .deb** (Ubuntu / Debian / Mint x64) | `ProsvetaNet-1.1.15-linux-amd64.deb` | `1.1.15` | CI |
| **Контрольные суммы** | [`checksums/SHA256SUMS.txt`](./checksums/SHA256SUMS.txt) | Актуальные | — |

Альтернативная загрузка (если GitHub временно недоступен):
- Сайт: [prosvetanet.ru/android.apk](https://prosvetanet.ru/android.apk) · [prosvetanet.ru/tv.apk](https://prosvetanet.ru/tv.apk) · [Личный кабинет](https://prosvetanet.ru/lk)
- Telegram-бот [@prosvetanet_bot](https://t.me/prosvetanet_bot) — отправляет подписанный APK напрямую файлом в чат.

---

## Безопасность и прозрачность

Подробная политика безопасности и архитектура описаны в [SECURITY.md](./SECURITY.md).

- **Официальные сетевые ядра без модификаций:**
  - **Windows:** официальный `XTLS/Xray-core v26.11.9` (`xray.exe` SHA-256 `1ca7a2cf61ba2c5d20b21a80d405b57933939751081cb289f07bd8ddf7cc3185`) + подписанный WireGuard LLC драйвер `wintun.dll` (`e5da8447dc2c320edc0fc52fa01885c103de8c118481f683643cacc3220dafce`).
  - **macOS:** официальный `XTLS/Xray-core v26.11.9` (`arm64`: `1b2d5ebe3a4c332203db24b81a052c6d6688a7f80705090f031b7416013ee1b2`, `x64`: `e0421c5877c4819f672b5bc56e553502a4e14efcc17ec88691240a5d7f52cc31`), системный прокси через `networksetup` без прав root.
  - **Linux:** официальный `XTLS/Xray-core v26.11.9` (`x64`: `e87bce586acdb9136aa5b1f1d9c8db9f1ea1d145b6d86368c7f6f662f9f6a66d`), системный прокси GNOME (`gsettings`) / KDE без прав root.
  - **Android и Android TV:** официальный `AndroidLibXrayLite` (`libv2ray.aar`, Xray-core 26, универсальный APK `arm64-v8a` + `armeabi-v7a`, без лишних `geo*.dat`).
- **Аппаратное шифрование секретов на устройстве:** ключи подписки, кэш профилей и сторонние ключи (BYOK) шифруются средствами ОС — **Windows DPAPI**, **macOS Keychain**, **Linux Secret Service** и **Android Keystore AES-256-GCM**.
- **Изоляция и защита от утечек:** строгий `sandbox: true` + `contextIsolation: true` + CSP (`connect-src 'none'`), IPv6 anti-leak (`::/0` захват в TUN с локальными исключениями `fe80::/10`, `fc00::/7`, `ff00::/8`), анти-DNS-утечка в TUN, явное подтверждение внешних ссылок `prosvetanet://`, санитайзер сторонних JSON-подписок и anti-DNS-rebinding SSRF.

### Первый запуск на Windows, macOS и Android

До выхода в **Microsoft Store**, **App Store** и **RuStore** установочные файлы распространяются напрямую:
- **Windows (SmartScreen):** нажмите **«Подробнее» → «Выполнить в любом случае»** после сверки SHA-256.
- **macOS (Gatekeeper):** перетащите `ProsvetaNet.app` в папку **«Программы» (Applications)**. При первом запуске откройте *Системные настройки → Конфиденциальность и безопасность → «Всё равно открыть»*, либо выполните в Терминале:
  ```bash
  xattr -cr /Applications/ProsvetaNet.app
  ```
- **Linux (.AppImage):** сделайте файл исполняемым (`chmod +x ProsvetaNet-1.1.15-linux-x86_64.AppImage`) и запустите. Для `.deb`: `sudo apt install ./ProsvetaNet-1.1.15-linux-amd64.deb`.
- **Android:** стандартное разрешение установки APK из браузера или скачивание файлом через [@prosvetanet_bot](https://t.me/prosvetanet_bot).

---

## Проверка целостности (SHA-256)

Сравните хэш скачанного файла с официальным [`checksums/SHA256SUMS.txt`](./checksums/SHA256SUMS.txt):

```powershell
# Windows (PowerShell)
Get-FileHash .\ProsvetaNet-Setup-1.1.18.exe -Algorithm SHA256
```
```bash
# macOS / Linux
shasum -a 256 ProsvetaNet-1.1.15-mac-arm64.dmg
sha256sum ProsvetaNet-1.1.15-linux-x86_64.AppImage
```

Актуальные контрольные суммы:
- `ProsvetaNet-Setup-1.1.18.exe`: `4ecc26929eb816d9f45845ba43ab099cbaf159210c8c5a54ce738fbc38e7e868`
- `ProsvetaNet-1.1.15-mac-arm64.dmg`: `ea568d0963d0b284a92d072360a286cb061d78019ff8df605c0c6628c134896e`
- `ProsvetaNet-1.1.15-mac-x64.dmg`: `37f9961b873e6747da28fd6f0384676277764d0c9fd16b3b16111ea2e6564bf4`
- `ProsvetaNet-1.1.15-linux-x86_64.AppImage`: `5dcdaa29ea623957a8cdfaa00d031a7a3320393ed3113238e512936ec649ce94`
- `ProsvetaNet-1.1.15-linux-amd64.deb`: `9094133e3cf1e00bc6ffcbedb3ea57ce878dbc3bf5ab3e8f4d8ded7ce075bb79`
- `ProsvetaNet-Android-1.1.20.apk`: `419b88d2cf6f22661b26225161ee5ce9a33ccec23619f9192baadcb071720af8`
- `ProsvetaNet-TV-1.1.12.apk`: `81bd63e93c3151f35a9317352c5d32daa4289a3e1b554a422ef2fe7e08b7df50`
