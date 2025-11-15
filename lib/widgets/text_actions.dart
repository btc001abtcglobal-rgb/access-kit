// TODO Implement this library.
import 'package:flutter/material.dart';

class TextActions {
  static Widget buildTextAction(
    IconData icon,
    VoidCallback onTap,
    String label,
    Map<String, dynamic> currentTheme,
  ) {
    return Tooltip(
      message: label,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: currentTheme['primary'].withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: IconButton(
          icon: Icon(icon, size: 18, color: currentTheme['primary']),
          onPressed: onTap,
          padding: EdgeInsets.all(8),
          constraints: BoxConstraints(),
        ),
      ),
    );
  }
}
