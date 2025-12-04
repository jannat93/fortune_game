import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:google_fonts/google_fonts.dart';

// --- App Entry Point & Theme ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return MaterialApp(
      title: 'OS Fortune Teller',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
        useMaterial3: true,
        textTheme: GoogleFonts.latoTextTheme(textTheme).copyWith(
          bodyMedium: GoogleFonts.lato(textStyle: textTheme.bodyMedium),
        ),
      ),
      home: const WelcomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// =========================================================================
// PAGE 1: WelcomePage - With Mode Selection
// =========================================================================

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  Widget _buildMenuButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      icon: Icon(icon, size: 24),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurple.shade400.withOpacity(0.8),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        textStyle: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: onPressed,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background.png"),
            fit: BoxFit.cover,
            opacity: 0.2,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.circular(15.0),
                  child: Image.asset('assets/queen.jpeg', height: 150, width: 100, fit: BoxFit.cover,),
                ),
                const SizedBox(height: 20),
                Text('OS Fortune Teller',textAlign: TextAlign.center,style: GoogleFonts.cinzelDecorative(fontSize: 40,fontWeight: FontWeight.bold,color: Colors.amber.shade200,shadows: [const Shadow(blurRadius: 10.0,color: Colors.black,offset: Offset(2.0, 2.0)),],),),
                const SizedBox(height: 10),
                Text('Where logic dictates destiny.',style: TextStyle(fontSize: 18,fontStyle: FontStyle.italic,color: Colors.grey.shade400,),),
                const SizedBox(height: 60),

                _buildMenuButton(
                  context: context,
                  icon: Icons.person_outline,
                  label: 'Oracle Mode (Solo)',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const FortuneHomePage()),
                    );
                  },
                ),
                const SizedBox(height: 20),

                _buildMenuButton(
                  context: context,
                  icon: Icons.people_alt_outlined,
                  label: 'Duel Mode (2-Player)',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const DuelPage()),
                    );
                  },
                ),
                const SizedBox(height: 40),

                TextButton.icon(
                    icon: const Icon(Icons.school_outlined, size: 16),
                    label: const Text('Learn the Methods'),
                    style: TextButton.styleFrom(foregroundColor: Colors.grey.shade400),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutPage()))
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// PAGE 2: AboutPage - MODIFIED with Mathematical Explanations
// =========================================================================

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Widget _buildExplanationCard(
      String title, String subtitle, String description, String mathExplanation) {
    return Card(
      color: Colors.black.withOpacity(0.3),
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,style: GoogleFonts.cinzelDecorative(fontSize: 22,color: Colors.amber.shade200,fontWeight: FontWeight.bold,),),
            const SizedBox(height: 4),
            Text(subtitle,style: TextStyle(fontStyle: FontStyle.italic,color: Colors.deepPurple.shade200,),),
            const Divider(height: 20, color: Colors.white),
            Text(description, style: const TextStyle(fontSize: 15,color: Colors.white, height: 1.5)),
            const SizedBox(height: 15),
            // The new section for the math example
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white12),
              ),
              child: Text(mathExplanation, style: GoogleFonts.sourceCodePro(fontSize: 14, height: 1.6, color: Colors.lightGreenAccent.shade100)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Text(
        title,
        style: GoogleFonts.cinzel(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('The Oracle\'s Methods'),backgroundColor: Colors.transparent,elevation: 0,),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/background.png"),fit: BoxFit.cover,opacity: 0.2,),),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.only(top: 10, bottom: 20),
            children: [
              _buildSectionHeader("Duel Mode"),
              _buildExplanationCard(
                  'SJF Duel',
                  'Winner has the shorter fortune.',
                  'The "Shortest-Job-First" Duel compares the Memory Cost (the length of the text) of each player\'s chosen card. The player whose card has the lower Memory Cost wins.',
                  '''Mathematical Example:
P1 chooses "Believe."
  - Memory Cost = 7
P2 chooses "A thrilling time is in your future."
  - Memory Cost = 33

Calculation: 7 < 33
Result: Player 1 wins.'''
              ),
              _buildExplanationCard(
                  'Priority Duel',
                  'Winner has the higher willpower.',
                  'In a Priority Duel, players secretly assign a Priority value (1-5 stars) to their chosen card. The player who assigns the higher priority wins. If priorities are equal, Player 1 wins the tie.',
                  '''Mathematical Example:
P1 assigns Priority: 4 ★★★★☆
P2 assigns Priority: 3 ★★★☆☆

Calculation: 4 > 3
Result: Player 1 wins.

Tie-Breaker Example:
P1 assigns Priority: 5 ★★★★★
P2 assigns Priority: 5 ★★★★★

Calculation: 5 == 5
Result: Player 1 wins the tie.'''
              ),
              const SizedBox(height: 20),
              _buildSectionHeader("Oracle (Solo) Mode"),
              _buildExplanationCard(
                  'Priority Scheduling',
                  'Reveals your most important card.',
                  'This algorithm finds the card you gave the highest Priority among all your selections. If multiple cards share the highest priority, it picks the one you selected first.',
                  '''Mathematical Example:
You pick 3 cards and set priorities:
  - Card A: Priority 3 ★★★☆☆
  - Card B: Priority 5 ★★★★★
  - Card C: Priority 3 ★★★☆☆

Calculation: Max(3, 5, 3) = 5
Result: Card B is revealed.'''
              ),
              _buildExplanationCard(
                  'SJF Scheduling',
                  'Reveals the shortest fortune.',
                  'This algorithm finds the card with the lowest Memory Cost (text length) among all your selections. This represents the "easiest" job for the Oracle to process.',
                  '''Mathematical Example:
You pick 3 cards:
  - Card X ("Go for it!"): Memory = 10
  - Card Y ("Patience is key."): Memory = 16
  - Card Z ("Yes."): Memory = 3

Calculation: Min(10, 16, 3) = 3
Result: Card Z is revealed.'''
              ),
              _buildExplanationCard(
                  'FCFS Scheduling',
                  'Reveals the first card you picked.',
                  'The "First-Come, First-Served" algorithm honors your initial intuition. It always reveals the very first card you added to your selection, regardless of its properties.',
                  '''Mathematical Example:
Your selection order is:
  1st: Card M
  2nd: Card N
  3rd: Card O

Calculation: Get item at index 0.
Result: Card M is revealed.'''
              ),
              _buildExplanationCard(
                  'Round Robin (RR) Scheduling',
                  'Reveals all cards in order.',
                  'This algorithm does not pick a single winner. It acts like a fair queue, revealing each of your selected fortunes one by one, in the exact order you picked them. It ensures every choice gets its turn to speak.',
                  '''Logical Example:
Your selection order is:
  1st: Card D
  2nd: Card E
  3rd: Card F

Execution: The queue is [D, E, F]
Result:
  - Turn 1 reveals Card D
  - Turn 2 reveals Card E
  - Turn 3 reveals Card F'''
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Data Models and Logic ---

class FortuneCardData {
  final int id; final String fortuneText; bool isSelected; int priority;
  int get burstTime => fortuneText.length;
  FortuneCardData({ required this.id, required this.fortuneText, this.isSelected = false, this.priority = 0 });
}

enum SchedulingAlgorithm { Priority, FCFS, SJF, RR }
enum DuelAlgorithm { Priority, SJF }
enum Player { one, two }

class FortuneScheduler {
  FortuneCardData? processFCFS(List<FortuneCardData> selectedCards) { if (selectedCards.isEmpty) return null; return selectedCards.first; }
  FortuneCardData? processSJF(List<FortuneCardData> selectedCards) { if (selectedCards.isEmpty) return null; var sortedCards = [...selectedCards]; sortedCards.sort((a, b) => a.burstTime.compareTo(b.burstTime)); return sortedCards.first; }
  List<FortuneCardData> processRR(List<FortuneCardData> selectedCards) { return selectedCards; }
  FortuneCardData? processPriority(List<FortuneCardData> selectedCards) { if (selectedCards.isEmpty) return null; final maxPriority = selectedCards.map((c) => c.priority).reduce(max); return selectedCards.firstWhere((c) => c.priority == maxPriority); }
}

// =========================================================================
// PAGE 3: FortuneHomePage (The Solo "Oracle" Game)
// =========================================================================

class FortuneHomePage extends StatefulWidget {
  const FortuneHomePage({super.key});
  @override
  State<FortuneHomePage> createState() => _FortuneHomePageState();
}

class _FortuneHomePageState extends State<FortuneHomePage> {
  final FortuneScheduler _scheduler = FortuneScheduler();
  late List<FortuneCardData> _allCards;
  final List<FortuneCardData> _selectedCards = [];
  SchedulingAlgorithm _selectedAlgorithm = SchedulingAlgorithm.Priority;
  FortuneCardData? _resultCard;
  String _fortuneToDisplay = "Select cards and reveal your fortune!";
  bool _isRevealing = false;
  Timer? _rrTimer;
  int _rrCurrentIndex = 0;
  final AudioPlayer _audioPlayer = AudioPlayer();
  String _schedulerInsight = "";
  final int _maxMemory = 150;
  int get _currentMemoryUsage => _selectedCards.fold(0, (sum, card) => sum + card.burstTime);

  @override
  void initState() { super.initState(); _initializeCards(); }
  @override
  void dispose() { _rrTimer?.cancel(); _audioPlayer.dispose(); super.dispose(); }
  void _initializeCards() {
    _allCards = [
      FortuneCardData(id: 1, fortuneText: "A new opportunity will soon appear."),
      FortuneCardData(id: 2, fortuneText: "Patience is your key to success."),
      FortuneCardData(id: 3, fortuneText: "You will travel to many exotic places."),
      FortuneCardData(id: 4, fortuneText: "A thrilling time is in your future."),
      FortuneCardData(id: 5, fortuneText: "Your kindness leads to great things."),
      FortuneCardData(id: 6, fortuneText: "Believe."),
      FortuneCardData(id: 7, fortuneText: "Good news will come to you."),
      FortuneCardData(id: 8, fortuneText: "Try something new."),
    ];
    _allCards.shuffle(Random());
  }

  Future<void> _playTapSound() async => await _audioPlayer.play(AssetSource('audio.wav'));
  Future<void> _playRevealSound() async => await _audioPlayer.play(AssetSource('audio.wav'));

  void _onCardTapped(FortuneCardData card) async {
    if (_isRevealing) return;
    await _playTapSound();
    if (card.isSelected) {
      setState(() { _selectedCards.removeWhere((c) => c.id == card.id); card.isSelected = false; card.priority = 0; });
    } else {
      if (_currentMemoryUsage + card.burstTime > _maxMemory) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Not enough memory for this fortune!'),backgroundColor: Colors.redAccent,));
        return;
      }
      final int? chosenPriority = await showDialog<int>( context: context, builder: (context) => _PrioritySelectionDialog(),);
      if (chosenPriority != null) {
        setState(() { card.isSelected = true; card.priority = chosenPriority; _selectedCards.add(card); });
      }
    }
  }

  void _revealFortune() {
    if (_isRevealing || _selectedCards.isEmpty) return;
    _playRevealSound();
    setState(() { _isRevealing = true; _schedulerInsight = ""; });
    switch (_selectedAlgorithm) {
      case SchedulingAlgorithm.Priority: _revealPriority(); break;
      case SchedulingAlgorithm.FCFS: _revealFCFS(); break;
      case SchedulingAlgorithm.SJF: _revealSJF(); break;
    // CORRECTED: 'Rion' is corrected to 'RR' to match the enum value used in SegmentedButton
      case SchedulingAlgorithm.RR: _revealRoundRobin(); break;
    }
  }

  void _revealPriority() {setState(() {_resultCard = _scheduler.processPriority(_selectedCards);_fortuneToDisplay = _resultCard?.fortuneText ?? "Error.";_schedulerInsight = "The Priority scheduler chose this card (Priority: ${_resultCard?.priority}).";});}
  void _revealFCFS() {setState(() {_resultCard = _scheduler.processFCFS(_selectedCards);_fortuneToDisplay = _resultCard?.fortuneText ?? "Error.";_schedulerInsight = "The FCFS scheduler chose this card because you selected it first.";});}
  void _revealSJF() {setState(() {_resultCard = _scheduler.processSJF(_selectedCards);_fortuneToDisplay = _resultCard?.fortuneText ?? "Error.";_schedulerInsight = "The SJF scheduler chose this card (Memory Cost: ${_resultCard?.burstTime}).";});}

  void _revealRoundRobin() {
    List<FortuneCardData> q = _scheduler.processRR(_selectedCards);
    if (q.isEmpty) {
      _resetGame();
      return;
    }
    setState(() {
      _schedulerInsight = "The Round Robin scheduler processes each card...";
    });
    _rrCurrentIndex = 0;
    // This logic will run until all cards have had their fortune revealed sequentially
    _rrTimer = Timer.periodic(const Duration(seconds: 2), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() {
        _resultCard = q[_rrCurrentIndex];
        _fortuneToDisplay = "Turn ${_rrCurrentIndex + 1}: ${_resultCard?.fortuneText}";
        // Ensure the sound plays on each step of the RR cycle
        _playRevealSound();
        _rrCurrentIndex++;

        if (_rrCurrentIndex >= q.length) {
          t.cancel();
          // Final state after the cycle is complete
          _fortuneToDisplay = "The cycle is complete. The oracle has spoken.";
          _schedulerInsight = "Round Robin has completed the cycle.";
          // Set _isRevealing to false after the cycle stops to allow re-revelation or resetting
          _isRevealing = false;
        }
      });
    });
  }

  void _resetGame() { _rrTimer?.cancel(); setState(() {for (var c in _allCards) {c.isSelected = false;c.priority = 0;}_selectedCards.clear();_resultCard = null;_fortuneToDisplay = "Select cards and reveal your fortune!";_schedulerInsight = "";_isRevealing = false;_rrCurrentIndex = 0;_allCards.shuffle(Random());});}

  String _getRevealButtonLabel() {
    switch (_selectedAlgorithm) {
      case SchedulingAlgorithm.Priority:
        return "Reveal (Priority)";
      case SchedulingAlgorithm.FCFS:
        return "Reveal (FCFS)";
      case SchedulingAlgorithm.SJF:
        return "Reveal (Shortest)";
    // CORRECTED: Now checks for 'RR'
      case SchedulingAlgorithm.RR:
      // Check if a Round Robin cycle is currently active
        return _isRevealing ? "Cycle in Progress..." : "Begin Cycle (RR)";
    // ADDED: Default case for robustness
      default:
        return "Reveal Fortune";
    }
  }

  Widget _buildCard(FortuneCardData cardData) {
    // ... (no changes in _buildCard)
    final bool isTheChosenOne = _resultCard?.id == cardData.id;
    final bool isSelected = cardData.isSelected;
    final glowColor = Colors.amber.withOpacity(0.9);
    final cardBoxShadow = [ BoxShadow( color: isTheChosenOne ? glowColor : Colors.black.withOpacity(0.5), blurRadius: isTheChosenOne ? 20.0 : 8.0, spreadRadius: isTheChosenOne ? 4.0 : 1.0, )];
    return GestureDetector(onTap: () => _onCardTapped(cardData), child: AnimatedContainer(duration: const Duration(milliseconds: 500), curve: Curves.easeOut, decoration: BoxDecoration( borderRadius: BorderRadius.circular(12), boxShadow: cardBoxShadow, ), child: Container( clipBehavior: Clip.antiAlias, decoration: BoxDecoration( borderRadius: BorderRadius.circular(10), border: isSelected && !isTheChosenOne ? Border.all(color: Colors.deepPurple.shade200, width: 3) : Border.all(color: Colors.transparent, width: 3), ), child: Stack(children: [Container( decoration: BoxDecoration( color: Theme.of(context).cardColor, image: DecorationImage( image: const AssetImage('assets/queen.jpeg'), fit: BoxFit.cover, opacity: isSelected ? 0.4 : 1.0, ),),),if (isSelected && !_isRevealing) Container(alignment: Alignment.center, color: Colors.black.withOpacity(0.6), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(5, (index) => Icon(index < cardData.priority ? Icons.star : Icons.star_border, color: Colors.amber, size: 14,))), const SizedBox(height: 8), Container( padding: const EdgeInsets.symmetric( horizontal: 6, vertical: 2), decoration: BoxDecoration( borderRadius: BorderRadius.circular(4), color: Colors.redAccent.withOpacity(0.8), ), child: Text( "Memory: ${cardData.burstTime}", style: const TextStyle( color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10),),),])),if (_isRevealing && isTheChosenOne) Center( child: Container( width: double.infinity, height: double.infinity, alignment: Alignment.center, padding: const EdgeInsets.all(8.0), color: Colors.deepPurple.shade400.withOpacity(0.95), child: Text( cardData.fortuneText, textAlign: TextAlign.center, style: const TextStyle( color: Colors.white, fontWeight: FontWeight.bold),),),),]))));
  }

  @override
  Widget build(BuildContext context) {
    // ... (no changes in build)
    final double memoryFraction = _currentMemoryUsage / _maxMemory;
    final Color memoryBarColor = Color.lerp(Colors.green, Colors.red, memoryFraction)!;
    return Scaffold(
      appBar: AppBar( title: Text( "Oracle Mode", style: GoogleFonts.cinzelDecorative(),), centerTitle: true, backgroundColor: Colors.transparent, elevation: 0, ),
      extendBodyBehindAppBar: true,
      body: Container(decoration: const BoxDecoration( image: DecorationImage( image: AssetImage("assets/background.png"), fit: BoxFit.cover, opacity: 0.2, ),),
        child: SafeArea(child: SingleChildScrollView(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
          const SizedBox(height: 20),
          SegmentedButton<SchedulingAlgorithm>(segments: const <ButtonSegment<SchedulingAlgorithm>>[ButtonSegment(value: SchedulingAlgorithm.Priority, label: Text('Priority')),ButtonSegment(value: SchedulingAlgorithm.FCFS, label: Text('FCFS')),ButtonSegment(value: SchedulingAlgorithm.SJF, label: Text('SJF')),ButtonSegment(value: SchedulingAlgorithm.RR, label: Text('RR')),],selected: {_selectedAlgorithm}, onSelectionChanged: (newSelection) { if (!_isRevealing) { setState(() { _selectedAlgorithm = newSelection.first; });}}),
          const SizedBox(height: 10),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 10.0), child: Column(children: [Text("Oracle's Memory: $_currentMemoryUsage / $_maxMemory", style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),),const SizedBox(height: 4),LinearProgressIndicator(value: memoryFraction, backgroundColor: Colors.grey.shade800, color: memoryBarColor, minHeight: 6, borderRadius: BorderRadius.circular(3),),])),
          Container(padding: const EdgeInsets.symmetric(horizontal: 16.0), constraints: const BoxConstraints(maxWidth: 500), child: Wrap(spacing: 16, runSpacing: 16, alignment: WrapAlignment.center, children: _allCards.map((card) => SizedBox(width: 90, height: 135, child: _buildCard(card))).toList(),),),
          const SizedBox(height: 25),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0), child: Column(children: [Container(height: 80, width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(border: Border.all(color: Colors.deepPurple.shade300), borderRadius: BorderRadius.circular(10), color: Colors.black.withOpacity(0.3)), child: Center( child: AnimatedSwitcher( duration: const Duration(milliseconds: 500), child: Text( _fortuneToDisplay, key: ValueKey<String>(_fortuneToDisplay), textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.white), ),),),), const SizedBox(height: 10), AnimatedSwitcher(duration: const Duration(milliseconds: 500), child: _schedulerInsight.isEmpty ? const SizedBox.shrink() : Container( key: ValueKey(_schedulerInsight), width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration( border: Border.all( color: Colors.amber.shade200.withOpacity(0.5)), borderRadius: BorderRadius.circular(10), color: Colors.black.withOpacity(0.4)), child: Text( _schedulerInsight, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.amber.shade200),),),)])),
          const SizedBox(height: 25),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [ElevatedButton.icon(icon: const Icon(Icons.refresh), label: const Text('Reset'), style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade700, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)), onPressed: _resetGame,),ElevatedButton.icon( icon: const Icon(Icons.star_border_purple500_sharp), label: Text(_getRevealButtonLabel()), style: ElevatedButton.styleFrom( padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), foregroundColor: Colors.black, backgroundColor: Colors.amber.shade400, shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(30)), elevation: 8,), onPressed: _isRevealing && _selectedAlgorithm != SchedulingAlgorithm.RR ? null : _revealFortune,),]),
          const SizedBox(height: 20),
        ],),),),
      ),
    );
  }
}

