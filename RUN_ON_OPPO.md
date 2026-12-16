# Run Currency Converter on Oppo (Windows)

```powershell
cd C:\Downloaded\Digiskills\currency_converter

flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
flutter clean
flutter pub get

flutter build apk --debug
adb devices
adb -s CPH2625 install -r build\app\outputs\flutter-apk\app-debug.apk
adb -s CPH2625 shell monkey -p com.ranahassan.currency_converter -c android.intent.category.LAUNCHER 1
```
