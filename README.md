# News Viewer

A Flutter mobile application that fetches and displays news articles from [NewsAPI](https://newsapi.org).

## Features

- **External API Integration**: Fetches top headlines from NewsAPI.
- **Clean Architecture**: Organized into Data, Domain, and Presentation layers for better separation of concerns and maintainability.
- **State Management**: Uses **Provider** for efficient state management.
- **Navigation**: Uses **GoRouter** for declarative routing.
- **Testing**: Includes both **Unit** and **Widget** tests to ensure code quality and reliability.

## Getting Started

1.  **Clone the repository**.
2.  **Get an API Key**: Sign up at [NewsAPI](https://newsapi.org) to get your API key.
3.  **Configure Environment**: Add your API key to the `.env` file (see `.env.example`).
4.  **Run the App**:
    ```bash
    flutter pub get
    flutter run
    ```

## Architecture

This project follows the principles of Clean Architecture:

-   **Domain Layer**: Entities and Repository Interfaces.
-   **Data Layer**: Data Sources (API calls), Models, and Repository Implementations.
-   **Presentation Layer**: Screens, Widgets, and Providers.

## Testing

Run the tests using the following command:

```bash
flutter test
```
