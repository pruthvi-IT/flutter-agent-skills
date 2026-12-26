import 'package:flutter/material.dart';

typedef ProfileFetcher = Future<String> Function(String userId);

/// Loads and displays a user's display name whenever [userId] changes.
class ProfileLoader extends StatefulWidget {
  const ProfileLoader({
    required this.userId,
    required this.fetchProfile,
    super.key,
  });

  final String userId;
  final ProfileFetcher fetchProfile;

  @override
  State<ProfileLoader> createState() => _ProfileLoaderState();
}

class _ProfileLoaderState extends State<ProfileLoader> {
  String _name = 'Loading...';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant ProfileLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId) {
      _load();
    }
  }

  Future<void> _load() async {
    final result = await widget.fetchProfile(widget.userId);
    if (mounted) {
      setState(() => _name = result);
    }
  }

  @override
  Widget build(BuildContext context) => Text(_name);
}
