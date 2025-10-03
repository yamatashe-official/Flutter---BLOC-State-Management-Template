# BLoC State Management Template

This Flutter project serves as a template to demonstrate the use of the BLoC (Business Logic Component) pattern for state management. It includes examples of both **Cubit** and **Bloc** implementations to help developers understand and compare these approaches.

## Features

- **Cubit Example**: A simple counter app showcasing how to use Cubit for state management.
- **Bloc Example**: A similar counter app implemented using Bloc, with events and states separated for better scalability.
- Organized folder structure for better maintainability.
- Includes examples of incrementing a counter and toggling a boolean state.

## Folder Structure

```
lib/
├── bloc/
│   ├── bloc/            # Contains the Bloc logic
│   ├── events/          # Contains event definitions for Bloc
│   ├── states/          # Contains state definitions for Bloc
├── cubit/               # Contains the Cubit implementation
├── main.dart            # Entry point of the application
```

## Getting Started

1. **Clone the repository**:

   ```bash
   git clone https://github.com/yamatashe-official/Flutter---BLOC-State-Management-Template.git
   ```

2. **Navigate to the project directory**:

   ```bash
   cd bloc_state_management_template
   ```

3. **Install dependencies**:

   ```bash
   flutter pub get
   ```

4. **Run the app**:
   ```bash
   flutter run
   ```

## How It Works

### Cubit

The Cubit implementation is located in the `lib/cubit/` folder. It manages a simple state with:

- An integer counter.
- A boolean flag (`isActive`).

### Bloc

The Bloc implementation is located in the `lib/bloc/` folder. It separates the logic into:

- **Events**: Define user actions (e.g., `IncrementCounter`, `ToggleActive`).
- **States**: Define the app's state (e.g., `counter`, `isActive`).
- **Bloc**: Handles the mapping of events to state changes.

## Screenshots

| Cubit Example                           | Bloc Example                          |
| --------------------------------------- | ------------------------------------- |
| ![Cubit](bloc_state_management_template/screenshots/cubit_example.png) | ![Bloc](bloc_state_management_template/screenshots/bloc_example.png) |

## Contributing

Contributions are welcome! Feel free to open issues or submit pull requests to improve this template.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
