# ABM Engineering Group website

Flutter Web rebuild of the ABM Engineering Group website.

## Local development

```powershell
flutter pub get
flutter run -d chrome
```

Run checks and build the web app with:

```powershell
flutter analyze
flutter test
flutter build web --release
```

## GitHub Pages

The `dev` branch in the `sudovinay01/abmengg.com-Website` fork deploys through
the GitHub Actions workflow in `.github/workflows/deploy-pages.yml`. The
workflow builds with the repository-path base URL, adds a Flutter route
entry page for each clean route, and omits the source site's custom domain.
