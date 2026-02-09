# Routa Localization Implementation Guide

## Overview
This guide explains how to implement localization in the Routa iOS app using the newly created `Localizable.xcstrings` file and `StringLocalizable.swift` helper.

## Files Created

### 1. `/Routa/Localizable.xcstrings`
This is the main localization file containing all string translations in Turkish (tr) and English (en). It uses the modern `.xcstrings` format supported by Xcode 15+.

### 2. `/Routa/Utilities/StringLocalizable.swift`
This file contains:
- String extension for easy localization
- `LocalizationKeys` struct with organized key constants

## How to Use Localization

### Method 1: Using LocalizationKeys (Recommended)
This is the safest method as it provides compile-time checking:

```swift
// Before
Text("Giriş Yap")

// After
Text(LocalizationKeys.Auth.signIn.localized)
```

### Method 2: Using String Keys Directly
```swift
// Before
Text("Giriş Yap")

// After
Text("auth.signIn".localized)
```

### Method 3: With Format Arguments
```swift
// For strings with dynamic values
let message = "route.day".localized(with: dayNumber)
```

## Implementation Steps

### Step 1: Add Localizable.xcstrings to Xcode Project
1. Open your Xcode project
2. Right-click on the `Routa` folder
3. Select "Add Files to Routa"
4. Select `Localizable.xcstrings`
5. Make sure "Copy items if needed" is checked
6. Click "Add"

### Step 2: Add StringLocalizable.swift to Xcode Project
Follow the same steps as above for `Utilities/StringLocalizable.swift`

### Step 3: Configure Project for Localization
1. Select your project in Xcode
2. Go to Project Settings → Info tab
3. Under "Localizations", ensure both:
   - English (en) - Development Language
   - Turkish (tr)
   are present

### Step 4: Update Your Code

#### Example: AuthGatewayView.swift

**Before:**
```swift
Text("Giriş Yap")
Text("Hesap Oluştur")
Text("Ad Soyad")
```

**After:**
```swift
Text(LocalizationKeys.Auth.signIn.localized)
Text(LocalizationKeys.Auth.createAccount.localized)
Text(LocalizationKeys.Auth.Field.fullName.localized)
```

#### Example: SearchView.swift

**Before:**
```swift
TextField("Destinasyon ara...", text: $searchText)
Text("Popüler Destinasyonlar")
```

**After:**
```swift
TextField(LocalizationKeys.Search.placeholder.localized, text: $searchText)
Text(LocalizationKeys.Search.popularDestinations.localized)
```

## Quick Find & Replace Guide

Here's a systematic approach to update all files:

### Auth Strings
```
"Giriş Yap" → LocalizationKeys.Auth.signIn.localized
"Hesap Oluştur" → LocalizationKeys.Auth.createAccount.localized
"İptal" → LocalizationKeys.Common.cancel.localized
"Kapat" → LocalizationKeys.Common.close.localized
"Tamam" → LocalizationKeys.Common.ok.localized
"Ad Soyad" → LocalizationKeys.Auth.Field.fullName.localized
"E-posta" → LocalizationKeys.Auth.Field.email.localized
"Şifre" → LocalizationKeys.Auth.Field.password.localized
"Misafir Olarak Devam Et" → LocalizationKeys.Auth.continueAsGuest.localized
"Kullanım Koşulları" → LocalizationKeys.Auth.terms.localized
"Gizlilik Politikası" → LocalizationKeys.Auth.privacy.localized
```

### Search Strings
```
"Destinasyon ara..." → LocalizationKeys.Search.placeholder.localized
"Tümü" → LocalizationKeys.Search.Category.all.localized
"Tarihi" → LocalizationKeys.Search.Category.historical.localized
"Sahil" → LocalizationKeys.Search.Category.beach.localized
"Doğa" → LocalizationKeys.Search.Category.nature.localized
"Popüler Destinasyonlar" → LocalizationKeys.Search.popularDestinations.localized
"Filtreler" → LocalizationKeys.Search.filters.localized
```

### Profile Strings
```
"İstatistikler" → LocalizationKeys.Profile.statistics.localized
"Başarılar" → LocalizationKeys.Profile.achievements.localized
"Geziler" → LocalizationKeys.Profile.trips.localized
"Profili Düzenle" → LocalizationKeys.Profile.edit.localized
```

