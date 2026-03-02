# Flutter Starter Template

A production-ready Flutter starter template with clean architecture, dependency injection, routing, state management, and comprehensive testing setup.

## 🏗️ Architecture

This template follows **Clean Architecture** principles with a **Feature-First** folder structure:

```
lib/
├── app/
│   ├── bootstrap.dart          # App initialization
│   ├── app.dart                # Root widget
│   ├── config/                 # Environment configuration
│   ├── di/                     # Dependency injection
│   ├── router/                 # Navigation setup
│   ├── theme/                  # Design system
│   ├── localization/           # i18n setup
│   └── core/                   # Shared utilities
│       ├── constants/          # App-wide constants
│       ├── utils/              # Utilities (Result, extensions, validators)
│       ├── errors/             # Error handling (Failure, Exception, ErrorMapper)
│       ├── network/            # HTTP client & interceptors
│       ├── storage/            # Secure & shared preferences
│       └── widgets/            # Reusable UI components
├── features/
│   └── sample/                 # Example feature
│       ├── data/               # Data layer (DTOs, DataSources, RepositoryImpl)
│       ├── domain/             # Domain layer (Entities, Repositories, UseCases)
│       └── presentation/       # Presentation layer (Cubit, Screens, Widgets)
├── main.dart                   # Default entry (dev)
├── main_dev.dart               # Development entry
├── main_staging.dart           # Staging entry
└── main_prod.dart              # Production entry
```

## 🎯 Key Features

### Core Architecture
- ✅ **Clean Architecture** with clear separation of concerns
- ✅ **Feature-First** organization for scalability
- ✅ **Result Type** for explicit error handling (no exceptions in business logic)
- ✅ **Dependency Injection** using GetIt
- ✅ **State Management** with flutter_bloc (Cubit)

### Networking & Data
- ✅ **HTTP Client** with Dio
- ✅ **Interceptors** for authentication and logging
- ✅ **Error Mapping** from exceptions to failures
- ✅ **DTO Pattern** to prevent data models from leaking into UI
- ✅ **Secure Storage** for sensitive data
- ✅ **Shared Preferences** for app settings

### UI & Navigation
- ✅ **Routing** with go_router
- ✅ **Theme System** with light/dark mode support
- ✅ **Design System** (colors, typography, spacing)
- ✅ **Reusable Widgets** (buttons, text fields, loaders, snackbars)
- ✅ **Localization** with easy_localization

### Environment Management
- ✅ **Multiple Flavors** (dev, staging, prod)
- ✅ **Environment Configuration** (baseUrl, enableLogs, flavorName)
- ✅ **Separate Entry Points** for each environment

### Code Quality
- ✅ **Strict Linting** with comprehensive analysis_options.yaml
- ✅ **Unit Tests** for use cases, repositories, and cubits
- ✅ **Mocking** with mocktail
- ✅ **Bloc Testing** with bloc_test

## 📦 Dependencies

### Production
- **dio** - HTTP client
- **go_router** - Declarative routing
- **get_it** - Dependency injection
- **easy_localization** - Internationalization
- **flutter_secure_storage** - Secure data storage
- **shared_preferences** - Simple key-value storage
- **logger** - Logging utility
- **flutter_bloc** - State management
- **equatable** - Value equality

### Development
- **flutter_lints** - Linting rules
- **mocktail** - Mocking for tests
- **bloc_test** - Testing utilities for Bloc

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.4 or higher)
- Dart SDK (included with Flutter)

### Installation

1. Clone this repository
2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:

**Development:**
```bash
flutter run -t lib/main_dev.dart
```

**Staging:**
```bash
flutter run -t lib/main_staging.dart
```

**Production:**
```bash
flutter run -t lib/main_prod.dart
```

**Default (uses dev):**
```bash
flutter run
```

### Running Tests

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/features/sample/domain/usecases/get_sample_usecase_test.dart
```

### Code Analysis

```bash
# Run static analysis
flutter analyze

# Fix auto-fixable issues
dart fix --apply
```

## 🏛️ Architecture Decisions

### Why Clean Architecture?
- **Separation of Concerns**: Each layer has a single responsibility
- **Testability**: Business logic is independent of frameworks
- **Maintainability**: Changes in one layer don't affect others
- **Scalability**: Easy to add new features without breaking existing code

### Why Feature-First?
- **Modularity**: Features are self-contained
- **Team Collaboration**: Multiple developers can work on different features
- **Code Discovery**: Easy to find feature-related code
- **Reusability**: Core utilities are shared across features

### Why Result Type?
- **Explicit Error Handling**: Forces handling of success and failure cases
- **No Silent Failures**: Errors are always visible in the type system
- **Better DX**: IDE autocomplete shows all possible outcomes
- **Type Safety**: Compile-time guarantees about error handling

### Why DTOs?
- **Data Isolation**: API changes don't break the UI
- **Validation**: Transform and validate data at the boundary
- **Flexibility**: Different representations for different layers
- **Testing**: Easy to mock data sources

### Why Cubit over Bloc?
- **Simplicity**: Cubits are simpler for most use cases
- **Less Boilerplate**: No need to define events
- **Easier Testing**: Direct method calls instead of event dispatching
- **Sufficient**: Most features don't need the complexity of full Bloc

## 📝 Adding a New Feature

Follow these steps to add a new feature (e.g., "auth"):

### 1. Create Feature Structure
```
lib/features/auth/
├── data/
│   ├── datasources/
│   │   └── auth_remote_ds.dart
│   ├── models/
│   │   └── user_dto.dart
│   └── repositories/
│       └── auth_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── user_entity.dart
│   ├── repositories/
│   │   └── auth_repository.dart
│   └── usecases/
│       ├── login_usecase.dart
│       └── logout_usecase.dart
└── presentation/
    ├── cubit/
    │   ├── auth_cubit.dart
    │   └── auth_state.dart
    └── screens/
        └── login_screen.dart
