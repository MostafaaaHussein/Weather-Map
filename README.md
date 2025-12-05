# ☀️ Flutter Multi-Page Weather Application

A comprehensive mobile application developed using Flutter and Dart. The goal of this project was to practice **REST API integration**, **Provider State Management**, and **clean code architecture**.

The application retrieves and displays real-time current weather, manages favorite locations, and allows for unit customization.

## ✨ Features and Compliance

The app meets the following functional requirements:

* **Four Screens:** Includes `Home/Search`, `Weather Details`, `Favorites`, and `Settings`.
* **Real-time Data:** Fetches current temperature, "feels like," humidity, wind speed, and weather description.
* **Astronomy Data:** Displays accurate **Sunrise** and **Sunset** times.
* **Favorites Persistence:** Users can add/remove cities to a list saved locally using `shared_preferences`.
* **Unit Toggle:** Allows switching between **Celsius (°C)** and **Fahrenheit (°F)** from the `SettingsPage`.
* **Dynamic UI:** The background and text colors on the `DetailsPage` adjust to match **Day** or **Night** based on the fetched sunrise/sunset times.
* **Error Handling:** Implements loading indicators and displays Snackbars for invalid city names or API errors.

---

## 🛠️ Technical Breakdown

### 1. API Integration (WeatherAPI.com)

| Component | Detail | Code Reference |
| :--- | :--- | :--- |
| **Service Class** | `WeatherService` handles all raw HTTP requests. | `weather_service.dart` |
| **API Used** | **WeatherAPI.com** | The application code uses `https://api.weatherapi.com/v1`. |
| **Dual API Calls** | The `getWeather` method sends **two** separate `GET` requests (`/current.json` and `/astronomy.json`) to collect all required data. | `weather_service.dart` |
| **Data Modeling** | The `Weather.fromJson` factory constructor merges the data from the two API responses into a single `Weather` object. | `weather_model.dart` |

### 2. State Management (Provider)

* The **`WeatherProvider`** is the central hub, managing data fetching, favorites, and unit settings.
* All UI screens use `context.watch<WeatherProvider>()` to listen to changes, ensuring the UI rebuilds instantly when data or settings are updated.

### 3. Favorites and Local Storage

* The `_favorites` list is persisted locally using `shared_preferences`.
* The `loadFavorites()` method ensures the saved list is available immediately upon app launch.

---

## 🔑 API Key Configuration (Crucial)

**The API Key is required for the application to function.**

1.  **Obtain Key:** Get a free API Key from **WeatherAPI.com**.
2.  **Key Found in Code:** The key currently hardcoded in your uploaded file is:
    ```
    f61fec8df611443e8ba185147250412
    ```
3.  **Location:** This key is stored in `lib/services/weather_service.dart`.

> ⚠️ **SECURITY WARNING:** Although the key is currently hardcoded in your files, best practice dictates that keys should be placed in a local file or environment variable **ignored by Git**.

---

## 🚀 Getting Started

Follow these steps to run the project locally.

### 1. Clone the Repository
```bash
git clone [Your Repository URL Here]
cd flutter-weather-app
````

### 2\. Install Dependencies

```bash
flutter pub get
```

### 3\. Run the App

Connect a device or start an emulator and run:

```bash
flutter run
```

## 📂 Project Structure

```text
lib/
├── models/
│   └── weather_model.dart    # Data model and JSON merging logic.
├── pages/
│   ├── home_page.dart        # Search UI, navigation.
│   ├── details_page.dart     # Detailed display, Day/Night logic.
│   ├── favorites_page.dart   # List of saved cities.
│   └── settings_page.dart    # Unit toggle switch.
├── providers/
│   └── weather_provider.dart # State management, favorites persistence.
├── services/
│   └── weather_service.dart  # API calls and HTTP handling.
└── main.dart                 # App entry point, Provider setup, and Routing.
```
