import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';
import '../models/stock.dart';
import 'reorder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Watchlists'),
            actions: [
              TextButton.icon(
                icon: const Icon(Icons.sort),
                label: const Text('Sort'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<WatchlistBloc>(),
                        child: const ReorderScreen(),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
            ],
            bottom: TabBar(
              controller: _tabController(context, state),
              tabs: const [
                Tab(text: 'Watchlist 1'),
                Tab(text: 'Watchlist 2'),
                Tab(text: 'Watchlist 3'),
              ],
            ),
          ),
          body: ListView.separated(
            itemCount: state.activeStocks.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              return _StockTile(stock: state.activeStocks[index]);
            },
          ),
        );
      },
    );
  }

  TabController _tabController(BuildContext context, WatchlistState state) {
    throw UnimplementedError('Use _HomeScreenWithTabs instead');
  }
}

class HomeScreenWithTabs extends StatefulWidget {
  const HomeScreenWithTabs({super.key});

  @override
  State<HomeScreenWithTabs> createState() => _HomeScreenWithTabsState();
}

class _HomeScreenWithTabsState extends State<HomeScreenWithTabs>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        context.read<WatchlistBloc>().add(
          SwitchWatchlist(watchlistIndex: _tabController.index),
        );
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text(
              'Watchlists',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            actions: [
              TextButton.icon(
                icon: const Icon(Icons.sort, size: 18),
                label: const Text('Sort'),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<WatchlistBloc>(),
                        child: const ReorderScreen(),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
            ],
            bottom: TabBar(
              controller: _tabController,
              labelColor: Colors.blue[800],
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue[800],
              tabs: const [
                Tab(text: 'Watchlist 1'),
                Tab(text: 'Watchlist 2'),
                Tab(text: 'Watchlist 3'),
              ],
            ),
          ),
          body: ListView.separated(
            itemCount: state.activeStocks.length,
            separatorBuilder: (_, __) =>
                const Divider(height: 1, thickness: 0.5),
            itemBuilder: (_, index) =>
                _StockTile(stock: state.activeStocks[index]),
          ),
        );
      },
    );
  }
}

class _StockTile extends StatelessWidget {
  final Stock stock;
  const _StockTile({required this.stock});

  @override
  Widget build(BuildContext context) {
    final color = stock.isPositive ? Colors.green[700]! : Colors.red[700]!;
    final sign = stock.isPositive ? '+' : '';

    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.blue[50],
        child: Text(
          stock.symbol.substring(0, 2),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.blue[800],
          ),
        ),
      ),
      title: Text(
        stock.symbol,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      subtitle: Text(
        stock.name,
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '\$${stock.price.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          Text(
            '$sign${stock.change.toStringAsFixed(2)} ($sign${stock.changePercent.toStringAsFixed(2)}%)',
            style: TextStyle(fontSize: 11, color: color),
          ),
        ],
      ),
    );
  }
}
