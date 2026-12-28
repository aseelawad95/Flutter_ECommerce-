import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';

class SearchField extends StatefulWidget {
  const SearchField({
    super.key,
    required this.onSearch,
    this.hintText = 'Search...',
    this.debounceDuration = const Duration(milliseconds: 500),
    this.initialValue,
  });

  final ValueChanged<String> onSearch;
  final String hintText;
  final Duration debounceDuration;
  final String? initialValue;

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late final TextEditingController _controller;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(widget.debounceDuration, () {
      widget.onSearch(value.trim());
    });
  }

  void _onSubmitted(String value) {
    _debounce?.cancel();
    widget.onSearch(value.trim());
  }

  void _onClear() {
    _debounce?.cancel();
    _controller.clear();
    widget.onSearch('');
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.fieldRadius);

    return Material(
      color: Colors.white,
      elevation: 7,
      shadowColor: Colors.black.withValues(alpha: 0.4),
      borderRadius: radius,
      child: TextField(
        controller: _controller,
        onChanged: _onChanged,
        onSubmitted: _onSubmitted,
        textInputAction: TextInputAction.search,
        style: TextStyle(fontSize: context.sp(14)),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(fontSize: context.sp(14)),
          filled: true,
          fillColor: Colors.white,
          prefixIcon: Icon(CupertinoIcons.search, size: context.r(22)),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) {
              if (value.text.isEmpty) return const SizedBox.shrink();
              return IconButton(
                icon: Icon(
                  CupertinoIcons.clear_circled_solid,
                  size: context.r(22),
                ),
                onPressed: _onClear,
              );
            },
          ),
          border: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}