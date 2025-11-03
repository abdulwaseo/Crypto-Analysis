🪙 CoinRadar – Crypto Analysis Market App

CoinRadar is a powerful and intuitive Flutter application that allows users to explore and track real-time cryptocurrency data. The app fetches data from the CoinGecko API and provides insights on popular cryptocurrencies, complete with price analytics, sparkline charts, and personalized favorite lists.

📱 Features

🔍 Live Cryptocurrency Listings
View the latest market data for hundreds of coins, sorted by market cap.
💱 Currency Selector
Choose from multiple fiat currencies (USD, EUR, GBP, etc.) to view prices.
❤️ Favorites System
Save and track your favorite coins with persistent storage using SharedPreferences.
📊 7-Day Price Charts
Visualize price trends using dynamic sparkline charts powered by fl_chart.
🧠 Smart Search Filter
Instantly filter through coin names and symbols as you type.
🔁 Pull to Refresh
Always access the latest data with a simple swipe gesture.

🛠️ Tech Stack

Flutter – UI Framework
Provider – State Management
HTTP – API calls
SharedPreferences – Local persistence
FL Chart – Interactive charts
CoinGecko API – Real-time cryptocurrency data

lib/
├── main.dart                 # App entry point
├── models/
│   └── coin.dart             # Coin data model
├── providers/
│   ├── crypto_provider.dart  # Handles coins, search, and currency
│   └── favorites_provider.dart # Manages favorite coins
├── screens/
│   ├── home_screen.dart      # Main screen with tabs and search
│   └── coin_detail_screen.dart # Detail view with chart and stats
├── services/
│   └── api_service.dart      # Handles API requests to CoinGecko
└── widgets/
    ├── coin_list_item.dart   # Coin list UI widget
    ├── currency_selector.dart # Currency switcher popup
    └── price_chart.dart      # Line chart for 7-day trend

🚀 Getting Started

Prerequisites:
Flutter installed on your system — Install Flutter
A code editor like VS Code or Android Studio

Installation:
Clone the repository and install dependencies:
git clone https://github.com/your-username/coinradar.git
cd coinradar
flutter pub get

Run the App:
flutter run

🔗 API Reference

This app uses the free and public CoinGecko API to fetch up-to-date market data, including:
Market cap
Daily and weekly price changes
7-day sparkline data

🧑‍💻 Author

Abdul Waseo 22sw047
Mehtab Ali Malik 22sw011

📝 License
This project is open source and available under the MIT License.