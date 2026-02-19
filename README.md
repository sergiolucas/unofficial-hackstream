# 🟢 HackStream

Cliente Android no oficial para [hackstream.io](https://hackstream.io) — plataforma de vídeo de ciberseguridad, hacking ético, CTF y herramientas.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![License](https://img.shields.io/badge/license-MIT-00FF88)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Android-3DDC84?logo=android&logoColor=white)](https://developer.android.com)

---

## Capturas de pantalla

| Shorts | Videos | Buscar | Watch |
|:---:|:---:|:---:|:---:|
| ![Shorts](screenshots/shorts.png) | ![Videos](screenshots/videos.png) | ![Buscar](screenshots/search.png) | ![Watch](screenshots/watch.png) |

---

## Características

- **Shorts** — feed vertical estilo TikTok con reproducción automática inline. El vídeo se pausa al deslizar y se reanuda al volver.
- **Videos** — lista full-width estilo YouTube con 13 categorías filtrables y ordenación por recientes o populares. Paginación infinita.
- **Buscar** — búsqueda en tiempo real con debounce de 400 ms.
- **Watch** — reproductor embebido de Odysee con metadatos completos, info del creador y descripción.

---

## Instalación

**Requisitos:** Flutter 3.x · Android 5.0+ (API 21+)

```bash
git clone https://github.com/<tu-usuario>/hackstream.git
cd hackstream
flutter pub get
flutter run
```

---

## Stack

| Paquete | Uso |
|---|---|
| [provider](https://pub.dev/packages/provider) | State management |
| [go_router](https://pub.dev/packages/go_router) | Navegación |
| [http](https://pub.dev/packages/http) | API REST |
| [cached_network_image](https://pub.dev/packages/cached_network_image) | Thumbnails con caché |
| [webview_flutter](https://pub.dev/packages/webview_flutter) | Reproductor Odysee embed |

---

## API

Base URL: `https://hackstream.io/api`

| Endpoint | Uso |
|---|---|
| `GET /search?isShort=false&sort=recent&page=1&limit=12` | Vídeos paginados |
| `GET /search?isShort=true&page=1&limit=10` | Shorts paginados |
| `GET /search?categoryId=<id>&page=1` | Filtro por categoría |
| `GET /search/advanced?q=<query>` | Búsqueda avanzada |

---

## Arquitectura

```
lib/
├── main.dart
├── router.dart
├── models/
│   └── video.dart
├── services/
│   └── api_service.dart
├── providers/
│   ├── shorts_provider.dart
│   ├── browse_provider.dart
│   └── search_provider.dart
├── screens/
│   ├── main_scaffold.dart
│   ├── shorts_screen.dart
│   ├── browse_screen.dart
│   ├── search_screen.dart
│   └── watch_screen.dart
└── widgets/
    ├── video_embed.dart
    ├── short_page.dart
    ├── video_card.dart
    ├── video_grid.dart
    ├── search_bar_widget.dart
    ├── category_filter.dart
    └── sort_toggle.dart
```

---

## Licencia

MIT © 2026 — No afiliado oficialmente con hackstream.io
