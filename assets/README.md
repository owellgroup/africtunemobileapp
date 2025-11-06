# Assets Directory

Place your assets files here:

## Required Files

1. **Logo and Icon**:
   - `images/icon.png` - App icon (circular, recommended 512x512)
   - `images/logo.png` - Full logo (if available)

2. **Fonts** (Optional):
   - `fonts/Poppins-Regular.ttf`
   - `fonts/Poppins-Medium.ttf`
   - `fonts/Poppins-SemiBold.ttf`
   - `fonts/Poppins-Bold.ttf`

3. **Animations** (Optional):
   - `animations/*.json` - Lottie animation files

## Directory Structure

```
assets/
├── images/
│   ├── icon.png
│   └── logo.png
├── icons/
├── animations/
└── fonts/
    ├── Poppins-Regular.ttf
    ├── Poppins-Medium.ttf
    ├── Poppins-SemiBold.ttf
    └── Poppins-Bold.ttf
```

## Notes

- The app will use the icon from `public/icon.png` in the web app
- Copy it to `assets/images/icon.png` in the Flutter app
- If fonts are not available, the app will use system fonts

