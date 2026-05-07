# Git Repositories

## Main App (iOS Application)

| Item | Value |
|------|-------|
| **Repository Name** | SoloCRM |
| **Git URL** | git@github.com:asunnyboy861/SoloCRM.git |
| **Repo URL** | https://github.com/asunnyboy861/SoloCRM |
| **Visibility** | Public |
| **Primary Language** | Swift |
| **GitHub Pages** | ✅ **ENABLED** (from `/docs` folder) |

## Policy Pages (Deployed from Main Repository /docs)

| Page | URL | Status |
|------|-----|--------|
| Landing Page | https://asunnyboy861.github.io/SoloCRM/ | ⏳ Pending |
| Support | https://asunnyboy861.github.io/SoloCRM/support.html | ⏳ Pending |
| Privacy Policy | https://asunnyboy861.github.io/SoloCRM/privacy.html | ⏳ Pending |
| Terms of Use | https://asunnyboy861.github.io/SoloCRM/terms.html | ⏳ Pending (subscription app) |

## Repository Structure

```
SoloCRM/
├── SoloCRM/                           # iOS App Source Code
│   ├── SoloCRM.xcodeproj/             # Xcode Project
│   ├── SoloCRM/                       # Swift Source Files
│   │   ├── Views/
│   │   │   ├── Today/
│   │   │   ├── Contacts/
│   │   │   ├── Pipeline/
│   │   │   ├── Insights/
│   │   │   ├── Settings/
│   │   │   └── Shared/
│   │   ├── Models/
│   │   ├── ViewModels/
│   │   └── Assets.xcassets/
│   └── ...
├── docs/                              # Policy Pages (GitHub Pages source)
│   ├── index.html                     # Landing Page
│   ├── support.html                   # Support Page
│   ├── privacy.html                   # Privacy Policy
│   └── terms.html                     # Terms of Use (subscription required)
├── .github/workflows/
│   └── deploy.yml                     # GitHub Pages deployment
├── us.md                              # English Development Guide
├── keytext.md                         # App Store Metadata
├── capabilities.md                    # Capabilities Configuration
├── icon.md                            # App Icon Details
├── price.md                           # Pricing Configuration
└── nowgit.md                          # This File
```
