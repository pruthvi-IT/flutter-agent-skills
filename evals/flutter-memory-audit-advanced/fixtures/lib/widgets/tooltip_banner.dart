import 'package:flutter/material.dart';

/// Toggles an inline floating banner using Flutter's [Overlay].
class TooltipBanner extends StatefulWidget {
  const TooltipBanner({required this.message, super.key});

  final String message;

  @override
  State<TooltipBanner> createState() => _TooltipBannerState();
}

class _TooltipBannerState extends State<TooltipBanner> {
  OverlayEntry? _entry;

  void _show() {
    if (_entry != null) return;
    _entry = OverlayEntry(
      builder: (_) => Positioned(
        top: 64,
        left: 16,
        child: Material(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Text(widget.message),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_entry!);
  }

  void _hide() {
    _entry?.remove();
    _entry?.dispose();
    _entry = null;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(onPressed: _show, child: const Text('Show')),
        TextButton(onPressed: _hide, child: const Text('Hide')),
      ],
    );
  }
}