```

### 2. Register Dependencies
In `lib/app/di/injection.dart`:
```dart
void _registerAuthFeature() {
  // Data sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt()),
  );

  // Use cases
  getIt.registerLazySingleton(() => LoginUseCase(getIt()));
  getIt.registerLazySingleton(() => LogoutUseCase(getIt()));

  // Cubits
  getIt.registerFactory(() => AuthCubit(getIt(), getIt()));
}
```

### 3. Add Routes
In `lib/app/router/routes.dart`:
```dart
static const String login = '/login';
```

In `lib/app/router/app_router.dart`:
```dart
GoRoute(
  path: Routes.login,
  name: 'login',
  pageBuilder: (context, state) => MaterialPage(
    key: state.pageKey,
    child: const LoginScreen(),
  ),
),
```

### 4. Write Tests
Create corresponding test files in `test/features/auth/`

## 🎨 Design System

### Colors
Defined in `lib/app/theme/colors.dart`:
- Primary, Secondary colors
- Semantic colors (success, error, warning, info)
- Light/Dark theme variants

### Typography
Defined in `lib/app/theme/typography.dart`:
- Display, Headline, Title, Body, Label styles
- Consistent font family and sizing

### Spacing
Defined in `lib/app/theme/spacing.dart`:
- Base unit: 4px
- Predefined values: xs, sm, md, lg, xl, xxl, xxxl

### Widgets
Reusable components in `lib/app/core/widgets/`:
- **AppButton**: Primary and outlined buttons with loading states
- **AppTextField**: Styled text input with validation
- **AppLoader**: Loading indicators (small, medium, large)
- **AppSnackBar**: Success, error, info, warning notifications

## 🔐 Environment Configuration

Environments are configured in `lib/app/config/flavors.dart`:

```dart
static const Env dev = Env(
  baseUrl: 'https://api-dev.example.com',
  enableLogs: true,
  flavorName: 'Development',
);
```

Access environment values:
```dart
final baseUrl = Env.instance.baseUrl;
final shouldLog = Env.instance.enableLogs;
```

## 🧪 Testing Strategy

### Unit Tests
- **Use Cases**: Test business logic in isolation
- **Repositories**: Test data transformation and error mapping
- **Cubits**: Test state transitions

### Test Structure
```dart
// Arrange
when(() => mockRepository.getData())
    .thenAnswer((_) async => Success(data));

// Act
final result = await useCase();

// Assert
expect(result, isA<Success>());
verify(() => mockRepository.getData()).called(1);
```

## 📚 Conventions

### Naming
- **Files**: snake_case (e.g., `sample_repository.dart`)
- **Classes**: PascalCase (e.g., `SampleRepository`)
- **Variables**: camelCase (e.g., `sampleData`)
- **Constants**: camelCase with const (e.g., `const maxRetries = 3`)

### Code Organization
- **Imports**: Dart SDK → Flutter → Third-party → Local
- **Class Members**: Static → Instance → Constructor → Methods
- **Methods**: Public → Private

### Error Handling
- Use `Result<T>` for operations that can fail
- Map exceptions to `Failure` at repository layer
- Never let DTOs leak into presentation layer
- Always handle both success and failure cases

### State Management
- One Cubit per screen/feature
- Emit immutable states
- Use sealed classes for state variants
- Keep business logic in use cases, not cubits

## 🔧 Customization

### Change App Name
Update in:
- `pubspec.yaml` (name field)
- `android/app/src/main/AndroidManifest.xml`
- `ios/Runner/Info.plist`

### Change Package Name
Use `flutter pub run change_app_package_name:main com.your.package`

### Add New Dependencies
1. Add to `pubspec.yaml`
2. Run `flutter pub get`
3. Import in your files

### Modify Theme
Edit files in `lib/app/theme/`:
- `colors.dart` - Color palette
- `typography.dart` - Text styles
- `app_theme.dart` - Theme configuration

## 📖 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Bloc Library](https://bloclibrary.dev/)
- [Go Router](https://pub.dev/packages/go_router)
- [GetIt](https://pub.dev/packages/get_it)

## 🤝 Contributing

This is a starter template. Fork it, customize it, and make it your own!

## 📄 License

This template is provided as-is for use in your projects.

---

**Happy Coding! 🚀**
