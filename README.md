# E-Mart Flutter E-Commerce App

A comprehensive Flutter-based E-Commerce Mini App built with clean architecture principles and modern state management.

## 🚀 Features

### ✅ Implemented Features

- **Clean Architecture**: Proper separation of concerns with `data`, `domain`, `presentation`, and `core` layers
- **State Management**: BLoC pattern implementation for all major features
- **Authentication**: Login and Register screens with form validation
- **Product Catalog**: 
  - Product listing with pagination
  - Product search functionality
  - Product detail view
  - Grid and List view modes
- **Shopping Cart**: 
  - Add/remove products
  - Update quantities
  - Persistent local storage
- **Wishlist**: 
  - Add/remove products to wishlist
  - Persistent local storage
- **Offline Support**: Cached products and local data persistence
- **Modern UI**: Material Design 3 with custom widgets
- **Error Handling**: Comprehensive error states and user feedback
- **Loading States**: Shimmer effects and loading indicators

### 🏗️ Architecture

```
lib/
├── core/                    # Core utilities and configurations
│   ├── constants/          # App constants
│   ├── errors/             # Error handling
│   ├── network/            # API client
│   ├── utils/              # Utility functions
│   └── di/                 # Dependency injection
├── data/                   # Data layer
│   ├── datasources/        # Local and remote data sources
│   ├── models/             # Data models
│   └── repositories/       # Repository implementations
├── domain/                 # Domain layer
│   ├── entities/           # Business entities
│   ├── repositories/       # Repository interfaces
│   └── usecases/           # Business logic use cases
└── presentation/           # Presentation layer
    ├── bloc/               # BLoC state management
    ├── pages/              # UI screens
    └── widgets/            # Reusable UI components
```

## 🛠️ Tech Stack

- **Flutter**: ^3.7.2
- **State Management**: flutter_bloc ^8.1.6
- **Dependency Injection**: get_it ^8.0.0
- **HTTP Client**: dio ^5.7.0
- **Local Storage**: hive ^2.2.3, shared_preferences ^2.3.2
- **JSON Serialization**: json_annotation ^4.9.0
- **UI Components**: cached_network_image ^3.4.1, shimmer ^3.0.0
- **Utilities**: equatable ^2.0.5, dartz ^0.10.1

## 📱 Screens

1. **Splash Screen**: App initialization and auth check
2. **Login Screen**: User authentication with demo credentials
3. **Register Screen**: New user registration
4. **Home Screen**: Product catalog with search and filters
5. **Product Detail Screen**: Detailed product view with add to cart/wishlist
6. **Cart Screen**: Shopping cart management
7. **Wishlist Screen**: Wishlist management

## 🔧 Setup Instructions

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd assign_emart
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (if needed)**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🎯 Demo Credentials

For testing the authentication:
- **Username**: demo_user
- **Password**: demo123

## 📋 API Integration

The app integrates with DummyJSON API:
- **Base URL**: https://dummyjson.com
- **Products**: `/products`
- **Authentication**: `/auth/login`
- **Search**: `/products/search`

## 🏛️ Clean Architecture Benefits

- **Testability**: Each layer can be tested independently
- **Maintainability**: Clear separation of concerns
- **Scalability**: Easy to add new features
- **Flexibility**: Easy to swap implementations
- **SOLID Principles**: Follows SOLID design principles

## 🔄 State Management Flow

1. **UI** triggers **Events**
2. **BLoC** processes events and calls **Use Cases**
3. **Use Cases** interact with **Repositories**
4. **Repositories** coordinate **Data Sources**
5. **States** are emitted back to **UI**

## 💾 Data Persistence

- **Hive**: For complex objects (cart, wishlist)
- **SharedPreferences**: For simple key-value storage (user data, settings)
- **Offline Support**: Cached products available without internet

## 🎨 UI/UX Features

- **Material Design 3**: Modern design system
- **Responsive Layout**: Adapts to different screen sizes
- **Loading States**: Shimmer effects for better UX
- **Error Handling**: User-friendly error messages
- **Empty States**: Informative empty state screens
- **Pull-to-Refresh**: Refresh product data
- **Search**: Real-time product search

## 🚧 Future Enhancements

- [ ] User profile management
- [ ] Order history
- [ ] Payment integration
- [ ] Push notifications
- [ ] Dark/Light theme toggle
- [ ] Product categories filter
- [ ] Product reviews and ratings
- [ ] Social login integration
- [ ] Multi-language support

## 📝 Code Quality

- **Null Safety**: Full null safety implementation
- **Error Handling**: Comprehensive error handling
- **Code Comments**: Well-documented code
- **Clean Code**: Follows Flutter best practices
- **Type Safety**: Strong typing throughout

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

---

**Built with ❤️ using Flutter**