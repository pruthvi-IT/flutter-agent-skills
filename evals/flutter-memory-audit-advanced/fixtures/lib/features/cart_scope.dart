import 'package:flutter/material.dart';

class CartStore extends ChangeNotifier {
  int itemCount = 0;

  void addItem() {
    itemCount++;
    notifyListeners();
  }
}

/// Owns the [CartStore] lifecycle for this feature subtree.
class CartScope extends StatefulWidget {
  const CartScope({super.key});

  @override
  State<CartScope> createState() => _CartScopeState();
}

class _CartScopeState extends State<CartScope> {
  final CartStore _store = CartStore();

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SharedCartView(store: _store);
}

/// Borrows [store] from [CartScope] and must not dispose it.
class SharedCartView extends StatefulWidget {
  const SharedCartView({required this.store, super.key});

  final CartStore store;

  @override
  State<SharedCartView> createState() => _SharedCartViewState();
}

class _SharedCartViewState extends State<SharedCartView> {
  @override
  void initState() {
    super.initState();
    widget.store.addListener(_onCartChanged);
  }

  @override
  void didUpdateWidget(covariant SharedCartView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.store != widget.store) {
      oldWidget.store.removeListener(_onCartChanged);
      widget.store.addListener(_onCartChanged);
    }
  }

  void _onCartChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.store.removeListener(_onCartChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Text('Items: ${widget.store.itemCount}');
}
