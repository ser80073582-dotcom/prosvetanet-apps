# ProsvetaNet — официальные релизы приложений

Официальный репозиторий сборок **ProsvetaNet** для **Android**, **Windows**, **macOS**, **Linux** и **Android TV / Smart TV**.

> Сайт и личный кабинет: [prosvetanet.ru](https://prosvetanet.ru) · Telegram-бот: [@prosvetanet_bot](https://t.me/prosvetanet_bot) · Канал: [@prosvetanet_ru](https://t.me/prosvetanet_ru)

---

## Скачать последнюю версию (`v1.0.7`)

Все файлы сборок и контрольные суммы публикуются в разделе **[Releases](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/latest)**.

| Платформа | Файл | Версия | Размер |
|---|---|---|---|
| **Android** (смартфоны, планшеты, автомагнитолы, Android 7.0+) | [`ProsvetaNet-Android-1.0.7.apk`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.7/ProsvetaNet-Android-1.0.7.apk) | `1.0.7` | 34.0 МБ |
| **Windows** (Windows 10/11 64-bit, установщик) | [`ProsvetaNet-Setup-1.0.7.exe`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.7/ProsvetaNet-Setup-1.0.7.exe) | `1.0.7` | 97.7 МБ |
| **macOS · Apple Silicon** (M1 / M2 / M3 / M4) | [`ProsvetaNet-1.0.7-mac-arm64.dmg`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.7/ProsvetaNet-1.0.7-mac-arm64.dmg) | `1.0.7` | 116.6 МБ |
| **macOS · Intel** (x64) | [`ProsvetaNet-1.0.7-mac-x64.dmg`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.7/ProsvetaNet-1.0.7-mac-x64.dmg) | `1.0.7` | 122.0 МБ |
| **Linux · AppImage** (универсальный x64, включая SteamOS) | [`ProsvetaNet-1.0.7-linux-x86_64.AppImage`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.7/ProsvetaNet-1.0.7-linux-x86_64.AppImage) | `1.0.7` | 121.7 МБ |
| **Linux · .deb** (Ubuntu / Debian / Mint x64) | [`ProsvetaNet-1.0.7-linux-amd64.deb`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.7/ProsvetaNet-1.0.7-linux-amd64.deb) | `1.0.7` | 95.9 МБ |
| **Android TV** (Google TV, Яндекс ТВ, приставки, Android 7.0+) | [`ProsvetaNet-TV-1.0.6.apk`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.7/ProsvetaNet-TV-1.0.6.apk) | `1.0.6` | 34.1 МБ |
| **Контрольные суммы** | [`SHA256SUMS.txt`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.7/SHA256SUMS.txt) | `1.0.7` | — |

Альтернативная загрузка (если GitHub временно недоступен):
- Сайт: [prosvetanet.ru/android.apk](https://prosvetanet.ru/android.apk) · [prosvetanet.ru/tv.apk](https://prosvetanet.ru/tv.apk) · [Личный кабинет](https://prosvetanet.ru/lk)
- Telegram-бот [@prosvetanet_bot](https://t.me/prosvetanet_bot) — отправляет подписанный APK напрямую файлом в чат.

---

## Безопасность и прозрачность

Подробная политика безопасности и архитектура описаны в [SECURITY.md](./SECURITY.md).

- **Официальные сетевые ядра без модификаций:**
  - **Windows:** официальный `XTLS/Xray-core` (`v26.10.29`, SHA-256 `07a332b714a3c0eee047a22a9c0ea749b64df33e4e1ff6d28a8c7f9ef943ce10`) + подписанный WireGuard LLC драйвер `wintun.dll` (`e5da8447dc2c320edc0fc52fa01885c103de8c118481f683643cacc3220dafce`).
  - **macOS:** официальный `XTLS/Xray-core v26.11.9` (`arm64`: `1b2d5ebe3a4c332203db24b81a052c6d6688a7f80705090f031b7416013ee1b2`, `x64`: `e0421c5877c4819f672b5bc56e553502a4e14efcc17ec88691240a5d7f52cc31`), системный прокси через `networksetup` без прав root.
  - **Linux:** официальный `XTLS/Xray-core v26.11.9` (`x64`: `e87bce586acdb9136aa5b1f1d9c8db9f1ea1d145b6d86368c7f6f662f9f6a66d`), системный прокси GNOME (`gsettings`) / KDE без прав root.
  - **Android и Android TV:** официальный `AndroidLibXrayLite` (`libv2ray.aar`, Xray-core 26, SHA-256 `228e169a49c44a7f49474c8eff900201c035f2e1abe16088dfeeaee491544d20`).
- **Аппаратное шифрование секретов на устройстве:** ключи подписки и сторонние ключи (BYOK) шифруются средствами ОС — **Windows DPAPI**, **macOS Keychain**, **Linux Secret Service** и **Android Keystore AES-256-GCM**.
- **Изоляция и защита от утечек:** строгий `sandbox: true` + `contextIsolation: true` + CSP (`connect-src 'none'`), анти-DNS-утечка в TUN, очистка временного конфига при отключении, санитайзер сторонних JSON-подписок и anti-SSRF.

### Первый запуск на Windows, macOS и Android

До выхода в **Microsoft Store**, **App Store** и **RuStore** установочные файлы распространяются напрямую:
- **Windows (SmartScreen):** нажмите **«Подробнее» → «Выполнить в любом случае»** после сверки SHA-256.
- **macOS (Gatekeeper):** перетащите `ProsvetaNet.app` в папку **«Программы» (Applications)**. При первом запуске откройте *Системные настройки → Конфиденциальность и безопасность → «Всё равно открыть»*, либо выполните в Терминале:
  ```bash
  xattr -cr /Applications/ProsvetaNet.app
  ```
- **Linux (.AppImage):** сделайте файл исполняемым (`chmod +x ProsvetaNet-1.0.7-linux-x86_64.AppImage`) и запустите. Для `.deb`: `sudo apt install ./ProsvetaNet-1.0.7-linux-amd64.deb`.
- **Android:** стандартное разрешение установки APK из браузера или скачивание файлом через [@prosvetanet_bot](https://t.me/prosvetanet_bot).

---

## Проверка целостности (SHA-256)

Сравните хэш скачанного файла с официальным [`checksums/v1.0.7-SHA256SUMS.txt`](./checksums/v1.0.7-SHA256SUMS.txt):

```powershell
# Windows (PowerShell)
Get-FileHash .\ProsvetaNet-Setup-1.0.7.exe -Algorithm SHA256
```
```bash
# macOS / Linux
shasum -a 256 ProsvetaNet-1.0.7-mac-arm64.dmg
sha256sum ProsvetaNet-1.0.7-linux-x86_64.AppImage
```

Актуальные хэши **`v1.0.7`**:
- `ProsvetaNet-Android-1.0.7.apk`: `b217eff10cde11c3ae8c55e135eca5c5c00617a368b03c44edb18789aeb0415f`
- `ProsvetaNet-Setup-1.0.7.exe`: `c5514a476df6601f9bd76cae97b40c195acc8feae1e5bfeca5949c9cbd422e71`
- `ProsvetaNet-1.0.7-mac-arm64.dmg`: `ce57f853d5d62cc9a8276f4a3cc591b44432d89940f56b2cb079e4c041d16cc6`
- `ProsvetaNet-1.0.7-mac-x64.dmg`: `317f3de9ec33cdb5c4e69029165bc6151b33b3f297765c4f2d57278efb3fa1f2`
- `ProsvetaNet-1.0.7-linux-x86_64.AppImage`: `812bc71be8b3feb3535f9b64b8c610f81615d9df9f946d9630836d0d9dd97343`
- `ProsvetaNet-1.0.7-linux-amd64.deb`: `8dc58c99b7cc1ed103d3d1cbf6c66247f13c99971240d13abe23d1b572c136b8`
- `ProsvetaNet-TV-1.0.6.apk`: `e87591dc753d5e65203d2f70693aebf324998d6831c3cfe7db4c5dc016d309af`
