import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const FiveSecondsApp());
}

class FiveSecondsApp extends StatelessWidget {
  const FiveSecondsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '5 Sekundi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.yellow,
        scaffoldBackgroundColor: const Color(0xFF1a1a1a),
        useMaterial3: true,
      ),
      home: const MenuScreen(),
    );
  }
}

// --- DATA (CROATIAN) ---
const List<String> rawQuestions = [
  "Nabroji 3 pasmine pasa",
  "Nabroji 3 stvari u kupaonici",
  "Nabroji 3 sastojka za pizzu",
  "Nabroji 3 superjunaka",
  "Nabroji 3 crvene stvari",
  "Nabroji 3 glavna grada Europe",
  "Nabroji 3 stvari u hladnjaku",
  "Nabroji 3 hobija koji rade nered",
  "Nabroji 3 razloga za bolovanje",
  "Nabroji 3 stvari koje često gubiš",
  "Nabroji 3 lika iz Harry Pottera",
  "Nabroji 3 povrća koja mrziš",
  "Nabroji 3 marke automobila",
  "Nabroji 3 stvari koje mirišu",
  "Nabroji 3 stvari koje radiš prije spavanja",
  "Nabroji 3 ljepljive stvari",
  "Nabroji 3 poznata Ivana",
  "Nabroji 3 društvene igre",
  "Nabroji 3 stvari za plažu",
  "Nabroji 3 riječi na slovo Z",
  "Nabroji 3 planeta",
  "Nabroji 3 stvari koje se ne mogu kupiti",
  "Nabroji 3 mačke iz crtića",
  "Nabroji 3 stvari od kojih kišeš",
  "Nabroji 3 sjajna predmeta",
  "Nabroji 3 okusa sladoleda",
  "Nabroji 3 stvari u alatu",
  "Nabroji 3 okrugle stvari",
  "Nabroji 3 žuta voća",
  "Nabroji 3 stvari s kotačima",
  "Nabroji 3 vrste sira",
  "Nabroji 3 hrvatska otoka",
  "Nabroji 3 poznata nogometaša",
  "Nabroji 3 stvari koje nosiš zimi",
  "Nabroji 3 životinje koje ležu jaja",
  "Nabroji 3 vrste tjestenine",
  "Nabroji 3 stvari koje se mogu razbiti",
  "Nabroji 3 instrumenta s tipkama",
  "Nabroji 3 načina putovanja",
  "Nabroji 3 stvari koje otvaraš",
  "Nabroji 3 glagola",
  "Nabroji 3 dječje bolesti",
  "Nabroji 3 web stranice",
  "Nabroji 3 aplikacije na mobitelu",
  "Nabroji 3 posla po kući",
  "Nabroji 3 vrste cvijeća",
  "Nabroji 3 stvari koje plutaju",
  "Nabroji 3 stvari koje su vruće",
  "Nabroji 3 muška imena na M",
  "Nabroji 3 ženska imena na A",
  "Nabroji 3 dijela automobila",
  "Nabroji 3 vrste obuće",
  "Nabroji 3 stvari koje imaju ekran",
  "Nabroji 3 stvari koje su kisele",
  "Nabroji 3 sporta s loptom",
  "Nabroji 3 domaće životinje",
  "Nabroji 3 stvari u školskoj torbi",
  "Nabroji 3 vrste kolača",
  "Nabroji 3 razloga za slavlje",
  "Nabroji 3 stvari koje te plaše"
];

// --- MODEL ---
class Player {
  String name;
  int score;
  Color color; 
  
  // Special Cards (Integers now)
  int daljeCount = 2;
  int zamijeniCount = 2;
  
  // Penalty
  bool skippedTurn = false;

  Player({required this.name, this.score = 0, required this.color});
}

// --- SCREENS ---

