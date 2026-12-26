import 'package:flutter/material.dart';

/// Displays a "Top" or "Scrolled" badge based on an externally owned [ScrollController].
class ScrollBadge extends StatefulWidget {
  const ScrollBadge({required this.controller, super.key});

  final ScrollController controller;

  @override
  State<ScrollBadge> createState() => _ScrollBadgeState();
}

class _ScrollBadgeState extends State<ScrollBadge> {
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(covariant ScrollBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      widget.controller.addListener(_onScroll);
    }
  }

  void _onScroll() {
    final scrolled = widget.controller.hasClients && widget.controller.offset > 24;
    if (scrolled != _isScrolled && mounted) {
      setState(() => _isScrolled = scrolled);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Text(_isScrolled ? 'Scrolled' : 'Top');
}
