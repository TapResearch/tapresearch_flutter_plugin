# tapresearch_flutter_plugin

In-app Monetization SDK via Surveys by TapResearch

## What This Is

A Flutter plugin that wraps the native TapResearch SDK. 
The plugin uses Flutter's standard method channel pattern to bridge Dart code with 
native Swift (iOS) and Kotlin (Android) implementations.

## Supported Platforms
- iOS
- Android

## Getting Started

### iOS

With Swift Package Manager enabled, Flutter installs the iOS SDK through this
plugin. The package pins TapResearch iOS SDK `3.7.7--xc26` and requires iOS 15 or
later. Build with Xcode 26 or later. See the
[iOS dependency diagram](docs/ios-swift-package-dependencies.svg).

To run the iOS example, use Flutter 3.44 or later. The example was verified
with Flutter 3.50.3. Start an iOS simulator or connect a device, then run the
following commands.

```sh
cd example
flutter pub get
flutter run -d <device-id>
```

After the first Flutter build, you can open `example/ios/Runner.xcworkspace`
in Xcode. The example uses Swift Package Manager. Existing apps that build this
plugin with CocoaPods can still use the podspec, which pins TapResearch iOS
SDK 3.7.4.

### Android

Start an Android emulator or connect a device, then run `flutter run` from
`example`.

To change the demo API token or user identifier, edit `example/lib/main.dart`.
The demo uses different values on iOS and Android.

## Typical Usage

See example/lib/main.dart.  All the typical features are contained and implemented in main.dart.

### Initialization
- Plugin methods will only work after the SDK has been initialized and is ready.
- _plugin.initialize(..)

### Wait for onTapResearchSdkReady()
- implement TRSdkReadyCallback then add code to onTapResearchSdkReady()
- For example, at this point, you would want to display the screen, tiles or buttons that allow users to click and show surveys.

### Showing Surveys in Standard Wall
- _plugin.showContentForPlacement('YourPlacementTag')

### Getting Surveys for 'Survey Wall Preview' feature
- _plugin.getSurveysForPlacement('YourPlacementTag')

### Listening for new Surveys for 'Survey Wall Preview'
- _plugin.setSurveysRefreshedListener(..)
- implement TRSurveysRefreshedListener then add code to onSurveysRefreshedForPlacement()
- For example, at this point, if you are displaying a Survey Wall Preview screen, you would want to re-fetch and re-render the new survey tiles. 

### Collecting Rewards on Survey Completions
- implement TRRewardCallback then add code to onTapResearchDidReceiveRewards()

## Screenshots

![Home Screen](./screenshots/home_screen.png)
Demonstrates most commonly used features

![Survey Wall](./screenshots/survey_wall.png)
Standard Survey Wall provided by TapResearch SDK

![Survey Wall Preview](./screenshots/survey_wall_preview.png)
Survey Wall Preview.  Demonstrates you can further customize the look and feel.
