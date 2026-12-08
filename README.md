# VIPER Weather App

A weather UI for iOS that shows how to structure an app with VIPER. It runs on local sample data, so it needs no API key.

![Swift](https://img.shields.io/badge/Swift-5-F05138) ![iOS](https://img.shields.io/badge/iOS-13.2%2B-000000) ![Architecture](https://img.shields.io/badge/Architecture-VIPER-4285F4)

## Features

- Splash screen
- List of cities with temperature and conditions
- City details with temperature range and chance of rain

## Architecture

Each screen in `Modules/` (Splash, Main, City) has the same parts:

| Layer | Role |
| --- | --- |
| View | Shows data and forwards taps |
| Interactor | Gets data from the repository |
| Presenter | Decides what to show |
| Entity | Models such as `City` |
| Router | Builds the module and opens other screens |
| Contract | Protocols that connect the layers |

`CitiesRepository` reads `Resources/citiesData.json`. To use live data, change the repository and leave the screens as they are.

## Getting started

```bash
git clone https://github.com/m7amdelbana/ios-viper-weather-app.git
cd ios-viper-weather-app
open "WeatherApp.xcodeproj"
```

Pick a simulator and press **⌘R**. To run on a device, choose your own team under **Signing & Capabilities**.

## See also

[swift-open-weather](https://github.com/m7amdelbana/swift-open-weather) is a VIPER app that loads real forecasts.

> Written in 2020 as a learning sample. Some APIs and dependencies have newer versions today.

## Author

**Mohamed Elbana** · [GitHub](https://github.com/m7amdelbana) · [LinkedIn](https://www.linkedin.com/in/mohamed-elbana-a5a214ab)

Questions and suggestions are welcome: please open an issue.
