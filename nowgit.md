# SoloCRM - NowGit

## Project Overview
SoloCRM is a lightweight, single-user CRM app designed for freelancers and solo entrepreneurs. It provides essential contact management, deal pipeline tracking, follow-up reminders, and revenue insights — all without the complexity of enterprise CRM solutions.

## Tech Stack
- **Language**: Swift 5.9+
- **UI Framework**: SwiftUI
- **Data Persistence**: SwiftData
- **Cloud Sync**: CloudKit (optional)
- **Payments**: StoreKit 2
- **Notifications**: UserNotifications
- **Minimum iOS**: 17.0

## Architecture
- **Pattern**: MVVM (Model-View-ViewModel)
- **Data Layer**: SwiftData models with `@Model` macro
- **View Layer**: SwiftUI views organized by feature (Today, Contacts, Pipeline, Insights, Settings)
- **ViewModels**: ObservableObject-based managers for purchases and notifications

## Project Structure
```
SoloCRM/
├── SoloCRM.xcodeproj
├── SoloCRM/
│   ├── SoloCRMApp.swift          # App entry point
│   ├── ContentView.swift         # Main tab view
│   ├── Models/
│   │   ├── Contact.swift         # Contact data model
│   │   ├── Deal.swift            # Deal data model with pipeline stages
│   │   ├── FollowUp.swift        # Follow-up reminder model
│   │   └── Activity.swift        # Activity log model
│   ├── ViewModels/
│   │   ├── PurchaseManager.swift # StoreKit 2 purchase management
│   │   └── NotificationManager.swift # Local notification scheduling
│   ├── Views/
│   │   ├── Today/
│   │   │   ├── TodayView.swift
│   │   │   └── FollowUpSectionView.swift
│   │   ├── Contacts/
│   │   │   ├── ContactsView.swift
│   │   │   ├── ContactDetailView.swift
│   │   │   └── AddContactView.swift
│   │   ├── Pipeline/
│   │   │   ├── PipelineView.swift
│   │   │   ├── PipelineColumnView.swift
│   │   │   ├── DealCardView.swift
│   │   │   └── AddDealView.swift
│   │   ├── Insights/
│   │   │   └── InsightsView.swift
│   │   ├── Settings/
│   │   │   ├── SettingsView.swift
│   │   │   └── ContactSupportView.swift
│   │   └── Shared/
│   │       └── MetricCard.swift
│   └── Assets.xcassets/
├── us.md              # English development guide
├── capabilities.md    # App capabilities
├── price.md           # Pricing configuration
├── icon.md            # Icon specification
├── keytext.md         # App Store metadata
└── nowgit.md          # This file
```

## Key Features
1. **Today Dashboard**: Daily overview with follow-ups, active deals, and quick actions
2. **Contact Management**: Add, search, and manage client contacts with company info
3. **Deal Pipeline**: Visual Kanban board with drag-and-drop stage transitions
4. **Revenue Insights**: Charts showing monthly revenue, pipeline breakdown, and win rates
5. **Follow-up Reminders**: Local notifications for scheduled follow-ups
6. **Premium Subscription**: StoreKit 2-based subscription with monthly/annual options
7. **iCloud Sync**: Optional CloudKit sync across devices
8. **Contact Support**: In-app feedback submission via REST API

## Build & Run
1. Open `SoloCRM.xcodeproj` in Xcode 15+
2. Select "SoloCRM" scheme and an iOS 17+ simulator
3. Build and run (Cmd+R)

## Deployment
- **Repository**: https://github.com/asunnyboy861/SoloCRM
- **Policy Pages**: https://asunnyboy861.github.io/SoloCRM/
- **Backend**: Cloudflare Workers for feedback submission

## Environment Requirements
- macOS 14.0+
- Xcode 15.0+
- iOS 17.0+ (deployment target)
- Swift 5.9+
