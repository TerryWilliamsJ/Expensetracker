# Smart Expense Tracker

A comprehensive Flutter application for tracking personal expenses with intelligent insights, beautiful animations, and intuitive user interface.

## Features

### Core Functionality
- **Expense Tracking**: Add, edit, and delete expenses with categories
- **Category Management**: Predefined categories with icons and colors
- **Persistent Storage**: Local data storage using Hive database
- **Real-time Updates**: State management with Riverpod

### Analytics & Insights
- **Visual Charts**: Pie charts for category breakdown and line charts for spending trends
- **Smart Insights**: Weekly and monthly spending analysis with percentage changes
- **Trend Analysis**: Identify spending patterns and budget recommendations
- **Category-wise Insights**: Detailed breakdown for each expense category

### User Experience
- **Onboarding Animation**: Engaging Lottie animation for first-time users
- **Animated Dashboard**: Smooth animations for charts, cards, and transitions
- **Responsive Design**: Optimized for mobile devices
- **Material Design**: Modern UI following Material Design principles

## Screenshots

*(Add screenshots here when available)*

## Getting Started

### Prerequisites
- Flutter SDK (version 3.0.0 or higher)
- Dart SDK (version 2.19.0 or higher)
- Android Studio or VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd smart_expense_tracker
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   flutter pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

**Android APK**
```bash
flutter build apk --release
```

**Web**
```bash
flutter build web --release
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── expense.dart          # Expense data model
│   ├── category.dart         # Category enum and extensions
│   └── expense.g.dart        # Generated Hive adapter
├── providers/
│   └── expense_provider.dart # State management with Riverpod
├── services/
│   └── hive_service.dart     # Database operations
├── screens/
│   ├── home_screen.dart      # Main dashboard
│   ├── add_expense_screen.dart # Add/edit expenses
│   ├── insights_screen.dart  # Analytics and insights
│   └── onboarding_screen.dart # Welcome screen
└── widgets/
    ├── expense_card.dart     # Individual expense display
    ├── pie_chart_widget.dart # Category pie chart
    ├── line_chart_widget.dart # Spending trend chart
    └── insight_card.dart     # Insight information cards

assets/
└── animations/
    └── onboarding.json       # Lottie animation file
```

## Dependencies

### Core Dependencies
- **flutter_riverpod**: State management
- **hive & hive_flutter**: Local database
- **fl_chart**: Chart visualization
- **lottie**: Animation support
- **intl**: Date/time formatting
- **uuid**: Unique ID generation

### Development Dependencies
- **hive_generator**: Code generation for Hive adapters
- **build_runner**: Code generation tool

## Key Features Explained

### Smart Insights
The app provides intelligent insights into your spending patterns:
- **Weekly/Monthly Comparison**: Compare current period spending with previous periods
- **Percentage Changes**: Visual indicators for spending increases/decreases
- **Category Analysis**: Detailed breakdown of spending by category
- **Trend Prediction**: Basic trend analysis for future budgeting

### Animated UI
- **Onboarding**: Smooth Lottie animation for new users
- **Dashboard Animations**: Animated chart loading and card transitions
- **Interactive Elements**: Hover and tap animations for better UX

### Data Persistence
- **Hive Database**: Fast, lightweight NoSQL database
- **Type Adapters**: Custom adapters for complex data types
- **Migration Support**: Future-proof data structure

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Flutter team for the amazing framework
- Riverpod for state management
- Hive for database solution
- FL Chart for visualization
- Lottie for animations
