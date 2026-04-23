# list_reorder

Watchlist Reorder — Flutter BLoC Demo
A Flutter application demonstrating how to reorder stocks within a watchlist using the BLoC (Business Logic Component) architecture pattern. The app supports three independent watchlists, tab-based navigation, and drag-to-reorder with changes reflected automatically on the home screen.

Approach
The goal was to build a clean, scalable solution that separates concerns strictly:

UI never owns data. Screens only read from state and dispatch events — they contain zero business logic.
State is always immutable. Every change produces a new WatchlistState via copyWith. Nothing is mutated in place.
Single source of truth. One WatchlistBloc instance lives at the root and is shared across all screens via BlocProvider.value, so the home screen reflects reorder changes the moment they happen — no manual refresh, no setState, no passing data back through Navigator.pop.

The reorder logic handles Flutter's index offset behaviour: ReorderableListView fires newIndex relative to the list before the dragged item is removed. When moving an item downward (oldIndex < newIndex), the index must be decremented by 1 after removal to land at the correct position.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
