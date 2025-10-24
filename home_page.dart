import 'package:flutter/material.dart';
import 'pass_play_setup_page.dart';
import 'mode_selection_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 31, 26, 122),
      body: SafeArea(
        child: Stack(
          children: [
            // 🌌 Background
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/background.png'),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),

            // 🎯 Main Content
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 25),

                  // 🔹 Top Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const CircleAvatar(
                          radius: 26,
                          backgroundImage:
                              AssetImage('assets/images/avatar.png'),
                          backgroundColor: Colors.white,
                        ),
                        Row(
                          children: [
                            _buildTopBadge(
                              icon: 'assets/images/coin.png',
                              value: "25,000",
                              bgColor: const Color(0xFFF5C542),
                              textColor: const Color(0xFF7B3E00),
                            ),
                            const SizedBox(width: 10),
                            _buildTopBadge(
                              icon: 'assets/images/gem.png',
                              value: "5",
                              bgColor: const Color(0xFF3589FF),
                              textColor: Colors.white,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 80),

                  // 🟡 Title
                  const Text(
                    "STORY \nGAME",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 54,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'BebasNeue',
                      color: Color.fromARGB(255, 232, 232, 104),
                      letterSpacing: 1.5,
                      shadows: [
                        Shadow(
                          color: Colors.black,
                          offset: Offset(4, 4),
                          blurRadius: 5,
                        ),
                        Shadow(
                          color: Colors.black87,
                          offset: Offset(2, 2),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 70),

                  _buildMainButton(
                    text: "PASS & PLAY",
                    color: const Color(0xFFFFA229),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PassPlaySetupPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),

                  _buildMainButton(
                    text: "PLAY WITH FRIENDS",
                    color: const Color(0xFF00B2B1),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ModeSelectionPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),

                  _buildMainButton(
                    text: "ADVERTISEMENT",
                    color: const Color(0xFFFF6584),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildTopBadge({
    required String icon,
    required String value,
    required Color bgColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black, width: 3),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            offset: Offset(3, 3),
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(icon, width: 24, height: 24),
          const SizedBox(width: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildMainButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black, width: 3),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            offset: Offset(4, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: SizedBox(
        width: 260,
        height: 80,
        child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(90),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              fontFamily: 'BebasNeue',
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
