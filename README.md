# Adil Hussein — Flutter Portfolio

A stunning, responsive Flutter portfolio app built for **web, Android & iOS**.

## ✨ Features

- **Navy-blue dark theme** with electric blue accents & animated particle background
- **GetX** state management + named route navigation (browser back/forward works)
- **WhatsApp direct link** — opens WhatsApp with pre-typed message
- **Fully responsive** — mobile, tablet, desktop layouts
- **All 11 projects** with real screenshots, descriptions, category tags, year
- **Expandable project cards** with hover animations
- **Auto-rotating hero showcase** with thumbnail strip
- **Animated skill bars** with staggered delays
- **Color-coded experience timeline**
- **Contact form** → opens mail client pre-filled
- **Project detail modal** on card click
- **Lightbox-style** full image view

## 📁 Structure

```
lib/
├── main.dart
├── bindings/
│   └── app_bindings.dart
├── controllers/
│   └── portfolio_controller.dart
├── models/
│   └── project_model.dart          # All 11 projects data
├── routes/
│   └── app_routes.dart             # Named routes for browser nav
├── utils/
│   └── app_theme.dart              # Colors, typography, helpers
├── views/
│   ├── app_shell.dart              # Top nav + bottom nav + routing
│   ├── home/home_screen.dart
│   ├── projects/projects_screen.dart
│   ├── about/about_screen.dart
│   └── contact/contact_screen.dart
└── widgets/
    └── shared_widgets.dart         # GlassCard, NeonCard, buttons, canvas bg
assets/
└── images/                         # All 11 project screenshots
```

## 🚀 Run

```bash
# Install dependencies
flutter pub get

# Run on Chrome (web)
flutter run -d chrome

# Run on mobile
flutter run

# Build for web (deploy to GitHub Pages)
flutter build web --release --base-href "/"

# The built site is in: build/web/
```

## 🌐 Deploy to GitHub Pages

```bash
# 1. Build
flutter build web --release

# 2. Go to your GitHub repo settings → Pages
# 3. Upload everything from build/web/ to the gh-pages branch
# OR use this one-liner with ghp-import:
pip install ghp-import
ghp-import -n -p -f build/web
```

## ✏️ Customize

- **Your info**: Edit `lib/utils/app_theme.dart` (name, email, phone)
- **Projects**: Edit `lib/models/project_model.dart` → `ProjectData.all`  
- **Experience**: Edit `lib/controllers/portfolio_controller.dart` → `experience` getter
- **Skills**: Edit `lib/controllers/portfolio_controller.dart` → `skills` getter
- **Colors**: Edit `AppColors` in `lib/utils/app_theme.dart`
- **Social links**: Search for `linkedin.com`, `github.com` in contact_screen.dart

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `get` ^4.6.6 | State management + routing |
| `google_fonts` ^6.2.1 | Syne + DM Sans fonts |
| `animate_do` ^3.3.4 | Scroll animations |
| `url_launcher` ^6.2.5 | WhatsApp, email, phone links |
| `visibility_detector` ^0.4.0+2 | Trigger animations on scroll |
| `smooth_page_indicator` ^1.1.0 | Carousel indicators |
