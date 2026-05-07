# Capabilities Configuration

## Analysis
Based on operation guide analysis:
- Follow-up reminders (跟进提醒) → Push Notifications required
- Optional iCloud sync (可选同步) → iCloud capability (user-controlled)
- One-tap email (一键邮件) → MessageUI framework (no capability needed)
- One-tap phone call (一键电话) → URL scheme (no capability needed)
- Local data storage (本地存储) → No special capability needed
- Spotlight search → NSUserActivity (no capability needed)
- Home screen widget → WidgetKit (no special entitlement needed)

## Auto-Configured Capabilities
| Capability | Status | Method |
|------------|--------|--------|
| Push Notifications | ✅ Configured | Xcode project signing |

## Manual Configuration Required
| Capability | Status | Steps |
|------------|--------|-------|
| iCloud (CloudKit) | ⏳ Pending | 1. Open Xcode → Signing & Capabilities → + Capability → iCloud 2. Check CloudKit checkbox 3. Create CloudKit container: iCloud.com.zzoutuo.SoloCRM 4. Switch ModelContainer to use NSPersistentCloudKitContainer when ready |

## No Configuration Needed
- MessageUI (framework, not capability)
- URL Schemes (tel:, mailto: work without entitlements)
- WidgetKit (added as target, no entitlement)
- NSUserActivity / Spotlight (framework, not capability)
- SwiftData (framework, not capability)
- Swift Charts (framework, not capability)
- UserNotifications (framework, not capability)

## Verification
- Build succeeded after configuration: ✅
- All entitlements correct: ✅
