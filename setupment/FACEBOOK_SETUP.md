# Facebook Login Setup Instructions

## Step 1: Create a Facebook App

1. Go to [Facebook Developers](https://developers.facebook.com/)
2. Click "My Apps" → "Create App"
3. Choose "Consumer" as the app type
4. Fill in your app details:
   - App Name: Taskapp (or your preferred name)
   - App Contact Email: your email
5. Click "Create App"

## Step 2: Get Your App ID and Client Token

1. In your Facebook App dashboard, go to **Settings** → **Basic**
2. Copy your **App ID** (it looks like: `1234567890123456`)
3. Copy your **App Secret** (click "Show" to reveal it)
4. Go to **Settings** → **Advanced**
5. Find **Client Token** and copy it

## Step 3: Configure Android

Edit `android/app/src/main/res/values/strings.xml`:

Replace:
```xml
<string name="facebook_app_id">YOUR_APP_ID</string>
<string name="facebook_client_token">YOUR_CLIENT_TOKEN</string>
```

With your actual values:
```xml
<string name="facebook_app_id">1234567890123456</string>
<string name="facebook_client_token">your_client_token_here</string>
```

## Step 4: Configure iOS

Edit `ios/Runner/Info.plist`:

1. Replace `YOUR_APP_ID` with your actual App ID in:
   - Line 68: `<string>fbYOUR_APP_ID</string>` → `<string>fb1234567890123456</string>`
   - Line 79: `<string>YOUR_APP_ID</string>` → `<string>1234567890123456</string>`

2. Replace `YOUR_CLIENT_TOKEN` with your actual Client Token:
   - Line 81: `<string>YOUR_CLIENT_TOKEN</string>` → `<string>your_client_token_here</string>`

3. Replace `YOUR_CLIENT_ID` with your Google Client ID (for Google login):
   - Line 74: `<string>com.googleusercontent.apps.YOUR_CLIENT_ID</string>` → `<string>com.googleusercontent.apps.your-google-client-id</string>`

## Step 5: Add Facebook Login Product

1. In Facebook App dashboard, go to **Products** → **Facebook Login**
2. Click "Set Up"
3. Go to **Settings** under Facebook Login
4. Add **Valid OAuth Redirect URIs**:
   - `fbYOUR_APP_ID://authorize` (replace YOUR_APP_ID with your actual App ID)
5. Add **Bundle ID** (iOS): Your iOS bundle identifier
6. Add **Package Name** (Android): `com.example.taskapp`
7. Add **Class Name** (Android): `com.example.taskapp.MainActivity`

## Step 6: Test

1. Run `flutter clean`
2. Run `flutter pub get`
3. Run `flutter run`

**Note:** The Facebook login will only work after you complete these steps. Until then, you'll see configuration errors, but Google login should work if configured.

