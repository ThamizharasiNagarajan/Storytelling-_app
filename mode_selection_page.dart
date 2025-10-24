import 'package:flutter/material.dart';
import 'lobby_setup_page.dart';

class ModeSelectionPage extends StatefulWidget {
  const ModeSelectionPage({super.key});

  @override
  State<ModeSelectionPage> createState() => _ModeSelectionPageState();
}

class _ModeSelectionPageState extends State<ModeSelectionPage> {
  String selectedFeature = 'TEXT';
  int entryFee = 1000; // 💰 Default entry fee

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌌 Background image
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/mode_bg.png'),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),

          // 💡 Foreground content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  // Title
                  const Text(
                    "CHOOSE MODE",
                    style: TextStyle(
                      color: Color(0xFFFFD75F),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          offset: Offset(0, 3),
                          blurRadius: 6,
                          color: Colors.black38,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),

                  // Features
                  const Text(
                    "FEATURES",
                    style: TextStyle(
                      color: Color.fromARGB(255, 34, 212, 231),
                      fontSize: 23,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 40),

                  _featureToggle("TEXT", const Color.fromARGB(255, 136, 94, 234)),
                  const SizedBox(height: 25),
                  _featureToggle(
                      "TEXT + CHAT", const Color.fromARGB(255, 176, 69, 239)),
                  const SizedBox(height: 25),
                  _featureToggle("TEXT + CHAT + AUDIO",
                      const Color.fromARGB(255, 48, 73, 215)),
                  const SizedBox(height: 40),

                  // Entry Fee (Based on mode)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "ENTRY FEE   ",
                        style: TextStyle(
                          color: Color.fromARGB(255, 186, 224, 238),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "$entryFee",
                        style: const TextStyle(
                          color: Color.fromARGB(255, 251, 201, 19),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),

                  // NEXT button
                  GestureDetector(
                    onTap: () {
                      print('Selected: $selectedFeature (Entry Fee: $entryFee)');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LobbySetupPage(
                            modeName: selectedFeature,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 55,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 201, 52, 238),
                        borderRadius: BorderRadius.circular(40),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black45,
                            offset: Offset(3, 6),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: const Text(
                        "NEXT",
                        style: TextStyle(
                          color: Color.fromARGB(255, 13, 0, 0),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🎚️ Custom Toggle Feature Button
  Widget _featureToggle(String label, Color color) {
    final bool isSelected = selectedFeature == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFeature = label;
          _updateEntryFee(); // 💰 Update fee based on selected mode
        });
      },
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(40),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(3, 4),
              blurRadius: 6,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Color.fromARGB(255, 7, 0, 0),
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.6,
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 45,
              height: 25,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color.fromARGB(255, 247, 28, 192)
                    : const Color.fromARGB(255, 126, 8, 176).withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.black26,
                  width: 1.5,
                ),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment:
                    isSelected ? Alignment.centerRight : Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 💰 Update entry fee based on selected mode
  void _updateEntryFee() {
    switch (selectedFeature) {
      case 'TEXT':
        entryFee = 1000;
        break;
      case 'TEXT + CHAT':
        entryFee = 1500;
        break;
      case 'TEXT + CHAT + AUDIO':
        entryFee = 2000;
        break;
      default:
        entryFee = 1000;
    }
  }
}


