import 'package:flutter/material.dart';

void main() {
  runApp(const NoorApp());
}

const Color green = Color(0xFF075B43);
const Color gold = Color(0xFFD8B45A);

class NoorApp extends StatelessWidget {
  const NoorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'نور القرآن',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: green,
          primary: green,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F7F1),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainPage(),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int tab = 0;

  final pages = const [
    HomePage(),
    QuranPage(),
    RecitersPage(),
    MorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: green,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'نور القرآن',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) {
          setState(() => tab = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book),
            label: 'القرآن',
          ),
          NavigationDestination(
            icon: Icon(Icons.headphones),
            label: 'القراء',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view),
            label: 'المزيد',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [green, Color(0xFF108466)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            children: [
              Icon(
                Icons.nightlight_round,
                color: gold,
                size: 55,
              ),
              SizedBox(height: 12),
              Text(
                'نور القرآن',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'نور يضيء القلوب',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const PrayerCard(),
        const SizedBox(height: 20),
        const Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  'صدقة جارية',
                  style: TextStyle(
                    color: green,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'إهداء إلى روح المرحوم\n'
                  'خميس عاشور الجنابي\n\n'
                  'اللهم اغفر له وارحمه، '
                  'واجعل هذا العمل في ميزان حسناته.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, height: 1.8),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class PrayerCard extends StatelessWidget {
  const PrayerCard({super.key});

  @override
  Widget build(BuildContext context) {
    const prayers = [
      'الفجر',
      'الشروق',
      'الظهر',
      'العصر',
      'المغرب',
      'العشاء',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Text(
              'مواقيت الصلاة',
              style: TextStyle(
                color: green,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(),
            ...prayers.map(
              (p) => ListTile(
                leading: const Icon(
                  Icons.access_time,
                  color: green,
                ),
                title: Text(p),
                trailing: const Text('--:--'),
              ),
            ),
            const Text(
              'سيتم ربط المواقيت بالموقع الجغرافي.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

const List<String> surahs = [
  'الفاتحة','البقرة','آل عمران','النساء','المائدة',
  'الأنعام','الأعراف','الأنفال','التوبة','يونس',
  'هود','يوسف','الرعد','إبراهيم','الحجر',
  'النحل','الإسراء','الكهف','مريم','طه',
  'الأنبياء','الحج','المؤمنون','النور','الفرقان',
  'الشعراء','النمل','القصص','العنكبوت','الروم',
  'لقمان','السجدة','الأحزاب','سبأ','فاطر',
  'يس','الصافات','ص','الزمر','غافر',
  'فصلت','الشورى','الزخرف','الدخان','الجاثية',
  'الأحقاف','محمد','الفتح','الحجرات','ق',
  'الذاريات','الطور','النجم','القمر','الرحمن',
  'الواقعة','الحديد','المجادلة','الحشر','الممتحنة',
  'الصف','الجمعة','المنافقون','التغابن','الطلاق',
  'التحريم','الملك','القلم','الحاقة','المعارج',
  'نوح','الجن','المزمل','المدثر','القيامة',
  'الإنسان','المرسلات','النبأ','النازعات','عبس',
  'التكوير','الانفطار','المطففين','الانشقاق','البروج',
  'الطارق','الأعلى','الغاشية','الفجر','البلد',
  'الشمس','الليل','الضحى','الشرح','التين',
  'العلق','القدر','البينة','الزلزلة','العاديات',
  'القارعة','التكاثر','العصر','الهمزة','الفيل',
  'قريش','الماعون','الكوثر','الكافرون','النصر',
  'المسد','الإخلاص','الفلق','الناس'
];

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const Padding(
          padding: EdgeInsets.all(15),
          child: Text(
            'القرآن الكريم',
            style: TextStyle(
              fontSize: 25,
              color: green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...List.generate(
          114,
          (i) => Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: green,
                foregroundColor: Colors.white,
                child: Text('${i + 1}'),
              ),
              title: Text(
                surahs[i],
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(
                Icons.menu_book,
                color: green,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SurahPage(
                      name: surahs[i],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class SurahPage extends StatelessWidget {
  final String name;

  const SurahPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: green,
        foregroundColor: Colors.white,
        title: Text(name),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Text(
            'سيتم ربط نص القرآن الكريم المعتمد '
            'بالسورة هنا في المرحلة القادمة.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 21, height: 2),
          ),
        ),
      ),
    );
  }
}

class RecitersPage extends StatelessWidget {
  const RecitersPage({super.key});

  static const reciters = [
    'الشيخ ناصر القطامي',
    'الشيخ مشاري العفاسي',
    'الشيخ ماهر المعيقلي',
    'الشيخ ياسر الدوسري',
    'الشيخ عبد الباسط عبد الصمد',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        const Text(
          'قراء القرآن الكريم',
          style: TextStyle(
            fontSize: 24,
            color: green,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        ...reciters.map(
          (name) => Card(
            child: ListTile(
              leading: const Icon(
                Icons.headphones,
                color: green,
                size: 30,
              ),
              title: Text(name),
              trailing: const Icon(Icons.play_circle_outline),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'سيتم تفعيل التلاوات الصوتية في المرحلة القادمة.',
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      'أذكار الصباح والمساء',
      'الأدعية',
      'المسبحة الإلكترونية',
      'اتجاه القبلة',
      'إعدادات التطبيق',
    ];

    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        const Text(
          'الأقسام الإسلامية',
          style: TextStyle(
            fontSize: 24,
            color: green,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        ...items.map(
          (name) => Card(
            child: ListTile(
              leading: const Icon(
                Icons.mosque,
                color: green,
              ),
              title: Text(name),
              trailing: const Icon(Icons.chevron_left),
            ),
          ),
        ),
      ],
    );
  }
}
