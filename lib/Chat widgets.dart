import 'package:flutter/material.dart';
import 'app color.dart';

class ChatWidgets {
  static Widget buildAvatar({required bool isUser}) {
    return Container(
      width: 32, height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isUser ? AppColors.accent : AppColors.accentLight,
      ),
      child: Icon(
        isUser ? Icons.person_rounded : Icons.auto_awesome_rounded,
        color: isUser ? Colors.white : AppColors.accent,
        size: 16,
      ),
    );
  }

  static Widget buildTypingIndicator(AnimationController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          buildAvatar(isUser: false),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.aiBubble,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: List.generate(3, (i) => _dot(controller, i)),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _dot(AnimationController controller, int index) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: 6, height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accent.withOpacity(0.3 + (controller.value * 0.7)),
          ),
        );
      },
    );
  }
}