### Route Strings
```
"Rota Oluştur" → LocalizationKeys.Route.create.localized
"Seyahat Süresi" → LocalizationKeys.Route.travelDuration.localized
"Bütçe Tipi" → LocalizationKeys.Route.budgetType.localized
"Gün" → LocalizationKeys.Route.day.localized
```

## Priority Files to Update

Update these files first (highest user visibility):

1. **Authentication**
   - `Routa/Features/Auth/AuthGatewayView.swift`
   - `Routa/Features/Auth/AuthView.swift`

2. **Search & Home**
   - `Routa/SearchView.swift`
   - `Routa/HomeView.swift`

3. **Profile**
   - `Routa/Features/Profile/ProfileView.swift`

4. **Route Generator**
   - `Routa/Features/RouteGenerator/RouteGeneratorView.swift`
   - `Routa/Features/RouteGenerator/GeneratedRouteView.swift`

5. **Destination Details**
   - `Routa/Features/Destination/DestinationPlaceDetail.swift`
   - `Routa/Features/Destination/ModernDestinationDetailView.swift`

6. **Settings**
   - `Routa/Views/Settings/AboutView.swift`
   - `Routa/Views/Settings/PrivacyPolicyView.swift`
   - `Routa/Views/Settings/TermsOfServiceView.swift`

## Testing Localization

### Test in Different Languages
1. Run your app in the simulator
2. Go to iOS Settings → General → Language & Region
3. Change "iPhone Language" to Turkish or English
4. Restart your app
5. Verify all strings are displaying correctly

### Test in Xcode
1. Edit your scheme (Product → Scheme → Edit Scheme)
2. Go to Run → Options tab
3. Under "App Language", select Turkish or English
4. Run the app

## Common Patterns

### Alert Messages
```swift
// Before
.alert("Hata", isPresented: $showAlert) {
    Button("Tamam") { }
}

// After
.alert(LocalizationKeys.Common.error.localized, isPresented: $showAlert) {
    Button(LocalizationKeys.Common.ok.localized) { }
}
```

### Navigation Titles
```swift
// Before
.navigationTitle("Ayarlar")

// After
.navigationTitle(LocalizationKeys.Settings.title.localized)
```

### Buttons
```swift
// Before
Button("Giriş Yap") { }

// After
Button(LocalizationKeys.Auth.signIn.localized) { }
```

## Adding New Strings

When you need to add a new localized string:

1. **Add to `Localizable.xcstrings`:**
```json
"newKey.identifier" : {
  "extractionState" : "manual",
  "localizations" : {
    "en" : {
      "stringUnit" : {
        "state" : "translated",
        "value" : "English Text"
      }
    },
    "tr" : {
      "stringUnit" : {
        "state" : "translated",
        "value" : "Turkish Text"
      }
    }
  }
}
```

2. **Add to `LocalizationKeys` in StringLocalizable.swift:**
```swift
struct NewSection {
    static let identifier = "newKey.identifier"
}
```

3. **Use in your code:**
```swift
Text(LocalizationKeys.NewSection.identifier.localized)
```

## Best Practices

1. **Always use LocalizationKeys** for compile-time safety
2. **Don't hardcode strings** in UI components
3. **Keep keys organized** by feature/screen
4. **Use descriptive key names** (e.g., `auth.error.invalidEmail` instead of `error1`)
5. **Test in both languages** before committing
6. **Update both languages** when adding new strings

## Troubleshooting

### Strings not appearing in the app?
1. Verify `Localizable.xcstrings` is added to your Xcode target
2. Clean build folder (Cmd+Shift+K)
3. Rebuild the project

### Wrong language showing?
1. Check device/simulator language settings
2. Verify both languages are configured in project settings

### Key not found errors?
1. Check that the key exists in `Localizable.xcstrings`
2. Verify the key string matches exactly (case-sensitive)

## Statistics

- **Total Localization Keys**: 200+
- **Languages Supported**: English (en), Turkish (tr)
- **Files Needing Updates**: ~70 Swift files
- **High Priority Files**: 15 files

## Next Steps

1. Add `Localizable.xcstrings` and `StringLocalizable.swift` to your Xcode project
2. Configure project localization settings
3. Start updating files, beginning with high-priority files listed above
4. Test thoroughly in both languages
5. Commit changes to version control

---

**Note**: This is a comprehensive localization system. You can update files gradually, starting with the most user-facing screens first.
