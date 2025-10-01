# 📱 Flutter Learning Roadmap – 30 Days

This repository is my **1-month journey to learn Flutter from beginner to advanced**, including **Clean Architecture** for scalable apps.  
The goal is to go from **zero to building & deploying real-world apps** in just 30 days.

---

## 📅 Detailed Learning Plan

### Week 1 – Fundamentals (Days 1–7)

#### **Day 1: Environment Setup & Dart Basics**
**🎯 Goal**: Set up development environment and learn Dart fundamentals

**📋 Tasks**:
- [x] Install Flutter SDK and Dart
- [x] Set up VS Code/Android Studio with Flutter extensions
- [x] Create first Flutter project: `flutter create my_first_app`
- [ ] Learn Dart basics:
  - [ ] Variables (`var`, `final`, `const`)
  - [ ] Data types (`int`, `double`, `String`, `bool`, `List`, `Map`)
  - [ ] Functions and parameters
  - [ ] Null safety concepts
- [ ] Run the default app and understand the structure
- [ ] **Practice**: Create a simple Dart console app with variables and functions

**📚 Resources**: [Dart Language Tour](https://dart.dev/guides/language/language-tour)

---

#### **Day 2: Dart OOP & Flutter Project Structure**
**🎯 Goal**: Master Dart OOP concepts and understand Flutter project structure

**📋 Tasks**:
- [ ] Learn Dart OOP:
  - [ ] Classes and objects
  - [ ] Constructors (named, factory)
  - [ ] Inheritance and mixins
  - [ ] Abstract classes and interfaces
- [ ] Explore Flutter project structure:
  - [ ] `lib/` folder organization
  - [ ] `pubspec.yaml` dependencies
  - [ ] `main.dart` entry point
- [ ] **Practice**: Create a `Person` class with properties and methods

**📚 Resources**: [Dart Classes](https://dart.dev/guides/language/language-tour#classes)

---

#### **Day 3: Widgets Basics - Stateless vs Stateful**
**🎯 Goal**: Understand the foundation of Flutter UI - Widgets

**📋 Tasks**:
- [ ] Learn widget concept and widget tree
- [ ] Understand StatelessWidget:
  - [ ] When to use
  - [ ] How to create custom stateless widgets
- [ ] Understand StatefulWidget:
  - [ ] When to use
  - [ ] `setState()` method
  - [ ] Widget lifecycle methods
- [ ] **Practice**: Create a simple counter app with StatefulWidget

**📚 Resources**: [Flutter Widgets](https://docs.flutter.dev/development/ui/widgets-intro)

---

#### **Day 4: Basic Layout Widgets**
**🎯 Goal**: Master fundamental layout widgets

**📋 Tasks**:
- [ ] Learn Container and its properties
- [ ] Master Row and Column:
  - [ ] `mainAxisAlignment` and `crossAxisAlignment`
  - [ ] `Expanded` and `Flexible` widgets
- [ ] Understand Stack and Positioned
- [ ] Learn Padding, Margin, and SizedBox
- [ ] **Practice**: Create a profile card layout using Row, Column, and Container

**📚 Resources**: [Flutter Layouts](https://docs.flutter.dev/development/ui/widgets/layout)

---

#### **Day 5: List and Grid Widgets**
**🎯 Goal**: Learn to display collections of data

**📋 Tasks**:
- [ ] Master ListView:
  - [ ] ListView.builder for dynamic lists
  - [ ] ListView.separated for custom separators
  - [ ] ListTile widget
- [ ] Learn GridView:
  - [ ] GridView.builder
  - [ ] Custom grid layouts
- [ ] **Practice**: Create a photo gallery app with GridView

**📚 Resources**: [Flutter Lists](https://docs.flutter.dev/cookbook/lists)

---

#### **Day 6: Input Widgets & User Interaction**
**🎯 Goal**: Learn to handle user input and interactions

**📋 Tasks**:
- [ ] Master TextField:
  - [ ] TextEditingController
  - [ ] Input decoration and validation
  - [ ] Different keyboard types
- [ ] Learn Button widgets:
  - [ ] ElevatedButton, TextButton, OutlinedButton
  - [ ] IconButton, FloatingActionButton
- [ ] Other input widgets:
  - [ ] Checkbox, Radio, Switch
  - [ ] Slider, DatePicker
- [ ] **Practice**: Create a simple form with validation

**📚 Resources**: [Flutter Input Widgets](https://docs.flutter.dev/cookbook/forms)

---

#### **Day 7: Mini Project - Simple To-Do App**
**🎯 Goal**: Apply all learned concepts in a complete app

**📋 Tasks**:
- [ ] Plan the app structure
- [ ] Create the main UI with:
  - [ ] TextField for adding todos
  - [ ] ListView for displaying todos
  - [ ] Checkbox for marking complete
  - [ ] Delete functionality
- [ ] Implement state management with setState
- [ ] Add basic styling and theming
- [ ] Test the app thoroughly

**🎯 Deliverable**: Working To-Do app with add, complete, and delete functionality

---

### Week 2 – Intermediate Concepts (Days 8–14)

#### **Day 8: Navigation & Routing**
**🎯 Goal**: Master app navigation and routing

**📋 Tasks**:
- [ ] Learn Navigator basics:
  - [ ] `Navigator.push()` and `Navigator.pop()`
  - [ ] Passing data between screens
- [ ] Implement named routes:
  - [ ] Define routes in MaterialApp
  - [ ] Use `Navigator.pushNamed()`
- [ ] Learn route arguments and return values
- [ ] **Practice**: Add navigation to the To-Do app (settings screen, todo details)

**📚 Resources**: [Flutter Navigation](https://docs.flutter.dev/cookbook/navigation)

---

#### **Day 9: Theming & Material Design 3**
**🎯 Goal**: Create beautiful, consistent UI with theming

**📋 Tasks**:
- [ ] Learn ThemeData and ColorScheme
- [ ] Understand Material 3 design principles
- [ ] Create custom themes:
  - [ ] Light and dark themes
  - [ ] Custom colors and typography
- [ ] Learn about Theme.of(context)
- [ ] **Practice**: Apply custom theming to the To-Do app

**📚 Resources**: [Flutter Theming](https://docs.flutter.dev/cookbook/design/themes)

---

#### **Day 10: Forms & Validation**
**🎯 Goal**: Create robust forms with proper validation

**📋 Tasks**:
- [ ] Learn Form widget and FormState
- [ ] Implement form validation:
  - [ ] Built-in validators
  - [ ] Custom validation functions
- [ ] Learn GlobalKey for form control
- [ ] Handle form submission and error display
- [ ] **Practice**: Create a user registration form with validation

**📚 Resources**: [Flutter Forms](https://docs.flutter.dev/cookbook/forms/validation)

---

#### **Day 11: State Management - setState & InheritedWidget**
**🎯 Goal**: Understand Flutter's built-in state management

**📋 Tasks**:
- [ ] Deep dive into setState:
  - [ ] When and how to use
  - [ ] Performance considerations
- [ ] Learn InheritedWidget:
  - [ ] Creating custom InheritedWidget
  - [ ] Using InheritedWidget for data sharing
- [ ] Understand widget rebuild optimization
- [ ] **Practice**: Refactor To-Do app to use InheritedWidget for state sharing

**📚 Resources**: [Flutter State Management](https://docs.flutter.dev/development/data-and-backend/state-mgmt)

---

#### **Day 12: Local Storage with SharedPreferences**
**🎯 Goal**: Persist data locally on device

**📋 Tasks**:
- [ ] Add shared_preferences package
- [ ] Learn SharedPreferences API:
  - [ ] Saving and retrieving data
  - [ ] Different data types support
- [ ] Implement data persistence patterns
- [ ] Handle async operations properly
- [ ] **Practice**: Add data persistence to the To-Do app

**📚 Resources**: [SharedPreferences Package](https://pub.dev/packages/shared_preferences)

---

#### **Day 13: Networking with HTTP**
**🎯 Goal**: Connect to REST APIs and handle network data

**📋 Tasks**:
- [ ] Add http package
- [ ] Learn HTTP methods (GET, POST, PUT, DELETE)
- [ ] Handle JSON serialization/deserialization
- [ ] Implement error handling for network requests
- [ ] Learn about loading states and error states
- [ ] **Practice**: Create a simple API client for a public API

**📚 Resources**: [Flutter HTTP](https://docs.flutter.dev/cookbook/networking/fetch-data)

---

#### **Day 14: Mini Project - Weather App**
**🎯 Goal**: Build a complete app with API integration

**📋 Tasks**:
- [ ] Choose a weather API (OpenWeatherMap)
- [ ] Design the app UI:
  - [ ] Current weather display
  - [ ] Weather forecast list
  - [ ] Search functionality
- [ ] Implement API integration:
  - [ ] HTTP requests
  - [ ] JSON parsing
  - [ ] Error handling
- [ ] Add location services
- [ ] Implement data caching with SharedPreferences

**🎯 Deliverable**: Weather app with current weather and forecast

---

### Week 3 – State Management & Advanced Widgets (Days 15–21)

#### **Day 15: Provider State Management**
**🎯 Goal**: Learn Provider package for state management

**📋 Tasks**:
- [ ] Add provider package
- [ ] Learn Provider concepts:
  - [ ] ChangeNotifier
  - [ ] Provider widget
  - [ ] Consumer and Selector
- [ ] Implement basic Provider pattern
- [ ] **Practice**: Refactor Weather app to use Provider

**📚 Resources**: [Provider Package](https://pub.dev/packages/provider)

---

#### **Day 16: Riverpod - Modern State Management**
**🎯 Goal**: Master Riverpod for advanced state management

**📋 Tasks**:
- [ ] Add flutter_riverpod package
- [ ] Learn Riverpod concepts:
  - [ ] Provider types (Provider, StateProvider, StateNotifierProvider)
  - [ ] ConsumerWidget and Consumer
  - [ ] ProviderScope
- [ ] Implement Riverpod patterns
- [ ] **Practice**: Convert Provider app to Riverpod

**📚 Resources**: [Riverpod Documentation](https://riverpod.dev/)

---

#### **Day 17: FutureBuilder & StreamBuilder**
**🎯 Goal**: Handle asynchronous data in UI

**📋 Tasks**:
- [ ] Learn FutureBuilder:
  - [ ] Handling Future states
  - [ ] Loading, error, and success states
- [ ] Learn StreamBuilder:
  - [ ] Real-time data updates
  - [ ] Stream subscription management
- [ ] Combine with state management
- [ ] **Practice**: Add real-time features to Weather app

**📚 Resources**: [Flutter Async UI](https://docs.flutter.dev/cookbook/networking/fetch-data)

---

#### **Day 18: Advanced Dart Async Programming**
**🎯 Goal**: Master async programming in Dart

**📋 Tasks**:
- [ ] Deep dive into Future:
  - [ ] Future methods (then, catchError, whenComplete)
  - [ ] Future.wait and Future.any
- [ ] Learn Streams:
  - [ ] StreamController and StreamSubscription
  - [ ] Stream transformations
- [ ] Error handling in async code
- [ ] **Practice**: Create a chat-like app with Streams

**📚 Resources**: [Dart Async Programming](https://dart.dev/codelabs/async-await)

---

#### **Day 19: Animations in Flutter**
**🎯 Goal**: Add smooth animations to apps

**📋 Tasks**:
- [ ] Learn AnimatedContainer and AnimatedOpacity
- [ ] Master Hero animations for navigation
- [ ] Learn AnimationController and Tween
- [ ] Implement Lottie animations
- [ ] **Practice**: Add animations to the To-Do app

**📚 Resources**: [Flutter Animations](https://docs.flutter.dev/development/ui/animations)

---

#### **Day 20: Advanced UI Components**
**🎯 Goal**: Build complex UI layouts

**📋 Tasks**:
- [ ] Learn TabBar and TabBarView
- [ ] Implement BottomNavigationBar
- [ ] Create Drawer navigation
- [ ] Learn AppBar customization
- [ ] **Practice**: Create a multi-tab app with navigation

**📚 Resources**: [Flutter Navigation Components](https://docs.flutter.dev/cookbook/design/navigation)

---

#### **Day 21: Mini Project - Notes App with Riverpod**
**🎯 Goal**: Build a feature-rich notes app

**📋 Tasks**:
- [ ] Design the app architecture with Riverpod
- [ ] Implement features:
  - [ ] Create, read, update, delete notes
  - [ ] Search functionality
  - [ ] Categories/tags
  - [ ] Rich text editing
- [ ] Add local storage with SQLite
- [ ] Implement smooth animations
- [ ] Add dark/light theme support

**🎯 Deliverable**: Full-featured Notes app with Riverpod state management

---

### Week 4 – Advanced Topics + Clean Architecture (Days 22–30)

#### **Day 22: Introduction to Clean Architecture**
**🎯 Goal**: Understand Clean Architecture principles

**📋 Tasks**:
- [ ] Learn Clean Architecture concepts:
  - [ ] Domain Layer (Entities, Use Cases)
  - [ ] Data Layer (Repositories, Data Sources)
  - [ ] Presentation Layer (UI, State Management)
- [ ] Understand dependency inversion
- [ ] Plan folder structure for Clean Architecture
- [ ] **Practice**: Design architecture for Expense Tracker app

**📚 Resources**: [Clean Architecture by Robert Martin](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

---

#### **Day 23: Implement Domain Layer**
**🎯 Goal**: Create the business logic layer

**📋 Tasks**:
- [ ] Create entities (Expense, Category, User)
- [ ] Define use cases:
  - [ ] AddExpenseUseCase
  - [ ] GetExpensesUseCase
  - [ ] DeleteExpenseUseCase
- [ ] Create repository interfaces
- [ ] Implement dependency injection setup
- [ ] **Practice**: Implement domain layer for Expense Tracker

**📚 Resources**: [Flutter Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

---

#### **Day 24: Implement Data Layer**
**🎯 Goal**: Create data sources and repository implementations

**📋 Tasks**:
- [ ] Set up local database (SQLite)
- [ ] Create data models and mappers
- [ ] Implement local data sources
- [ ] Create API data sources
- [ ] Implement repository classes
- [ ] Add error handling and data validation
- [ ] **Practice**: Complete data layer for Expense Tracker

**📚 Resources**: [SQLite in Flutter](https://docs.flutter.dev/cookbook/persistence/sqlite)

---

#### **Day 25: Presentation Layer with Riverpod**
**🎯 Goal**: Connect UI with business logic using Riverpod

**📋 Tasks**:
- [ ] Create Riverpod providers for use cases
- [ ] Implement state management with StateNotifier
- [ ] Create UI screens and widgets
- [ ] Handle loading, error, and success states
- [ ] Implement form validation
- [ ] **Practice**: Build complete UI for Expense Tracker

**📚 Resources**: [Riverpod with Clean Architecture](https://riverpod.dev/)

---

#### **Day 26: Feature Implementation**
**🎯 Goal**: Implement complete features with Clean Architecture

**📋 Tasks**:
- [ ] Implement expense CRUD operations
- [ ] Add category management
- [ ] Implement search and filtering
- [ ] Add data visualization (charts)
- [ ] Implement user preferences
- [ ] **Practice**: Complete all features for Expense Tracker

---

#### **Day 27: Firebase/Supabase Integration**
**🎯 Goal**: Add cloud backend with Clean Architecture

**📋 Tasks**:
- [ ] Choose between Firebase or Supabase
- [ ] Set up authentication
- [ ] Implement cloud data synchronization
- [ ] Add offline support
- [ ] Implement user management
- [ ] **Practice**: Add cloud features to Expense Tracker

**📚 Resources**: [Firebase Flutter](https://firebase.flutter.dev/) | [Supabase Flutter](https://supabase.com/docs/guides/getting-started/flutter)

---

#### **Day 28: Responsive Design & Testing**
**🎯 Goal**: Make app responsive and add testing

**📋 Tasks**:
- [ ] Learn responsive design principles
- [ ] Implement responsive layouts
- [ ] Add unit tests for business logic
- [ ] Add widget tests for UI components
- [ ] Implement integration tests
- [ ] **Practice**: Make Expense Tracker responsive and add tests

**📚 Resources**: [Flutter Testing](https://docs.flutter.dev/testing)

---

#### **Day 29: Deployment Preparation**
**🎯 Goal**: Prepare app for deployment

**📋 Tasks**:
- [ ] Configure app icons and splash screens
- [ ] Set up app signing for Android
- [ ] Configure iOS app settings
- [ ] Optimize app performance
- [ ] Prepare for web deployment
- [ ] **Practice**: Prepare Expense Tracker for deployment

**📚 Resources**: [Flutter Deployment](https://docs.flutter.dev/deployment)

---

#### **Day 30: Final Project - Complete Expense Tracker**
**🎯 Goal**: Deploy a production-ready app

**📋 Tasks**:
- [ ] Final testing and bug fixes
- [ ] Deploy to Google Play Store
- [ ] Deploy to Apple App Store
- [ ] Deploy to web
- [ ] Create app documentation
- [ ] **Celebrate**: You've built and deployed a Flutter app!

**🎯 Deliverable**: Production-ready Expense Tracker app deployed to all platforms

---

## 📂 Folder Structure (Clean Architecture Example)

```
lib/
│
├── core/                  # Common utilities, errors, constants
│   ├── constants/
│   ├── errors/
│   ├── network/
│   └── utils/
├── features/
│   ├── expenses/
│   │   ├── data/          # Data sources & repository implementations
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/        # Entities & use cases
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/  # UI widgets & state management
│   │       ├── pages/
│   │       ├── widgets/
│   │       └── providers/
│   └── auth/              # Another feature (e.g., login)
│
└── main.dart              # App entry point
```

---

## 🛠 Tools & Packages

### Core Development
- [Flutter](https://flutter.dev) (latest stable)
- [Dart](https://dart.dev)
- [VS Code](https://code.visualstudio.com/) or [Android Studio](https://developer.android.com/studio)

### State Management
- [Riverpod](https://riverpod.dev) - Modern state management
- [Provider](https://pub.dev/packages/provider) - Simple state management
- [Bloc](https://bloclibrary.dev/) - Event-driven state management

### Data & Storage
- [http](https://pub.dev/packages/http) – API requests
- [shared_preferences](https://pub.dev/packages/shared_preferences) – local storage
- [sqflite](https://pub.dev/packages/sqflite) – SQLite database
- [hive](https://pub.dev/packages/hive) – NoSQL database

### Backend Services
- [firebase_core](https://pub.dev/packages/firebase_core) – Firebase integration
- [cloud_firestore](https://pub.dev/packages/cloud_firestore) – Firestore database
- [firebase_auth](https://pub.dev/packages/firebase_auth) – Authentication
- [supabase_flutter](https://pub.dev/packages/supabase_flutter) – Supabase integration

### UI & Animations
- [lottie](https://pub.dev/packages/lottie) – Lottie animations
- [flutter_animate](https://pub.dev/packages/flutter_animate) – Simple animations
- [google_fonts](https://pub.dev/packages/google_fonts) – Google Fonts

### Utilities
- [intl](https://pub.dev/packages/intl) – Internationalization
- [path_provider](https://pub.dev/packages/path_provider) – File system paths
- [image_picker](https://pub.dev/packages/image_picker) – Image selection
- [url_launcher](https://pub.dev/packages/url_launcher) – Launch URLs

---

## 🎯 Learning Objectives

By the end of this 30-day plan, you will be able to:

### Technical Skills
- [ ] Build and deploy Flutter apps to Android, iOS, and Web
- [ ] Work with REST APIs, Firebase, and Supabase
- [ ] Use modern state management (Riverpod/Bloc)
- [ ] Apply **Clean Architecture** for scalable apps
- [ ] Implement responsive design and animations
- [ ] Write unit, widget, and integration tests

### Project Portfolio
- [ ] **To-Do App** - Basic Flutter concepts
- [ ] **Weather App** - API integration and state management
- [ ] **Notes App** - Advanced state management and local storage
- [ ] **Expense Tracker** - Full-stack app with Clean Architecture

---

## 📊 Daily Progress Tracking

### Week 1 – Fundamentals (Days 1–7)
- [ ] **Day 1**: Environment Setup & Dart Basics
- [ ] **Day 2**: Dart OOP & Flutter Project Structure
- [ ] **Day 3**: Widgets Basics - Stateless vs Stateful
- [ ] **Day 4**: Basic Layout Widgets
- [ ] **Day 5**: List and Grid Widgets
- [ ] **Day 6**: Input Widgets & User Interaction
- [ ] **Day 7**: Mini Project - Simple To-Do App

### Week 2 – Intermediate Concepts (Days 8–14)
- [ ] **Day 8**: Navigation & Routing
- [ ] **Day 9**: Theming & Material Design 3
- [ ] **Day 10**: Forms & Validation
- [ ] **Day 11**: State Management - setState & InheritedWidget
- [ ] **Day 12**: Local Storage with SharedPreferences
- [ ] **Day 13**: Networking with HTTP
- [ ] **Day 14**: Mini Project - Weather App

### Week 3 – State Management & Advanced Widgets (Days 15–21)
- [ ] **Day 15**: Provider State Management
- [ ] **Day 16**: Riverpod - Modern State Management
- [ ] **Day 17**: FutureBuilder & StreamBuilder
- [ ] **Day 18**: Advanced Dart Async Programming
- [ ] **Day 19**: Animations in Flutter
- [ ] **Day 20**: Advanced UI Components
- [ ] **Day 21**: Mini Project - Notes App with Riverpod

### Week 4 – Advanced Topics + Clean Architecture (Days 22–30)
- [ ] **Day 22**: Introduction to Clean Architecture
- [ ] **Day 23**: Implement Domain Layer
- [ ] **Day 24**: Implement Data Layer
- [ ] **Day 25**: Presentation Layer with Riverpod
- [ ] **Day 26**: Feature Implementation
- [ ] **Day 27**: Firebase/Supabase Integration
- [ ] **Day 28**: Responsive Design & Testing
- [ ] **Day 29**: Deployment Preparation
- [ ] **Day 30**: Final Project - Complete Expense Tracker

---

## 🏆 Milestone Achievements

### Week 1 Milestone
- [ ] Complete first Flutter app (To-Do App)
- [ ] Understand basic Flutter concepts
- [ ] Master Dart fundamentals

### Week 2 Milestone
- [ ] Build app with API integration (Weather App)
- [ ] Implement proper state management
- [ ] Handle user input and validation

### Week 3 Milestone
- [ ] Master advanced state management (Riverpod)
- [ ] Build feature-rich app (Notes App)
- [ ] Implement animations and advanced UI

### Week 4 Milestone
- [ ] Apply Clean Architecture principles
- [ ] Deploy production-ready app
- [ ] Complete full-stack Flutter development

---

## 📚 Additional Resources

### Official Documentation
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

### Learning Platforms
- [Flutter Academy](https://flutter.academy/)
- [Flutter Mapp](https://fluttermapp.com/)
- [Reso Coder](https://resocoder.com/) - Clean Architecture tutorials

### Community
- [Flutter Community](https://flutter.dev/community)
- [r/FlutterDev](https://reddit.com/r/FlutterDev)
- [Flutter Discord](https://discord.gg/flutter)

---

## 💡 Tips for Success

1. **Consistency**: Spend 2-3 hours daily on learning and coding
2. **Practice**: Build the suggested projects, don't just read
3. **Documentation**: Always refer to official Flutter docs
4. **Community**: Join Flutter communities for help and inspiration
5. **Portfolio**: Keep your projects in a GitHub portfolio
6. **Testing**: Test your apps on different devices and screen sizes

---

## 🚀 Ready to Start?

1. ✅ Check off each task as you complete it
2. 📝 Take notes on important concepts
3. 🔄 Review previous days' concepts regularly
4. 🎯 Focus on understanding, not just completing tasks
5. 🎉 Celebrate your progress and achievements!

**Good luck on your Flutter journey! 🚀**