// 1. MENU SCREEN
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final List<Player> _players = [];
  final TextEditingController _nameController = TextEditingController();
  
  final List<Color> _playerColors = [
    Colors.blue, Colors.red, Colors.green, Colors.purple, Colors.orange, Colors.teal
  ];

  void _addPlayer() {
    if (_nameController.text.trim().isNotEmpty) {
      setState(() {
        Color pColor = _playerColors[_players.length % _playerColors.length];
        _players.add(Player(name: _nameController.text.trim(), color: pColor));
        _nameController.clear();
      });
    }
  }

  void _startGame() {
    List<Player> gamePlayers = _players;
    if (gamePlayers.isEmpty) {
      gamePlayers = [
        Player(name: "Igrač 1", color: Colors.blue),
        Player(name: "Igrač 2", color: Colors.red)
      ];
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameScreen(players: gamePlayers),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.orange, Color(0xFF1a1a1a)],
            stops: [0.0, 0.6],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                Transform.rotate(
                  angle: -0.05,
                  child: const Text(
                    "5 SEKUNDI",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      shadows: [
                        Shadow(color: Colors.black45, offset: Offset(4, 4), blurRadius: 10),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "DODAJ IGRAČE",
                        style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _nameController,
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: "Upiši ime",
                                hintStyle: const TextStyle(color: Colors.grey),
                                filled: true,
                                fillColor: Colors.grey[100],
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              ),
                              onSubmitted: (_) => _addPlayer(),
                            ),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: _addPlayer,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                            ),
                            child: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),

                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: _players.isEmpty
                        ? const Center(
                            child: Text(
                              "Nema igrača\n(Zadano: Igrač 1 vs Igrač 2)",
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white54, fontStyle: FontStyle.italic),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(8),
                            itemCount: _players.length,
                            itemBuilder: (context, index) {
                              return Card(
                                color: Colors.grey[800],
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: _players[index].color,
                                    child: Text("${index + 1}", style: const TextStyle(color: Colors.white)),
                                  ),
                                  title: Text(_players[index].name, style: const TextStyle(color: Colors.white)),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.close, color: Colors.red),
                                    onPressed: () {
                                      setState(() {
                                        _players.removeAt(index);
                                      });
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: _startGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 8,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_arrow_rounded, size: 32),
                      SizedBox(width: 8),
                      Text("IGRAJ", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 2. GAME SCREEN
class GameScreen extends StatefulWidget {
  final List<Player> players;
  const GameScreen({super.key, required this.players});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with SingleTickerProviderStateMixin {
  int _currentPlayerIdx = 0;
  List<String> _gameQuestions = [];
  int _questionIdx = 0;
  String _currentQuestion = "";
  Timer? _timer;
  double _progress = 1.0; 
  bool _timerActive = false;
  bool _isCritical = false;
  
  // Logic state
  bool _specialCardUsedThisTurn = false;
  int _attemptsOnCurrentQuestion = 0; // 0 = first try, 1+ = stolen/passed
  Player? _daljeInitiator; // Tracks who used "Dalje"
  
  // Game Settings
  final int _winningScore = 12;

  // Danger Zones: 5 and 10
  bool get _isDangerZone {
    int score = widget.players[_currentPlayerIdx].score;
    return score == 5 || score == 10;
  }

  @override
  void initState() {
    super.initState();
    _gameQuestions = List.from(rawQuestions)..shuffle();
    _nextCard(advanceQuestion: true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _nextCard({bool advanceQuestion = true}) {
    setState(() {
      if (advanceQuestion) {
        if (_questionIdx >= _gameQuestions.length) {
          _gameQuestions.shuffle();
          _questionIdx = 0;
        }
        _currentQuestion = _gameQuestions[_questionIdx];
        _questionIdx++;
        _attemptsOnCurrentQuestion = 0; // Reset attempts for new question
        _daljeInitiator = null; // Clear initiator on new question
      } else {
        _attemptsOnCurrentQuestion++; // Keep tracking attempts for same question
      }
      
      _resetTimer();
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _progress = 1.0;
      _timerActive = false;
      _isCritical = false;
      // Note: We do NOT reset _specialCardUsedThisTurn here, 
      // because we want it to persist if ZAMIJENI was used.
    });
  }

  void _startTimer() {
    setState(() {
      _timerActive = true;
    });

    const duration = Duration(milliseconds: 50); 
    const totalSteps = 5000 / 50; 
    final step = 1.0 / totalSteps;

    _timer = Timer.periodic(duration, (timer) {
      setState(() {
        _progress -= step;
        if (_progress <= 0.3) _isCritical = true;
        
        if (_progress <= 0) {
          _progress = 0;
          _timerActive = false;
          _timer?.cancel();
          HapticFeedback.heavyImpact(); 
        }
      });
    });
  }

  void _useDalje() {
    final player = widget.players[_currentPlayerIdx];
    // Can only use if: has cards, not danger zone, haven't used card yet, AND it's not a passed question
    if (player.daljeCount > 0 && !_isDangerZone && !_specialCardUsedThisTurn && _attemptsOnCurrentQuestion == 0) {
      setState(() {
        player.daljeCount--;
        _specialCardUsedThisTurn = true;
        _daljeInitiator = player; // Track who used it
      });
      // Dalje passes the question to the next player (same question)
      _nextPlayer(advanceQuestion: false); 
    }
  }

  void _useZamijeni() {
    final player = widget.players[_currentPlayerIdx];
    if (player.zamijeniCount > 0 && !_isDangerZone && !_specialCardUsedThisTurn && _attemptsOnCurrentQuestion == 0) {
      setState(() {
        player.zamijeniCount--;
        _specialCardUsedThisTurn = true;
      });
      // Zamijeni gives SAME player a NEW question
      // Because it's the same player, _specialCardUsedThisTurn stays true
      _nextCard(advanceQuestion: true); 
    }
  }

  void _handleScore(bool success) async {
    final player = widget.players[_currentPlayerIdx];
    
    // CASE 1: DALJE SCENARIO
    if (_daljeInitiator != null) {
      if (success) {
        // Target player answered correctly. They steal the point.
        player.score++;
        await _showBoard("BRAVO!\n${player.name} osvaja bod!");
      } else {
        // Target player failed. Initiator (who played Dalje) gets the point.
        _daljeInitiator!.score++;
        await _showBoard("DALJE USPJEŠNO!\n${_daljeInitiator!.name} osvaja bod!");
      }
      // Regardless of outcome, round for this question ends. Next player gets NEW question.
      _nextPlayer(advanceQuestion: true);
      return;
    }

    // CASE 2: NORMAL PLAY
    if (success) {
      player.score++;
      await _showBoard(null);
      // Success means done with this question. Next player -> New Question.
      _nextPlayer(advanceQuestion: true);
    } else {
      // FAILED
      if (_isDangerZone) {
        player.skippedTurn = true;
        await _showBoard("ZONA OPASNOSTI!\n${player.name} preskače idući potez.");
        _nextPlayer(advanceQuestion: true);
      } else {
        // Normal Fail:
        // Check if this was already a stolen/passed question
        if (_attemptsOnCurrentQuestion > 0) {
          // It was already passed once. Chain ends.
          await _showBoard("NITKO NIJE ZNAO!\nIdemo dalje.");
          _nextPlayer(advanceQuestion: true); // New question
        } else {
          // First fail, pass same question to next player
          _nextPlayer(advanceQuestion: false);
        }
      }
    }
  }

  Future<void> _showBoard(String? message) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => GameBoardDialog(
        players: widget.players, 
        targetScore: _winningScore,
        failMessage: message,
      ),
    );
  }

  void _nextPlayer({required bool advanceQuestion}) {
    int nextIdx = _currentPlayerIdx;
    bool foundNext = false;
    int loopCount = 0;
    
    // Find next valid player (skipping those with skippedTurn penalty)
    while (!foundNext && loopCount < widget.players.length) {
      nextIdx = (nextIdx + 1) % widget.players.length;
      loopCount++;
      
      if (widget.players[nextIdx].skippedTurn) {
        widget.players[nextIdx].skippedTurn = false; // Consume the skip
      } else {
        foundNext = true;
      }
    }

    setState(() {
      _currentPlayerIdx = nextIdx;
      // New player turn starts, so they haven't used a card yet.
      _specialCardUsedThisTurn = false; 
    });
    _nextCard(advanceQuestion: advanceQuestion);
  }

  void _showScoreboard() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ScoreboardScreen(players: widget.players)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentPlayer = widget.players[_currentPlayerIdx];
    final reader = widget.players[(_currentPlayerIdx + 1) % widget.players.length];
    final timeLeft = (_progress * 5.0).toStringAsFixed(1);
    final inDanger = _isDangerZone;
    
    // Can use cards if: 
    // 1. Not in danger
    // 2. Haven't used one this turn
    // 3. Question hasn't been passed to you (attempts == 0)
    final canUseSpecial = !inDanger && !_specialCardUsedThisTurn && _attemptsOnCurrentQuestion == 0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.emoji_events),
            onPressed: _showScoreboard,
          ),
        ],
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text("ČITA", style: TextStyle(fontSize: 10, color: Colors.grey)),
                Text(reader.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal)),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0),
              child: Icon(Icons.arrow_forward, size: 16, color: Colors.grey),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(inDanger ? "ZONA OPASNOSTI!" : "ODGOVARA", 
                    style: TextStyle(fontSize: 10, color: inDanger ? Colors.red : Colors.orange, fontWeight: inDanger ? FontWeight.bold : FontWeight.normal)),
                Text(currentPlayer.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ],
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Spacer(flex: 1),
            
            // ATTEMPTS INDICATOR
            if (_daljeInitiator != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  "DALJE IGRA: ${_daljeInitiator!.name}",
                  style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                ),
              )
            else if (_attemptsOnCurrentQuestion > 0)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  "KRAĐA PITANJA! (Pokušaj ${_attemptsOnCurrentQuestion + 1})",
                  style: const TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                ),
              ),

            // CARD
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 220),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 10))],
                border: inDanger ? Border.all(color: Colors.red, width: 4) : null,
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 0, left: 0, right: 0, 
                    child: Container(
                      height: 12, 
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                        gradient: inDanger 
                          ? const LinearGradient(colors: [Colors.red, Colors.redAccent])
                          : const LinearGradient(colors: [Colors.red, Colors.orange, Colors.blue]),
                      ),
                    )
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Text(
                        _currentQuestion,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // SPECIAL CARDS
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ZAMIJENI BUTTON
                  Opacity(
                    opacity: (currentPlayer.zamijeniCount <= 0 || !canUseSpecial) ? 0.3 : 1.0,
                    child: ElevatedButton.icon(
                      onPressed: (currentPlayer.zamijeniCount <= 0 || !canUseSpecial) ? null : _useZamijeni,
                      icon: const Icon(Icons.refresh, size: 16),
                      label: Text("ZAMIJENI (${currentPlayer.zamijeniCount})"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // DALJE BUTTON
                  Opacity(
                    opacity: (currentPlayer.daljeCount <= 0 || !canUseSpecial) ? 0.3 : 1.0,
                    child: ElevatedButton.icon(
                      onPressed: (currentPlayer.daljeCount <= 0 || !canUseSpecial) ? null : _useDalje,
                      icon: const Icon(Icons.skip_next, size: 16),
                      label: Text("DALJE (${currentPlayer.daljeCount})"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            if (inDanger)
               const Padding(
                 padding: EdgeInsets.only(top:8.0),
                 child: Text("Zona opasnosti: karte zaključane!", style: TextStyle(color: Colors.red, fontSize: 12)),
               )
            else if (_attemptsOnCurrentQuestion > 0)
               const Padding(
                 padding: EdgeInsets.only(top:8.0),
                 child: Text("Ne možete koristiti karte na ukradenom pitanju.", style: TextStyle(color: Colors.grey, fontSize: 12)),
               )
            else if (_specialCardUsedThisTurn)
               const Padding(
                 padding: EdgeInsets.only(top:8.0),
                 child: Text("Iskorištena 1 karta po potezu", style: TextStyle(color: Colors.grey, fontSize: 12)),
               ),
            
            const Spacer(flex: 1),

            // TIMER BAR
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.grey[700]!, width: 2),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: LinearProgressIndicator(
                      value: _progress,
                      backgroundColor: Colors.transparent,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _isCritical ? Colors.red : Colors.yellow,
                      ),
                    ),
                  ),
                ),
                Text(
                  "${timeLeft}s",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: _progress < 0.3 ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // CONTROLS
            if (!_timerActive && _progress == 1.0)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _startTimer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                  ),
                  child: const Text("POKRENI VRIJEME", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ),
              )
            else if (_progress <= 0)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _handleScore(false),
                      icon: const Icon(Icons.close, size: 32),
                      label: const Text("NIJE USPJEH", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[700],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _handleScore(true),
                      icon: const Icon(Icons.check, size: 32),
                      label: const Text("USPJEH", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ),
                ],
              )
            else
               // Active Timer State
               const Text(
                 "BRZO!",
                 style: TextStyle(color: Colors.redAccent, fontSize: 40, fontWeight: FontWeight.w900, letterSpacing: 2.0),
               ),

            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}