// =========================================================================
// PAGE 4: DuelPage (The 2-Player Game)
// =========================================================================

class DuelPage extends StatefulWidget {
  const DuelPage({super.key});
  @override
  State<DuelPage> createState() => _DuelPageState();
}

class _DuelPageState extends State<DuelPage> {
  late List<FortuneCardData> _allCards;
  FortuneCardData? _player1Card;
  FortuneCardData? _player2Card;
  int _player1Priority = 0;
  int _player2Priority = 0;
  Player _currentPlayer = Player.one;
  DuelAlgorithm _selectedAlgorithm = DuelAlgorithm.SJF;
  bool _isDuelOver = false;
  String _duelResult = "A new duel begins!";
  String _turnPrompt = "Player 1, CHOOSE YOUR DESTINY!";
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() { super.initState(); _initializeCards(); }

  void _initializeCards() {
    _allCards = [
      FortuneCardData(id: 1, fortuneText: "A new opportunity will soon appear."),
      FortuneCardData(id: 2, fortuneText: "Patience is your key to success."),
      FortuneCardData(id: 3, fortuneText: "You will travel to many exotic places."),
      FortuneCardData(id: 4, fortuneText: "A thrilling time is in your future."),
      FortuneCardData(id: 5, fortuneText: "Your kindness leads to great things."),
      FortuneCardData(id: 6, fortuneText: "Believe."),
      FortuneCardData(id: 7, fortuneText: "Good news will come to you."),
      FortuneCardData(id: 8, fortuneText: "Try something new."),
    ];
    _allCards.shuffle(Random());
  }

