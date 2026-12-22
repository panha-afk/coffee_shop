# ហាងកាហ្វេ — Coffee Shop (Flutter)

មុខងារ៖ ម៉ឺនុយតាមប្រភេទ, កន្ត្រក, គណនាតម្លៃសរុប, ការកម្ម៉ង់សាកល្បង។

## ដំណើរការលើកុំព្យូទ័រ

```bash
flutter create . --project-name coffee_shop --platforms=web,android
flutter pub get
flutter test
flutter run -d chrome
```

## Docker

```bash
docker compose up --build   # http://localhost:8080
```

## ដាក់លើ GitHub

បង្កើត repository ទទេឈ្មោះ `coffee_shop` លើ github.com រួច៖

```bash
git remote add origin https://github.com/<USERNAME>/coffee_shop.git
git push -u origin main
```

## DevOps

| Workflow | ពេលណា | ធ្វើអ្វី |
|---|---|---|
| `ci.yml` | push ទៅ `main` ឬ pull request | analyze + test |
| `release.yml` | push tag `v*` | test, build APK ទៅ GitHub Releases, push web image ទៅ GHCR |

ចេញកំណែថ្មី៖ `git tag v1.0.0 && git push origin v1.0.0`

> APK នេះប្រើ debug signing key។ មុនដាក់លើ Play Store ត្រូវ commit ថត `android/` ហើយកំណត់ release keystore តាម GitHub Secrets។
