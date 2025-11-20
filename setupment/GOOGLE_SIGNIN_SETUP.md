# Google Sign-In Setup Instructions

## Your SHA-1 Fingerprint (Debug)
```
01:59:7D:09:CA:5A:2D:7C:A1:4E:AB:13:B6:2B:9E:B4:2C:5C:B9:5E
```

## Step 1: Create OAuth 2.0 Credentials in Google Cloud Console

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select an existing one
3. Enable **Google Sign-In API**:
   - Go to **APIs & Services** → **Library**
   - Search for "Google Sign-In API" or "Google+ API"
   - Click **Enable**

## Step 2: Create OAuth 2.0 Client ID

1. Go to **APIs & Services** → **Credentials**
2. Click **+ CREATE CREDENTIALS** → **OAuth client ID**
3. If prompted, configure the OAuth consent screen first:
   - Choose **External** (unless you have a Google Workspace)
   - Fill in required fields (App name, User support email, Developer contact)
   - Add your email to test users
   - Save and continue
4. Create OAuth Client ID:
   - Application type: **Android**
   - Name: **Taskapp Android** (or any name)
   - Package name: `com.example.taskapp` (must match your app's package name)
   - SHA-1 certificate fingerprint: `01:59:7D:09:CA:5A:2D:7C:A1:4E:AB:13:B6:2B:9E:B4:2C:5C:B9:5E`
5. Click **Create**
6. Copy the **Client ID** (looks like: `123456789-abc.apps.googleusercontent.com`)

## Step 3: Configure the App (Optional - for server-side verification)

If you need server-side verification, you can add the Client ID to your app. However, for basic Google Sign-In, the package name and SHA-1 are usually sufficient.

## Step 4: Test

1. Run `flutter clean`
2. Run `flutter pub get`
3. Run `flutter run`
4. Try Google Sign-In again

## Troubleshooting

### If you still get error 10:
1. **Verify package name matches**: Check `android/app/build.gradle.kts` - `applicationId` must be `com.example.taskapp`
2. **Wait a few minutes**: Google Cloud Console changes can take 5-10 minutes to propagate
3. **Check SHA-1 is correct**: Run this command to verify:
   ```bash
   keytool -list -v -keystore %USERPROFILE%\.android\debug.keystore -alias androiddebugkey -storepass android -keypass android
   ```
4. **Clear app data**: Uninstall and reinstall the app on your device

### For Release Build:
You'll need to add your release keystore SHA-1 as well:
```bash
keytool -list -v -keystore your-release-keystore.jks -alias your-key-alias
```
