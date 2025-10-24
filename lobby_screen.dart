import 'dart:math';
import 'package:flutter/material.dart';

class LobbyScreen extends StatefulWidget {
  final String modeName;
  final String gameTitle;
  final int playerCount;
  final int rounds;

  const LobbyScreen({
    super.key,
    required this.modeName,
    required this.gameTitle,
    required this.playerCount,
    required this.rounds,
  });

  @override
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen> {
  late String gameCode;
  int joinedPlayers = 1;

  @override
  void initState() {
    super.initState();
    gameCode = _generateCode();
    _simulateJoining();
  }

  String _generateCode() {
    final rand = Random();
    return (100000 + rand.nextInt(900000)).toString();
  }

  void _simulateJoining() async {
    for (int i = 2; i <= widget.playerCount; i++) {
      await Future.delayed(const Duration(milliseconds: 700));
      if (!mounted) return;
      setState(() => joinedPlayers = i);
    }
  }

  void _copyCode() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Code copied!')));
  }

  void _invitePlayers() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Invite sent!')));
  }

  void _startGame() {
    showDialog(
      context: context,
      builder: (context) => const AlertDialog(
        title: Text('Game Started!'),
        content: Text('starting game...'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 🎨 Color Palette
    final violet = const Color.fromARGB(255, 192, 31, 237);
    final neonBlue = const Color.fromARGB(255, 0, 191, 255);
    final neonPink = const Color.fromARGB(255, 255, 105, 180);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 🌄 Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/mode_bg.png"),
                fit: BoxFit.fill,
              ),
            ),
          ),

          // 🧩 Main Layout
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
              child: Column(
                children: [
                  // 🎮 Game Title (Dynamic)
                  Text(
                    "${widget.gameTitle}",
                    style: const TextStyle(
                      color: Color.fromARGB(255, 232, 232, 104),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  // 🧾 Game Info Section
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white30),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Game Code: $gameCode",
                          style: const TextStyle(
                            color: Color.fromARGB(255, 31, 236, 195),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Mode: ${widget.modeName} • Rounds: ${widget.rounds}",
                          style: const TextStyle(
                            color: Color.fromARGB(200, 230, 160, 241),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // 👥 Players Grid
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Players",
                            style: TextStyle(
                              color: Color.fromARGB(255, 250, 248, 150),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // 🧍‍♂️ Player Boxes Grid (fixed size)
                          Expanded(
                            child: GridView.builder(
                              physics: widget.playerCount > 9
                                  ? const AlwaysScrollableScrollPhysics()
                                  : const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 1,
                              ),
                              itemCount: widget.playerCount,
                              itemBuilder: (context, index) {
                                final playerNum = index + 1;
                                final joined = playerNum <= joinedPlayers;
                                final isHost = playerNum == 1;

                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  decoration: BoxDecoration(
                                    color: joined
                                        ? Colors.white.withOpacity(0.18)
                                        : Colors.white.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: joined
                                          ? const Color.fromARGB(
                                              255, 31, 236, 195)
                                          : Colors.white.withOpacity(0.25),
                                      width: 2,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CircleAvatar(
                                        radius: 25,
                                        backgroundColor: joined
                                            ? Colors.primaries[index %
                                                    Colors.primaries.length]
                                                .shade400
                                            : Colors.grey.shade700,
                                        child: const Icon(
                                          Icons.person,
                                          color: Colors.white,
                                          size: 26,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        joined
                                            ? (isHost
                                                ? "Player $playerNum\n(Host)"
                                                : "Player $playerNum")
                                            : "",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white
                                              .withOpacity(joined ? 1 : 0.4),
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                          height: 1.2,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // 📋 Copy + Invite Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _copyCode,
                        icon: const Icon(Icons.copy,
                            color: Colors.white, size: 15),
                        label: const Text(
                          "Copy Code",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: neonBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(
                        onPressed: _invitePlayers,
                        icon: const Icon(Icons.person_add_alt_1,
                            color: Colors.white, size: 15),
                        label: const Text(
                          "Invite",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: neonPink,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // 🎮 Start / Waiting Button
                  ElevatedButton(
                    onPressed: joinedPlayers < widget.playerCount
                        ? null
                        : _startGame,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: violet,
                      disabledBackgroundColor: violet.withOpacity(0.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 14, horizontal: 64),
                    ),
                    child: Text(
                      joinedPlayers < widget.playerCount
                          ? "WAITING (${joinedPlayers}/${widget.playerCount})"
                          : "START GAME",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
