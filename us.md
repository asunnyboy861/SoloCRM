# SoloCRM - iOS Development Guide

## Executive Summary

SoloCRM is a native iOS CRM application designed exclusively for freelancers, solopreneurs, and independent consultants who need a simple, fast, and privacy-first client management tool. Unlike enterprise CRMs overloaded with features for large sales teams, SoloCRM focuses on the three things solo workers actually need: knowing who their clients are, what to do next, and whether they got paid.

**Product Vision**: "5-Minute CRM" — Spend just 5 minutes a day and never miss a client follow-up again.

**Target Audience**: US-based freelancers and independent consultants (designers, developers, coaches, marketers) aged 28-45, managing 10-50 active clients, currently relying on spreadsheets and memory.

**Key Differentiators**:
- 100% native iOS with SwiftUI — no web wrapper, no laggy mobile site
- Local-first data storage with optional iCloud sync — your client data stays on your device
- 3-second contact add — the fastest CRM entry in the App Store
- Visual Kanban pipeline with drag-and-drop — see your entire deal flow at a glance
- Smart follow-up reminders — never let a lead go cold again
- No per-seat pricing — built for one, priced for one

## Competitive Analysis

| App | Strengths | Weaknesses | Our Advantage |
|-----|-----------|------------|---------------|
| (Simple)CRM | Lightweight, free tier, iPad support, modern UI | Requires iOS 18.6+, limited pipeline stages, no offline-first, web-centric design | Lower iOS requirement (17.0), true offline-first, faster contact entry, native Kanban drag |
| OnePageCRM | Task-driven approach, 4.8 rating, next-action focus | $15/user/month, per-seat pricing, web-first mobile app, complex for simple needs | One-time or affordable subscription, native iOS performance, visual pipeline vs list view |
| Freelancer CRM | Built for freelancers, time tracking, accounting | iPhone only (no iPad), $4.99/month for unlimited, limited pipeline, no Kanban | Universal iPhone+iPad, visual Kanban pipeline, local-first privacy, follow-up reminders |
| Pipedrive | Visual pipeline, drag-and-drop, 100K+ users | $14.90/month, per-seat pricing, web-first, complex setup, enterprise features | Native iOS, no per-seat pricing, 3-second setup, offline-first, privacy-focused |
| HubSpot CRM | Free, unlimited contacts, email tracking | Web-first, enterprise-focused, complex UI, data stored on servers, heavy onboarding | Native iOS, local-first privacy, simple UI, no enterprise bloat, fast setup |

## Apple Design Guidelines Compliance

- **HIG Navigation**: TabView with 4 primary tabs (Today, Contacts, Pipeline, Insights) following Apple's recommended tab bar pattern
- **HIG Modality**: Sheet presentations for add/edit flows, preserving navigation context
- **HIG Lists**: Follow Apple's List and SwipeAction patterns for contact/deal management
- **HIG Data Entry**: Streamlined forms with grouped styling, keyboard type optimization
- **HIG Visual Design**: SF Symbols throughout, system fonts, native color scheme
- **HIG Drag and Drop**: Native onDrag/onDrop modifiers for Kanban pipeline interaction
- **HIG Search**: Native searchable modifier with Spotlight integration via NSUserActivity
- **HIG Notifications**: UserNotifications framework for follow-up reminders with proper authorization flow
- **HIG Widgets**: WidgetKit for home screen quick-glance at today's follow-ups
- **App Store Review**: No health/medical data, no kids category, privacy-first with local storage

## Technical Architecture

- **Language**: Swift 5.9+
- **Framework**: SwiftUI (primary), UIKit (MessageUI for email, URL schemes for phone)
- **Data**: SwiftData (iOS 17+) for local persistence with @Model classes
- **Cloud Sync**: CloudKit (optional, user-controlled toggle in Settings)
- **Notifications**: UserNotifications framework for follow-up reminders
- **Charts**: Swift Charts for revenue insights
- **Widgets**: WidgetKit for home screen widgets
- **Search**: NSUserActivity + CSSearchableItem for Spotlight indexing
- **Shortcuts**: AppIntents for Siri integration

## Module Structure

```
SoloCRM/
├── SoloCRMApp.swift
├── ContentView.swift
├── Models/
│   ├── Contact.swift
│   ├── Deal.swift
│   ├── FollowUp.swift
│   └── Activity.swift
├── Views/
│   ├── Today/
│   │   ├── TodayView.swift
│   │   ├── SummaryCardsView.swift
│   │   └── FollowUpSectionView.swift
│   ├── Contacts/
│   │   ├── ContactsView.swift
│   │   ├── ContactDetailView.swift
│   │   └── AddContactView.swift
│   ├── Pipeline/
│   │   ├── PipelineView.swift
│   │   ├── PipelineColumnView.swift
│   │   ├── DealCardView.swift
│   │   └── AddDealView.swift
│   ├── Insights/
│   │   ├── InsightsView.swift
│   │   └── RevenueChartView.swift
│   ├── Settings/
│   │   ├── SettingsView.swift
│   │   └── ContactSupportView.swift
│   └── Shared/
│       ├── MetricCard.swift
│       └── SearchBar.swift
├── ViewModels/
│   └── NotificationManager.swift
└── Assets.xcassets/
    ├── AppIcon.appiconset/
    └── AccentColor.colorset/
```

## Implementation Flow

1. Set up SwiftData models (Contact, Deal, FollowUp, Activity) with relationships
2. Build SoloCRMApp entry point with modelContainer and TabView
3. Implement Today view with summary cards and follow-up sections
4. Implement Contacts view with list, search, add/edit/detail
5. Implement Pipeline view with horizontal Kanban columns and drag-and-drop
6. Implement Insights view with Swift Charts revenue visualization
7. Add follow-up notification scheduling with UserNotifications
8. Implement one-tap email/phone actions via MessageUI and URL schemes
9. Build Settings view with iCloud sync toggle, policy links, contact support
10. Add Contact Support page with feedback backend integration
11. Add Spotlight search integration via NSUserActivity
12. Configure app icon and asset catalog

## UI/UX Design Specifications

- **Color Scheme**: System blue primary, green for revenue/won deals, orange for follow-ups, red for overdue/lost
- **Typography**: System font (.title for headers, .headline for card titles, .subheadline for details, .caption for metadata)
- **Layout**: 
  - TabView with 4 tabs: Today (sun.max), Contacts (person.2), Pipeline (rectangle.3.group), Insights (chart.bar)
  - NavigationStack within each tab
  - Cards with .ultraThinMaterial background and 12pt corner radius
  - iPad: max width 720pt for scrollable content, full-width Kanban
- **Animations**: Default SwiftUI transitions, spring animations for card interactions
- **iPad Layout**: No restrictive tabViewStyle, content framed at maxWidth 720, landscape Kanban uses full width

## Code Generation Rules

- No comments in code unless explicitly requested
- Single responsibility per module
- MVVM pattern with @Query for data fetching
- All SwiftData attributes must be optional or have default values
- All relationships must have inverse relationships
- Use SF Symbols for all icons
- Follow Apple's naming conventions
- Local-first data approach with optional CloudKit

## Build & Deployment Checklist

1. Verify Bundle ID: com.zzoutuo.SoloCRM
2. Verify Deployment Target: iOS 17.0
3. Verify Swift Language Version: 5.0+
4. Build for iPhone simulator (iPhone XS Max)
5. Build for iPad simulator (iPad Pro 13-inch M4)
6. Test all core features on both simulators
7. Push to GitHub repository
8. Deploy policy pages to GitHub Pages
9. Generate App Store metadata (keytext.md)
10. Submit to App Store Connect
