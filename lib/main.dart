import 'package:flutter/material.dart';
import 'data/ijambo_ryanje_data.dart';

void main() {
  runApp(const IjamboRyanjeApp());
}

class IjamboRyanjeRequest {
  final String type;
  final String support;
  final String note;

  const IjamboRyanjeRequest({
    required this.type,
    required this.support,
    required this.note,
  });
}

class IjamboRyanjeApp extends StatefulWidget {
  const IjamboRyanjeApp({super.key});

  @override
  State<IjamboRyanjeApp> createState() => _IjamboRyanjeAppState();
}

class _IjamboRyanjeAppState extends State<IjamboRyanjeApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<IjamboRyanjeRequest> _requests = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ijambo Ryanje',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          primary: const Color(0xFF00695C),
          secondary: const Color(0xFF6A1B9A),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F7F6),
      ),
      home: !_entered
          ? IjamboRyanjeWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : IjamboRyanjeMainShell(
              isKirundi: _isKirundi,
              requests: _requests,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddRequest: (type, support, note) {
                setState(() {
                  _requests.insert(
                    0,
                    IjamboRyanjeRequest(
                      type: type,
                      support: support,
                      note: note,
                    ),
                  );
                });
              },
              onQuickExit: () => setState(() => _entered = false),
            ),
    );
  }
}

class IjamboRyanjeWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const IjamboRyanjeWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF004D40), Color(0xFF6A1B9A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'IJAMBO RYANJE',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Ubuzima bwanje, uburenganzira bwanje, ijambo ryanje : twubake imiryango irangwa n’icubahiro n’ubwigenge. »'
                        : '« Ma vie, mes droits, ma voix : construisons des familles fondées sur le respect et l’égalité. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Kumenya uburenganzira, gusaba ubufasha mu ibanga, kuringaniza ijambo mu muryango no kwikukira mu butunzi.'
                        : 'Prévention des violences, demande d’aide confidentielle, égalité familiale et autonomisation économique.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.verified_user),
                label: Text(
                  rn ? 'INJIRA' : 'COMMENCER',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IjamboRyanjeMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<IjamboRyanjeRequest> requests;
  final ValueChanged<bool> onLanguageChanged;
  final void Function(String type, String support, String note) onAddRequest;
  final VoidCallback onQuickExit;

  const IjamboRyanjeMainShell({
    super.key,
    required this.isKirundi,
    required this.requests,
    required this.onLanguageChanged,
    required this.onAddRequest,
    required this.onQuickExit,
  });

  @override
  State<IjamboRyanjeMainShell> createState() => _IjamboRyanjeMainShellState();
}

class _IjamboRyanjeMainShellState extends State<IjamboRyanjeMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      IjamboRyanjeRightsScreen(isKirundi: rn),
      IjamboRyanjeHelpScreen(
        isKirundi: rn,
        requests: widget.requests,
        onAddRequest: widget.onAddRequest,
      ),
      IjamboRyanjeServicesScreen(isKirundi: rn),
      IjamboRyanjeQuizScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        title: const Text('Ijambo Ryanje', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: rn ? 'Sohoka vuba' : 'Sortie rapide',
            icon: const Icon(Icons.exit_to_app),
            onPressed: widget.onQuickExit,
          ),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF00695C), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Uburenganzira' : 'Droits',
          ),
          NavigationDestination(
            icon: const Icon(Icons.support_outlined),
            selectedIcon: const Icon(Icons.support),
            label: rn ? 'Ubufasha' : 'Aide',
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_hospital_outlined),
            selectedIcon: const Icon(Icons.local_hospital),
            label: rn ? 'Ibigo' : 'Services',
          ),
          NavigationDestination(
            icon: const Icon(Icons.quiz_outlined),
            selectedIcon: const Icon(Icons.quiz),
            label: rn ? 'Ibibazo' : 'Quiz',
          ),
        ],
      ),
    );
  }
}

