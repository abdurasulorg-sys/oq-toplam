
import 'package:flutter/material.dart';

void main() {
  runApp(const OqToplam());
}

const blue = Color(0xFF2878F0);
const navy = Color(0xFF163768);
const bg = Color(0xFFF5F7FC);

class OqToplam extends StatelessWidget {
  const OqToplam({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OQ TO‘PLAM',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: bg,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int page = 0;

  final pages = const [
    Dashboard(),
    TopicsPage(),
    ResultsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: page, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: page,
        onDestinationSelected: (i) => setState(() => page = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Bosh sahifa',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Mavzular',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart),
            label: 'Natijalar',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: blue,
                child: Icon(Icons.calculate, color: Colors.white),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'OQ TO‘PLAM',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),
                  Text('Matematika test platformasi'),
                ],
              ),
              const Spacer(),
              const Icon(Icons.notifications_none, size: 28),
            ],
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue],
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bilim sari\nbirinchi qadam!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Matematika bilimlaringizni sinab ko‘ring.',
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 15),
                Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Icons.auto_graph,
                    color: Colors.white,
                    size: 55,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'O‘quv markazi',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: const [
              Expanded(
                child: StatCard(
                  icon: Icons.menu_book,
                  title: 'Mavzular',
                  subtitle: '6 ta bo‘lim',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  icon: Icons.emoji_events,
                  title: 'Natijalar',
                  subtitle: 'Test tarixi',
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          const Text(
            'Boshlashga tayyormisiz?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: blue,
              padding: const EdgeInsets.all(17),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TopicsPage(),
                ),
              );
            },
            icon: const Icon(Icons.play_arrow),
            label: const Text('Testni boshlash'),
          ),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: blue, size: 32),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(subtitle, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

const topics = [
  'Boshlang‘ich tushunchalar. Hisoblashga oid misollar',
  'Bo‘linish belgilari',
  'Qoldiqli bo‘lish',
  'Umumiy bo‘luvchi va umumiy karrali. EKUB va EKUK',
  'Oxirgi raqam',
  'Butun sonlar',
];

class TopicsPage extends StatelessWidget {
  const TopicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Matematika mavzulari')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: topics.length,
        itemBuilder: (context, i) {
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFEAF2FF),
                child: Text('${i + 1}', style: const TextStyle(color: blue)),
              ),
              title: Text(
                topics[i],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Testni boshlash'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 17),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizPage(topic: topics[i]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  final String topic;

  const QuizPage({super.key, required this.topic});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int question = 0;
  int? answer;
  int score = 0;
  bool finished = false;

  final questions = const [
    ['2 + 3 = ?', ['4', '5', '6', '7'], 1],
    ['10 - 4 = ?', ['5', '6', '7', '8'], 1],
    ['6 × 3 = ?', ['18', '16', '20', '15'], 0],
    ['20 ÷ 4 = ?', ['4', '6', '5', '8'], 2],
    ['7 + 8 = ?', ['14', '15', '16', '17'], 1],
  ];

  void next() {
    if (answer == null) return;

    if (answer == questions[question][2]) score++;

    if (question == questions.length - 1) {
      setState(() => finished = true);
    } else {
      setState(() {
        question++;
        answer = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Natija')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, color: Colors.orange, size: 85),
              const Text(
                'Test yakunlandi!',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              Text(
                '$score / ${questions.length}',
                style: const TextStyle(
                  fontSize: 40,
                  color: blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Orqaga'),
              ),
            ],
          ),
        ),
      );
    }

    final q = questions[question];

    return Scaffold(
      appBar: AppBar(title: const Text('Test ishlash')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.topic, style: const TextStyle(color: navy)),
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: (question + 1) / questions.length,
              minHeight: 8,
              color: blue,
            ),
            const SizedBox(height: 20),
            Text('Savol ${question + 1}/${questions.length}'),
            const SizedBox(height: 15),
            Text(
              q[0] as String,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ...List.generate(4, (i) {
              final options = q[1] as List<String>;
              return Card(
                color: answer == i ? const Color(0xFFEAF2FF) : Colors.white,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: answer == i ? blue : bg,
                    child: Text(
                      String.fromCharCode(65 + i),
                      style: TextStyle(
                        color: answer == i ? Colors.white : navy,
                      ),
                    ),
                  ),
                  title: Text(options[i]),
                  onTap: () => setState(() => answer = i),
                ),
              );
            }),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: answer == null ? null : next,
                child: Text(
                  question == questions.length - 1
                      ? 'Yakunlash'
                      : 'Keyingi savol',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultsPage extends StatelessWidget {
  const ResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Natijalar',
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 45,
            backgroundColor: Color(0xFFEAF2FF),
            child: Icon(Icons.person, size: 50, color: blue),
          ),
          SizedBox(height: 15),
          Text(
            'Foydalanuvchi',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          Text('OQ TO‘PLAM o‘quvchisi'),
        ],
      ),
    );
  }
}
