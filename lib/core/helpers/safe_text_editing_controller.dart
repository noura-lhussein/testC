import 'package:flutter/material.dart';

/// A safe wrapper around TextEditingController that prevents usage after disposal
class SafeTextEditingController extends TextEditingController {
  bool _isDisposed = false;

  bool get isDisposed => _isDisposed;

  @override
  String get text {
    if (_isDisposed) return '';
    try {
      return super.text;
    } catch (e) {
      return '';
    }
  }

  @override
  set text(String newText) {
    if (_isDisposed) return;
    try {
      super.text = newText;
    } catch (e) {
      // Ignore if disposed
    }
  }

  @override
  TextSelection get selection {
    if (_isDisposed) return const TextSelection.collapsed(offset: 0);
    try {
      return super.selection;
    } catch (e) {
      return const TextSelection.collapsed(offset: 0);
    }
  }

  @override
  set selection(TextSelection newSelection) {
    if (_isDisposed) return;
    try {
      super.selection = newSelection;
    } catch (e) {
      // Ignore if disposed
    }
  }

  @override
  void clear() {
    if (_isDisposed) return;
    try {
      super.clear();
    } catch (e) {
      // Ignore if disposed
    }
  }

  @override
  void addListener(VoidCallback listener) {
    if (_isDisposed) return;
    try {
      super.addListener(listener);
    } catch (e) {
      // Ignore if disposed
    }
  }

  @override
  void removeListener(VoidCallback listener) {
    if (_isDisposed) return;
    try {
      super.removeListener(listener);
    } catch (e) {
      // Ignore if disposed
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    try {
      super.dispose();
    } catch (e) {
      // Already disposed
    }
  }
}
