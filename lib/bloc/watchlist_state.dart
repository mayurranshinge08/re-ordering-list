import '../models/stock.dart';

class WatchlistState {
  final List<List<Stock>> watchlists;
  final int activeIndex;

  const WatchlistState({required this.watchlists, required this.activeIndex});

  List<Stock> get activeStocks => watchlists[activeIndex];

  WatchlistState copyWith({List<List<Stock>>? watchlists, int? activeIndex}) {
    return WatchlistState(
      watchlists: watchlists ?? this.watchlists,
      activeIndex: activeIndex ?? this.activeIndex,
    );
  }
}
