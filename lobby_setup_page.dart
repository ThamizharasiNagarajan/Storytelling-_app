import 'dart:math';
import 'package:flutter/material.dart';
import 'lobby_screen.dart';
import 'mode_selection_page.dart';

class LobbySetupPage extends StatefulWidget {
  final String modeName;
  const LobbySetupPage({super.key, required this.modeName});

  @override
  State<LobbySetupPage> createState() => _LobbySetupPageState();
}

class _LobbySetupPageState extends State<LobbySetupPage> {
  final TextEditingController _titleController =
      TextEditingController(text: "MythMakers");
  int _selectedPlayers = 3;
  int _selectedRounds = 10;

  String _generateGameCode() {
    const digits = '0123456789';
    final random = Random();
    return List.generate(6, (_) => digits[random.nextInt(digits.length)]).join();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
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
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Color.fromARGB(255, 75, 216, 226),
                          size: 26,
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ModeSelectionPage(),
                            ),
                          );
                        },
                      ),
                      const Text(
                        "SETUP LOBBY",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'BebasNeue',
                          color: Color(0xFFFFD75F),
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(width: 20),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: Text(
                      'Mode: ${widget.modeName}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color.fromARGB(255, 249, 197, 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Game Title',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _titleController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Enter game title',
                        hintStyle: const TextStyle(
                          color: Color.fromARGB(179, 241, 236, 236),
                        ),
                        filled: true,
                        fillColor:
                            const Color.fromARGB(255, 245, 241, 241).withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: const BorderSide(
                            color: Color.fromARGB(255, 11, 10, 10),
                            width: 1.8,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: const BorderSide(
                            color: Color.fromARGB(255, 11, 10, 10),
                            width: 1.8,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: const BorderSide(
                            color: Color.fromARGB(255, 11, 10, 10),
                            width: 1.8,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'Number of Players',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildStepperWidget(
                    value: _selectedPlayers,
                    min: 3,
                    max: 10,
                    onChanged: (v) => setState(() => _selectedPlayers = v),
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'Number of Rounds',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildStepperWidget(
                    value: _selectedRounds,
                    min: 10,
                    max: 20,
                    onChanged: (v) => setState(() => _selectedRounds = v),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ModeSelectionPage(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 140, 231, 243),
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 24),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(
                                color: Color.fromARGB(255, 17, 191, 244),
                                width: 1.8),
                          ),
                        ),
                        child: const Text(
                          'Back',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color.fromARGB(255, 11, 11, 11),
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (_titleController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter a game title!'),
                              ),
                            );
                            return;
                          }
                          final code = _generateGameCode();
                          debugPrint(
                              'Game Created: title=${_titleController.text}, players=$_selectedPlayers, rounds=$_selectedRounds, code=$code');

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LobbyScreen(
                                modeName: widget.modeName,
                                gameTitle: _titleController.text,
                                playerCount: _selectedPlayers,
                                rounds: _selectedRounds,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 222, 86, 131),
                          padding: const EdgeInsets.symmetric(
                              vertical: 14, horizontal: 15),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(
                                color: Color.fromARGB(255, 226, 16, 111),
                                width: 1.8),
                          ),
                        ),
                        child: const Text(
                          'CREATE GAME',
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: 'BebasNeue',
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepperWidget({
    required int value,
    required int min,
    required int max,
    required ValueChanged<int> onChanged,
  }) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color.fromARGB(255, 11, 10, 10),
          width: 1.8,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _circleButton(Icons.remove, value > min, () => onChanged(value - 1)),
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            _circleButton(Icons.add, value < max, () => onChanged(value + 1)),
          ],
        ),
      ),
    );
  }

  Widget _circleButton(IconData icon, bool isEnabled, VoidCallback onPressed) {
    return Container(
      height: 38,
      width: 38,
      decoration: BoxDecoration(
        color: isEnabled
            ? const Color.fromARGB(255, 119, 229, 255)
            : Colors.grey.withOpacity(0.4),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color.fromARGB(255, 11, 10, 10),
          width: 1.4,
        ),
      ),
      child: IconButton(
        onPressed: isEnabled ? onPressed : null,
        icon: Icon(icon,
            color: isEnabled ? Colors.black : Colors.black38, size: 22),
        padding: EdgeInsets.zero,
      ),
    );
  }
}
