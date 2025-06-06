import 'package:bestie/app/data/constants/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/app_bar.dart';
import '../controllers/suggestions_screen_controller.dart';

class SuggestionsScreenView extends GetView<SuggestionsScreenController> {
  const SuggestionsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      body: Column(
        children: [
          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "The Magic Tree",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // Close, progress bar and menu
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.close, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: 0.5,
                      minHeight: 8,
                      backgroundColor: Colors.grey[800],
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.cyanAccent),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Icon(Icons.more_vert, color: Colors.white),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Character Image
          Center(
            child: Image.asset(
              ImageConstants
                  .imgCharacter1, // <-- Replace this with your asset path
              height: 200,
            ),
          ),

          const Spacer(),

          // Word Card with Buttons
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                // Word label
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Kite",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Microphone and Sound Icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _circleIcon(Icons.mic),
                    const SizedBox(width: 30),
                    _circleIcon(Icons.volume_up),
                  ],
                ),

                const SizedBox(height: 20),

                // Action Buttons
                Column(
                  children: [
                    _outlinedButton("I Want To Learn This"),
                    const SizedBox(height: 10),
                    _filledButton("I Know This"),
                  ],
                ),
              ],
            ),
          ),

          // Page indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              3,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: index == 1 ? Colors.white : Colors.grey,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Widget for round icon
  Widget _circleIcon(IconData iconData) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFF2A2A2A),
      ),
      child: Icon(iconData, color: Colors.white),
    );
  }

  // Widget for outline button
  Widget _outlinedButton(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.cyanAccent),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.cyanAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // Widget for filled button
  Widget _filledButton(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.cyanAccent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
