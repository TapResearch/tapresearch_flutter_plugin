## 3.7.4

* Added iOS Swift Package Manager support with TapResearch iOS SDK 3.7.7--xc26.
  - Migrated the iOS example to Swift Package Manager.
  - CocoaPods builds use TapResearch iOS SDK 3.7.4.

* Android SDK updated to 3.7.6
  - Exposed 2 new fields for TRSurvey object: epc and conversionRate
  - Fixed edge-to-edge wall navigation buttons cut-off issue with certain Samsung devices (S24+)
  - Updated navigation bar logic
  - Optimized proguard and consumer rules
  - Fixed internal bug where lifecycle process observer was not registering properly


## 3.7.3

* iOS SDK updated to 3.7.4
  - Internal bug fixes and performance improvements
  
* Android SDK updated to 3.7.3
  - Internal bug fixes and performance improvements

## 3.8.0--rc1

* iOS SDK updated to 3.8.0--rc1


## 3.8.0--rc0

* Android SDK updated to 3.8.0--rc1 (rc0 intentionally skipped)
  - Edge-to-edge wall
  - Performance improvements
  
* iOS SDK updated to 3.8.0--rc0


## 3.7.0--rc1

* Plugin to send basic reporting attributes (dev_platform, dev_version, dev_engine_version) in order to provide better support.
* Fixed Android issue where survey wall activity starts as a separate process.
* Updated native Android SDK to 3.7.3--rc3


## 3.7.0--rc0

* Initial release.  
* Uses native iOS SDK 3.7.4--rc0
* Uses native Android SDK 3.7.3--rc0