// 3. VISUAL BOARD DIALOG
class GameBoardDialog extends StatelessWidget {
  final List<Player> players;
  final int targetScore;
  final String? failMessage;

  const GameBoardDialog({super.key, required this.players, required this.targetScore, this.failMessage});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF2a2a2a),
      contentPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Column(
        children: [
          const Text("PLOČA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          if (failMessage != null)
             Padding(
               padding: const EdgeInsets.only(top: 8.0),
               child: Text(failMessage!, style: const TextStyle(color: Colors.redAccent, fontSize: 14), textAlign: TextAlign.center),
             ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        height: 300, 
        child: CustomPaint(
          painter: BoardPainter(players: players, maxSteps: targetScore),
          child: Container(),
        ),
      ),
      actions: [
        Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("NASTAVI IGRU"),
          ),
        )
      ],
    );
  }
}

// Custom Painter
class BoardPainter extends CustomPainter {
  final List<Player> players;
  final int maxSteps;

  BoardPainter({required this.players, required this.maxSteps});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;
    
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.white24;

    double padding = 20;
    double availWidth = size.width - (padding * 2);
    double availHeight = size.height - (padding * 2);
    
    int cols = 4;
    int rows = 4;
    
    double cellW = availWidth / cols;
    double cellH = availHeight / rows;
    double radius = min(cellW, cellH) * 0.35;

