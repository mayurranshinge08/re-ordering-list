abstract class WatchlistEvent {}

class ReorderStock extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  ReorderStock({required this.oldIndex, required this.newIndex});
}

class SwitchWatchlist extends WatchlistEvent {
  final int watchlistIndex;

  SwitchWatchlist({required this.watchlistIndex});
}
