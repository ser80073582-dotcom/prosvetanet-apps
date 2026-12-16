# ProsvetaNet — официальные релизы приложений

Официальный репозиторий сборок **ProsvetaNet** для **Android**, **Windows (10/11 x64)** и **Android TV / Smart TV**.

> Сайт и личный кабинет: [prosvetanet.ru](https://prosvetanet.ru) · Telegram-бот: [@prosvetanet_bot](https://t.me/prosvetanet_bot) · Канал: [@prosvetanet_ru](https://t.me/prosvetanet_ru)

---

## Скачать последнюю версию (`v1.0.5`)

Все файлы сборок и контрольные суммы публикуются в разделе **[Releases](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/latest)**.

| Платформа | Файл | Версия | Размер |
|---|---|---|---|
| **Android** (смартфоны, планшеты, автомагнитолы, Android 7.0+) | [`ProsvetaNet-Android-1.0.5.apk`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.5/ProsvetaNet-Android-1.0.5.apk) | `1.0.5` | 34.0 МБ |
| **Windows** (Windows 10/11 64-bit, установщик) | [`ProsvetaNet-Setup-1.0.5.exe`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.5/ProsvetaNet-Setup-1.0.5.exe) | `1.0.5` | 97.7 МБ |
| **Android TV** (Google TV, Яндекс ТВ, приставки, Android 7.0+) | [`ProsvetaNet-TV-1.0.5.apk`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.5/ProsvetaNet-TV-1.0.5.apk) | `1.0.5` | 34.1 МБ |
| **Контрольные суммы** | [`SHA256SUMS.txt`](https://github.com/ser80073582-dotcom/prosvetanet-apps/releases/download/v1.0.5/SHA256SUMS.txt) | `1.0.5` | — |

Альтернативная загрузка (если GitHub временно недоступен):
- Сайт: [prosvetanet.ru/android.apk](https://prosvetanet.ru/android.apk) · [prosvetanet.ru/tv.apk](https://prosvetanet.ru/tv.apk) · [Личный кабинет](https://prosvetanet.ru/lk)
- Telegram-бот [@prosvetanet_bot](https://t.me/prosvetanet_bot) — отправляет подписанный APK напрямую файлом в чат.

---

## Безопасность и прозрачность

Подробная политика безопасности и архитектура описаны в [SECURITY.md](./SECURITY.md).

- **Официальные сетевые ядра без модификаций:**
  - Windows Desktop использует официальный `XTLS/Xray-core` (`v26.10.29`, SHA-256 `07a332b714a3c0eee047a22a9c0ea749b64df33e4e1ff6d28a8c7f9ef943ce10`) и официально подписанный WireGuard LLC драйвер `wintun.dll` (SHA-256 `e5da8447dc2c320edc0fc52fa01885c103de8c118481f683643cacc3220dafce`).
  - Android и Android TV используют официальный `AndroidLibXrayLite` (`libv2ray.aar` на базе Xray-core 26, SHA-256 `228e169a49c44a7f49474c8eff900201c035f2e1abe16088dfeeaee491544d20`).
- **Аппаратное шифрование секретов на устройстве:** ключи подписки и пользовательские профили (BYOK) шифруются средствами ОС — **Windows DPAPI** (`safeStorage`) на ПК и **Android Keystore AES-256-GCM** на Android / TV.
- **Изоляция и защита от утечек:** строгий `sandbox: true` + `contextIsolation: true` + CSP (`connect-src 'none'`) в Desktop, анти-DNS-утечка в TUN-режиме (`dns-out`), очистка временного конфига после отключения, санитайзер сторонних JSON-подписок и anti-SSRF.
- **Безопасное автообновление:** клиент проверяет обновления только по HTTPS с доверенных доменов `prosvetanet.ru` / `cdn.prosvetanet.ru` и **обязательно сверяет SHA-256** перед запуском установки.
- **Подпись APK:** Android и Android TV приложения подписаны постоянным release-ключом по схеме **APK Signature Scheme v2** — обновления ставятся поверх без сброса настроек.

### Почему Windows SmartScreen или Android могут показывать предупреждение?

До выхода в **Microsoft Store** и **RuStore** установочные файлы распространяются напрямую (sideload):
- **Windows SmartScreen** («Система Windows защитила ваш компьютер») появляется у любого нового `.exe` без платного EV-сертификата Code Signing — в том числе у многих популярных open-source клиентов. Нажмите **«Подробнее» → «Выполнить в любом случае»** после сверки SHA-256 ниже.
- **Android** («Установка из неизвестного источника») — стандартное системное окно для любого APK вне магазина.

---

## Проверка целостности (SHA-256)

Сравните хэш скачанного файла с официальным [`checksums/v1.0.5-SHA256SUMS.txt`](./checksums/v1.0.5-SHA256SUMS.txt):

**Windows (PowerShell):**
```powershell
Get-FileHash .\ProsvetaNet-Setup-1.0.5.exe -Algorithm SHA256
```

**Linux / macOS:**
```bash
sha256sum ProsvetaNet-Android-1.0.5.apk
```

Актуальные хэши **`v1.0.5`**:
- `ProsvetaNet-Android-1.0.5.apk`: `d5476da4b3bef8ae88c687acece61ecdd21a468172f93b049a7e73c8fd7af6d3`
- `ProsvetaNet-Setup-1.0.5.exe`: `bb871760fcf009ad4177b9ae8521b652e696ab850e92db749f5fc42b8c6b248a`
- `ProsvetaNet-TV-1.0.5.apk`: `c63da401a885dc211f3e9f2cc5cbfca1da9e61110cc3c951a02631814b3ea573`