    List<Offset> stepPositions = [];
    
    for (int i = 0; i <= maxSteps; i++) {
      int row = i ~/ cols;
      int col = i % cols;
      
      if (row % 2 == 1) {
        col = (cols - 1) - col;
      }
      
      double cx = padding + (col * cellW) + (cellW / 2);
      double cy = size.height - (padding + (row * cellH) + (cellH / 2)); 
      
      stepPositions.add(Offset(cx, cy));
    }

    for (int i = 0; i < maxSteps; i++) {
       canvas.drawLine(stepPositions[i], stepPositions[i+1], borderPaint);
    }

    for (int i = 0; i <= maxSteps; i++) {
      Offset pos = stepPositions[i];
      
      if (i == 0) paint.color = Colors.grey; 
      else if (i == 5 || i == 10) paint.color = Colors.red[900]!; 
      else if (i == maxSteps) paint.color = Colors.amber; 
      else paint.color = Colors.grey[800]!;

      canvas.drawCircle(pos, radius, paint);
      canvas.drawCircle(pos, radius, borderPaint);

      TextSpan span = TextSpan(
        style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 10), 
        text: i == 0 ? "S" : "$i"
      );
      TextPainter tp = TextPainter(text: span, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
      tp.layout();
      tp.paint(canvas, Offset(pos.dx - tp.width / 2, pos.dy - tp.height / 2));
      
      if (i == 5 || i == 10) {
         TextSpan skull = const TextSpan(style: TextStyle(fontSize: 14), text: "☠️");
        TextPainter tpSkull = TextPainter(text: skull, textAlign: TextAlign.center, textDirection: TextDirection.ltr);
        tpSkull.layout();
        tpSkull.paint(canvas, Offset(pos.dx - tpSkull.width / 2, pos.dy - tpSkull.height / 2 - 20));
      }
    }

