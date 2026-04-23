import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';
import '../models/stock.dart';

class ReorderScreen extends StatelessWidget {
  const ReorderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
            title: const Text(
              'Reorder Stocks',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            centerTitle: true,
          ),
          body: ReorderableListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: state.activeStocks.length,
            onReorder: (oldIndex, newIndex) {
              context.read<WatchlistBloc>().add(
                ReorderStock(oldIndex: oldIndex, newIndex: newIndex),
              );
            },
            itemBuilder: (context, index) {
              final stock = state.activeStocks[index];
              return _ReorderTile(key: ValueKey(stock.symbol), stock: stock);
            },
          ),
        );
      },
    );
  }
}

class _ReorderTile extends StatelessWidget {
  final Stock stock;
  const _ReorderTile({required super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    final color = stock.isPositive ? Colors.green[700]! : Colors.red[700]!;
    final sign = stock.isPositive ? '+' : '';

    return ListTile(
      key: key,
      leading: CircleAvatar(
        radius: 18,
        backgroundColor: Colors.blue[50],
        child: Text(
          stock.symbol.substring(0, 2),
          style: TextStyle(
            fontSize: 10,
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
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$sign${stock.changePercent.toStringAsFixed(2)}%',
            style: TextStyle(fontSize: 12, color: color),
          ),
          const SizedBox(width: 8),

          Icon(Icons.drag_handle, color: Colors.grey[400]),
        ],
      ),
    );
  }
}