  Future<void> _playTapSound() async => await _audioPlayer.play(AssetSource('audio.wav'));

  void _onCardTapped(FortuneCardData card) async {
    if (_isDuelOver || card.isSelected) return;
    await _playTapSound();

    if (_selectedAlgorithm == DuelAlgorithm.Priority) {
      final int? chosenPriority = await showDialog<int>(context: context, builder: (context) => _PrioritySelectionDialog());
      if (chosenPriority == null) return;
      if (_currentPlayer == Player.one) {_player1Priority = chosenPriority;} else {_player2Priority = chosenPriority;}
    }

    setState(() {
      card.isSelected = true;
      if (_currentPlayer == Player.one) {
        _player1Card = card; _currentPlayer = Player.two; _turnPrompt = "Player 2, MAKE YOUR CHOICE!";
      } else {
        _player2Card = card; _turnPrompt = "Both champions are chosen. Time to duel!";
      }
    });
  }

  void _resolveDuel() {
    if (_player1Card == null || _player2Card == null || _isDuelOver) return;
    String resultText = "";
    bool p1Wins = false;

    switch(_selectedAlgorithm) {
      case DuelAlgorithm.SJF:
        if (_player1Card!.burstTime < _player2Card!.burstTime) { resultText = "Player 1 Wins!\nShorter fortune (Memory: ${_player1Card!.burstTime} vs ${_player2Card!.burstTime})."; p1Wins = true; }
        else if (_player2Card!.burstTime < _player1Card!.burstTime) { resultText = "Player 2 Wins!\nShorter fortune (Memory: ${_player2Card!.burstTime} vs ${_player1Card!.burstTime})."; }
        else { resultText = "A Draw! Equal length. Player 1 wins tie."; p1Wins = true; }
        break;
      case DuelAlgorithm.Priority:
        if (_player1Priority > _player2Priority) { resultText = "Player 1 Wins!\nHigher will (Priority: $_player1Priority vs $_player2Priority)."; p1Wins = true; }
        else if (_player2Priority > _player1Priority) { resultText = "Player 2 Wins!\nHigher will (Priority: $_player2Priority vs $_player1Priority)."; }
        else { resultText = "A Draw! Equal will. Player 1 wins tie."; p1Wins = true; }
        break;
    }
    setState(() {
      _isDuelOver = true; _duelResult = resultText;
      if (p1Wins) { _player2Card?.priority = -1; }
      else { _player1Card?.priority = -1; }
    });
  }

