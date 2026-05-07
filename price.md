# Pricing Configuration

## Monetization Model: Subscription (IAP)

## Subscription Group
- **Group Name**: SoloCRM Premium
- **Group ID**: Auto-generated

## Subscription Tiers

### 1. Monthly Subscription
- **Reference Name**: Monthly Premium
- **Product ID**: `com.zzoutuo.SoloCRM.monthly`
- **Price**: $4.99 per month
- **Display Name**: SoloCRM Premium Monthly
- **Description**: Full CRM power, monthly billing
- **Localization**: English (US)

### 2. Yearly Subscription
- **Reference Name**: Yearly Premium
- **Product ID**: `com.zzoutuo.SoloCRM.yearly`
- **Price**: $29.99 per year (50% savings vs monthly)
- **Display Name**: SoloCRM Premium Yearly
- **Description**: Full CRM power, annual savings
- **Localization**: English (US)

### 3. Lifetime Purchase
- **Reference Name**: Lifetime Access
- **Product ID**: `com.zzoutuo.SoloCRM.lifetime`
- **Price**: $79.99 one-time
- **Display Name**: SoloCRM Lifetime
- **Description**: Pay once, CRM forever
- **Note**: No ongoing server costs; local-first app with optional iCloud

## Free Tier Features
- Up to 10 contacts
- Up to 5 active deals
- Basic pipeline view
- Today view with follow-ups

## Premium Features (Unlocked with Subscription)
- Unlimited contacts
- Unlimited deals
- Full Kanban pipeline with drag-and-drop
- Revenue insights and charts
- Follow-up notifications
- iCloud sync
- Spotlight search
- Widget support
- Export data

## Free Trial
- **Duration**: 7 days
- **Type**: Free trial (auto-converts to paid)

## Policy Pages Required
- Support Page: ✅ (Must include subscription management info)
- Privacy Policy: ✅
- Terms of Use: ✅ (REQUIRED for subscription apps)

## Apple IAP Compliance Checklist
- [ ] Auto-renewal terms included in Terms
- [ ] Cancellation instructions included
- [ ] Pricing clearly stated
- [ ] Free trial terms included
- [ ] Restore purchases functionality implemented
