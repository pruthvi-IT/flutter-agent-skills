import 'package:flutter/material.dart';

/// Renders a live price from a parent-owned [ValueNotifier].
class LivePriceTile extends StatefulWidget {
  const LivePriceTile({required this.ticker, super.key});

  final ValueNotifier<double> ticker;

  @override
  State<LivePriceTile> createState() => _LivePriceTileState();
}

class _LivePriceTileState extends State<LivePriceTile> {
  late double _price;

  @override
  void initState() {
    super.initState();
    _price = widget.ticker.value;
  }

  void _onTick() {
    if (mounted) {
      setState(() => _price = widget.ticker.value);
    }
  }

  @override
  void dispose() {
    widget.ticker.removeListener(_onTick);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    widget.ticker.addListener(_onTick);
    return Text('\$${_price.toStringAsFixed(2)}');
  }
}