  void _resetDuel() {
    setState(() {
      for (var c in _allCards) { c.isSelected = false; c.priority = 0; }
      _player1Card = null; _player2Card = null;
      _player1Priority = 0; _player2Priority = 0;
      _currentPlayer = Player.one; _isDuelOver = false;
      _duelResult = "A new duel begins!";
      _turnPrompt = "Player 1, CHOOSE YOUR DESTINY!";
      _allCards.shuffle(Random());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Duel of Destinies", style: GoogleFonts.cinzelDecorative(),),centerTitle: true,backgroundColor: Colors.transparent,elevation: 0,),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(image: DecorationImage(image: AssetImage("assets/background.png"),fit: BoxFit.cover,opacity: 0.2,),),
        child: SafeArea(child: Column(children: [
          Padding(padding: const EdgeInsets.all(8.0), child: Text(_turnPrompt, style: TextStyle(color: _currentPlayer == Player.one ? Colors.lightBlue.shade200 : Colors.red.shade200, fontSize: 18, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold))),
          SegmentedButton<DuelAlgorithm>(segments: const [ButtonSegment(value: DuelAlgorithm.SJF, label: Text('SJF Duel')),ButtonSegment(value: DuelAlgorithm.Priority, label: Text('Priority Duel'))],selected: {_selectedAlgorithm}, onSelectionChanged: (s) {if (_player1Card == null) { setState(() { _selectedAlgorithm = s.first; });}}),
          Expanded(flex: 3, child: Row(children: [_buildPlayerArea(Player.one, _player1Card),_buildPlayerArea(Player.two, _player2Card)],)),
          Padding(padding: const EdgeInsets.symmetric(vertical: 8.0), child: Text("Shared Pool of Fortunes", style: TextStyle(color: Colors.grey.shade400))),
          Expanded(flex: 4, child: Container(padding: const EdgeInsets.symmetric(horizontal: 16.0), child: GridView.builder(gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,crossAxisSpacing: 10,mainAxisSpacing: 10,childAspectRatio: 0.75),itemCount: _allCards.length,itemBuilder: (context, index) {final card = _allCards[index];return Opacity(opacity: card.isSelected ? 0.4 : 1.0,child: _buildGridCard(card));}))),
          Container(padding: const EdgeInsets.all(12), child: Text(_duelResult, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: _isDuelOver ? Colors.amber.shade200 : Colors.white, fontWeight: FontWeight.bold)),),
          Padding(padding: const EdgeInsets.fromLTRB(8, 0, 8, 16), child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [ElevatedButton.icon(icon: const Icon(Icons.refresh),label: const Text('New Duel'),onPressed: _resetDuel, style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade700)),ElevatedButton.icon(icon: const Icon(Icons.gavel_rounded), label: const Text('DUEL!'), style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent.shade400, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)), onPressed: (_player1Card != null && _player2Card != null && !_isDuelOver) ? _resolveDuel : null)])),
        ])),
      ),
    );
  }

  Widget _buildGridCard(FortuneCardData card) { return GestureDetector(onTap: () => _onCardTapped(card), child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), image: const DecorationImage(image: AssetImage('assets/queen.jpeg'),fit: BoxFit.cover,),border: Border.all(color: Colors.deepPurple.shade900)))); }

  Widget _buildPlayerArea(Player player, FortuneCardData? card) {
    final bool isWinner = _isDuelOver && card != null && card.priority != -1;
    final Color borderColor = player == Player.one ? Colors.lightBlue.shade300 : Colors.red.shade300;
    return Expanded(child: Container(margin: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), borderRadius: BorderRadius.circular(10), border: Border.all(color: player == _currentPlayer && !_isDuelOver ? Colors.amber.shade200 : Colors.grey.shade800, width: player == _currentPlayer && !_isDuelOver ? 3 : 1), boxShadow: [ if(isWinner) BoxShadow(color: borderColor, blurRadius: 20, spreadRadius: 4) ],), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(player == Player.one ? "Player 1" : "Player 2", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: borderColor)),
      const SizedBox(height: 10),
      Expanded(child: card == null ? const Icon(Icons.question_mark_rounded, size: 50, color: Colors.white54) : Container(margin: const EdgeInsets.all(8), padding: const EdgeInsets.all(8), decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), image: const DecorationImage(image: AssetImage('assets/queen.jpeg'), fit: BoxFit.cover)),
          child: _isDuelOver ? Container(color: Colors.black.withOpacity(0.8),child: Center(child: Text(card.fortuneText, textAlign: TextAlign.center,style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)))) : null)
      )])));
  }
}

// --- Helper Widgets ---

class _PrioritySelectionDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF1E1E1E),
      title: Text('Set Fortune Priority', style: GoogleFonts.cinzelDecorative(color: Colors.amber.shade200)),
      content: Text('How important is this fortune to you?', style: TextStyle(color: Colors.white.withOpacity(0.8))),
      actionsAlignment: MainAxisAlignment.center,
      actions: <Widget>[Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(4, (index) {final priority = index + 1; return IconButton(icon: Icon(Icons.star, size: 36, color: Colors.grey.shade600), selectedIcon: const Icon(Icons.star, size: 36, color: Colors.amber), isSelected: false, onPressed: () {Navigator.of(context).pop(priority);},);}),)],);
  }
}