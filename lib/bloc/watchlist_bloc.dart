import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/stock.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(_initialState()) {
    on<SwitchWatchlist>(_onSwitchWatchlist);
    on<ReorderStock>(_onReorderStock);
  }

  void _onSwitchWatchlist(SwitchWatchlist event, Emitter<WatchlistState> emit) {
    emit(state.copyWith(activeIndex: event.watchlistIndex));
  }

  void _onReorderStock(ReorderStock event, Emitter<WatchlistState> emit) {
    final stocks = List<Stock>.from(state.activeStocks);

    int newIndex = event.newIndex;
    if (event.oldIndex < newIndex) newIndex -= 1;

    final stock = stocks.removeAt(event.oldIndex);
    stocks.insert(newIndex, stock);

    final updatedWatchlists = List<List<Stock>>.from(state.watchlists);
    updatedWatchlists[state.activeIndex] = stocks;

    emit(state.copyWith(watchlists: updatedWatchlists));
  }

  static WatchlistState _initialState() {
    return WatchlistState(
      activeIndex: 0,
      watchlists: [
        [
          Stock(
            symbol: 'AAPL',
            name: 'Apple Inc.',
            price: 189.30,
            change: 1.24,
            changePercent: 0.66,
          ),
          Stock(
            symbol: 'TSLA',
            name: 'Tesla Inc.',
            price: 172.50,
            change: -3.10,
            changePercent: -1.77,
          ),
          Stock(
            symbol: 'MSFT',
            name: 'Microsoft Corp.',
            price: 415.80,
            change: 4.52,
            changePercent: 1.10,
          ),
          Stock(
            symbol: 'NVDA',
            name: 'Nvidia Corp.',
            price: 875.20,
            change: 12.30,
            changePercent: 1.43,
          ),
          Stock(
            symbol: 'AMZN',
            name: 'Amazon.com Inc.',
            price: 183.60,
            change: -1.80,
            changePercent: -0.97,
          ),
          Stock(
            symbol: 'GOOGL',
            name: 'Alphabet Inc.',
            price: 163.40,
            change: 2.10,
            changePercent: 1.30,
          ),
        ],

        [
          Stock(
            symbol: 'META',
            name: 'Meta Platforms',
            price: 486.20,
            change: 5.60,
            changePercent: 1.17,
          ),
          Stock(
            symbol: 'NFLX',
            name: 'Netflix Inc.',
            price: 612.30,
            change: -7.20,
            changePercent: -1.16,
          ),
          Stock(
            symbol: 'AMD',
            name: 'Advanced Micro',
            price: 168.40,
            change: 3.80,
            changePercent: 2.31,
          ),
          Stock(
            symbol: 'INTC',
            name: 'Intel Corp.',
            price: 43.20,
            change: -0.90,
            changePercent: -2.04,
          ),
        ],

        [
          Stock(
            symbol: 'TCS',
            name: 'Tata Consultancy',
            price: 3842.00,
            change: 45.00,
            changePercent: 1.18,
          ),
          Stock(
            symbol: 'INFY',
            name: 'Infosys Ltd.',
            price: 1562.00,
            change: -12.0,
            changePercent: -0.76,
          ),
          Stock(
            symbol: 'HDFC',
            name: 'HDFC Bank',
            price: 1673.00,
            change: 18.00,
            changePercent: 1.09,
          ),
          Stock(
            symbol: 'RELI',
            name: 'Reliance Ind.',
            price: 2945.00,
            change: 22.00,
            changePercent: 0.75,
          ),
        ],
      ],
    );
  }
}