    Map<int, int> spotCounts = {};
    for (var player in players) {
      int score = min(player.score, maxSteps);
      int count = spotCounts[score] ?? 0;
      spotCounts[score] = count + 1;
      
      Offset basePos = stepPositions[score];
      double offsetX = (count % 2 == 0 ? -1 : 1) * (count > 0 ? 5.0 : 0);
      double offsetY = (count > 1 ? -5.0 : 0);
      Offset playerPos = Offset(basePos.dx + offsetX, basePos.dy + offsetY);
      
      Paint playerPaint = Paint()..color = player.color;
      canvas.drawCircle(playerPos, 8, playerPaint);
      canvas.drawCircle(playerPos, 8, Paint()..style=PaintingStyle.stroke..color=Colors.white..strokeWidth=1.5);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// 4. SCOREBOARD SCREEN
class ScoreboardScreen extends StatelessWidget {
  final List<Player> players;
  const ScoreboardScreen({super.key, required this.players});

  @override
  Widget build(BuildContext context) {
    final sortedPlayers = List<Player>.from(players)..sort((a, b) => b.score.compareTo(a.score));

    return Scaffold(
      appBar: AppBar(
        title: const Text("LJESTVICA", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: sortedPlayers.length,
          itemBuilder: (context, index) {
            final p = sortedPlayers[index];
            return Card(
              color: Colors.grey[850],
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                leading: Container(
                  width: 40, height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: p.color,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    "#${index + 1}",
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        Text("Dalje: ${p.daljeCount}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        const SizedBox(width: 8),
                        Text("Zamijeni: ${p.zamijeniCount}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        if (p.skippedTurn) const Text(" ⚠️ PRESKAČE", style: TextStyle(color: Colors.red, fontSize: 10))
                      ],
                    )
                  ],
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.yellow[700],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "${p.score}",
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 20),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}