class IjamboRyanjeRightsScreen extends StatelessWidget {
  final bool isKirundi;
  const IjamboRyanjeRightsScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ijamboRyanjeTopics.length,
      itemBuilder: (context, i) {
        final t = ijamboRyanjeTopics[i];
        final pts = rn ? t.pointsRn : t.pointsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(t.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? t.titleRn : t.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: pts
                      .map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class IjamboRyanjeHelpScreen extends StatefulWidget {
  final bool isKirundi;
  final List<IjamboRyanjeRequest> requests;
  final void Function(String type, String support, String note) onAddRequest;

  const IjamboRyanjeHelpScreen({
    super.key,
    required this.isKirundi,
    required this.requests,
    required this.onAddRequest,
  });

  @override
  State<IjamboRyanjeHelpScreen> createState() => _IjamboRyanjeHelpScreenState();
}

class _IjamboRyanjeHelpScreenState extends State<IjamboRyanjeHelpScreen> {
  int _typeIdx = 0;
  int _supportIdx = 0;
  final _noteCtrl = TextEditingController();

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final types = rn
        ? ['Ubufasha ku buhohoteri', 'Itermabwoba', 'Ubutunzi', 'Amakuru gusa']
        : ['Violence subie', 'Menaces / intimidation', 'Violence économique', 'Demande d’information'];
    final supports = rn
        ? ['Ikigo c’amagara', 'Umuhanuzi mu mategeko', 'Ikigo co gukingira', 'Umuhanuzi mu mutwe']
        : ['Centre de santé', 'Service juridique', 'Protection des femmes', 'Soutien psychosocial'];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFFFF8E1),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn
                  ? 'Iyi fomu ibika gusaba ubufasha mu ibanga kuri terefone yawe gusa (mode démo). Ntihita irungika ubutumwa.'
                  : 'Cette demande est enregistrée localement en mode démo confidentiel. Aucun message n’est envoyé automatiquement.',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFFE65100), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<int>(
          value: _typeIdx,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’ubufasha' : 'Nature de la demande',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: List.generate(types.length, (i) => DropdownMenuItem(value: i, child: Text(types[i]))),
          onChanged: (v) {
            if (v != null) setState(() => _typeIdx = v);
          },
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<int>(
          value: _supportIdx,
          decoration: InputDecoration(
            labelText: rn ? 'Aho wifuza gufashirizwa' : 'Orientation souhaitée',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: List.generate(supports.length, (i) => DropdownMenuItem(value: i, child: Text(supports[i]))),
          onChanged: (v) {
            if (v != null) setState(() => _supportIdx = v);
          },
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _noteCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: rn ? 'Icipfuzo cawe (si ngombwa)' : 'Note facultative',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6A1B9A),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.lock_outline),
          label: Text(rn ? 'BIKA MU IBANGA' : 'ENREGISTRER LA DEMANDE'),
          onPressed: () {
            widget.onAddRequest(
              types[_typeIdx],
              supports[_supportIdx],
              _noteCtrl.text.trim(),
            );
            _noteCtrl.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  rn ? 'Gusaba ubufasha kwabitswe (hors-ligne).' : 'Demande enregistrée localement (mode démo).',
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 14),
        ...widget.requests.map((r) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.verified_user, color: Color(0xFF6A1B9A)),
                title: Text(r.type, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text(r.note.isEmpty ? r.support : '${r.support}\n${r.note}'),
              ),
            )),
      ],
    );
  }
}

class IjamboRyanjeServicesScreen extends StatelessWidget {
  final bool isKirundi;
  const IjamboRyanjeServicesScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'IBIGO VYIZEWE VY’UBUFASHA (DEMO)' : 'STRUCTURES D’AIDE VÉRIFIÉES (DÉMO)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF004D40)),
        ),
        const SizedBox(height: 10),
        ...ijamboRyanjeServices.map((s) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE0F2F1),
                  child: Icon(Icons.local_hospital, color: Color(0xFF00695C)),
                ),
                title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${rn ? s.typeRn : s.typeFr}\n📍 ${s.location} · ${s.hours}'),
                isThreeLine: true,
              ),
            )),
      ],
    );
  }
}

class IjamboRyanjeQuizScreen extends StatelessWidget {
  final bool isKirundi;
  const IjamboRyanjeQuizScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ijamboRyanjeQuiz.length,
      itemBuilder: (context, i) {
        final q = ijamboRyanjeQuiz[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ExpansionTile(
            title: Text(rn ? q.questionRn : q.questionFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Text(rn ? q.answerRn : q.answerFr, style: const TextStyle(fontSize: 13.5, height: 1.35)),
              ),
            ],
          ),
        );
      },
    );
  }
}
