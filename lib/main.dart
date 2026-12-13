import 'package:flutter/material.dart';

void main() {
  runApp(const StudyAnalyticsApp());
}

class StudyAnalyticsApp extends StatelessWidget {
  const StudyAnalyticsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Analytics',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3F51B5)),
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: RootGate(),
      ),
    );
  }
}

class StudentProfile {
  final String name;
  final String stage;
  final String subOption;
  final String track;
  final bool hasQudurat;
  final bool hasTahsili;
  final bool hasStep;

  StudentProfile({
    required this.name,
    required this.stage,
    required this.subOption,
    this.track = '',
    this.hasQudurat = false,
    this.hasTahsili = false,
    this.hasStep = false,
  });

  List<String> get subjects {
    final list = <String>[];
    if (stage == 'ابتدائي') {
      list.addAll([
        'القرآن الكريم والدراسات الإسلامية',
        'لغتي الجميلة',
        'الرياضيات',
        'العلوم',
        'اللغة الإنجليزية',
        'الدراسات الاجتماعية',
      ]);
    } else if (stage == 'متوسط') {
      list.addAll([
        'الدراسات الإسلامية',
        'لغتي الخالدة',
        'الرياضيات',
        'العلوم',
        'اللغة الإنجليزية',
        'الدراسات الاجتماعية',
        'المهارات الرقمية',
      ]);
    } else if (stage == 'ثانوي') {
      if (track == 'الشرعي') {
        list.addAll([
          'التوحيد والفقه',
          'الكفايات اللغوية',
          'الرياضيات العامة',
          'التاريخ والجغرافيا',
          'اللغة الإنجليزية',
          'المهارات الرقمية',
        ]);
      } else {
        list.addAll([
          'الرياضيات',
          'الفيزياء',
          'الكيمياء',
          'الأحياء',
          'علم الأرض والفضاء',
          'اللغة الإنجليزية',
          'الكفايات اللغوية',
        ]);
      }
    } else if (stage == 'جامعي') {
      if (track == 'علمي وصحي') {
        list.addAll([
          'مقررات التخصص الأساسية',
          'التفاضل والتكامل / الإحصاء',
          'العلوم الأساسية',
          'المصطلحات الإنجليزية',
          'مهارات البحث العلمي',
        ]);
      } else {
        list.addAll([
          'مقررات التخصص النظرية',
          'مناهج البحث العلمي',
          'مهارات الاتصال والكتابة',
          'اللغة الإنجليزية',
          'التدريب الميداني',
        ]);
      }
    }

    if (hasQudurat) list.add('اختبار القدرات العامة (كمي ولفظي)');
    if (hasTahsili) list.add('الاختبار التحصيلي');
    if (hasStep) list.add('اختبار كفايات اللغة الإنجليزية (STEP)');
    return list;
  }
}

class RootGate extends StatefulWidget {
  const RootGate({super.key});

  @override
  State<RootGate> createState() => _RootGateState();
}

class _RootGateState extends State<RootGate> {
  StudentProfile? _profile;

  @override
  Widget build(BuildContext context) {
    if (_profile == null) {
      return OnboardingScreen(
        onComplete: (profile) {
          setState(() => _profile = profile);
        },
      );
    }
    return MainDashboardShell(
      profile: _profile!,
      onResetProfile: () => setState(() => _profile = null),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  final ValueChanged<StudentProfile> onComplete;
  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _nameController = TextEditingController();
  String _selectedStage = 'ثانوي';
  String _selectedSub = 'ثالث ثانوي';
  String _selectedTrack = 'علمي / عام';
  bool _qudurat = true;
  bool _tahsili = true;
  bool _step = false;

  final _stageOptions = {
    'ابتدائي': [
      'أول ابتدائي',
      'ثاني ابتدائي',
      'ثالث ابتدائي',
      'رابع ابتدائي',
      'خامس ابتدائي',
      'سادس ابتدائي',
    ],
    'متوسط': ['أول متوسط', 'ثاني متوسط', 'ثالث متوسط'],
    'ثانوي': ['أول ثانوي', 'ثاني ثانوي', 'ثالث ثانوي'],
    'جامعي': [
      'الطب والعلوم الصحية',
      'الهندسة والحاسب',
      'العلوم الطبيعية',
      'الشريعة والدراسات الإسلامية',
      'إدارة الأعمال والقانون',
      'الآداب واللغات',
    ],
  };

  void _onStageChanged(String newStage) {
    setState(() {
      _selectedStage = newStage;
      _selectedSub = _stageOptions[newStage]!.first;
      if (newStage == 'ثانوي') {
        _selectedTrack = 'علمي / عام';
        _qudurat = true;
        _tahsili = true;
      } else if (newStage == 'جامعي') {
        _selectedTrack = 'علمي وصحي';
        _qudurat = false;
        _tahsili = false;
      } else {
        _selectedTrack = '';
        _qudurat = false;
        _tahsili = false;
        _step = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إعداد ملفك الدراسي'),
        centerTitle: true,
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'أهلاً بك في منصتك الدراسية الشاملة',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'حدد بياناتك لنجهز لك المواد والخطة والتقويم المناسب لمسارك.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'الاسم أو اسم المستخدم',
                hintText: 'مثال: عمر الشمري',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '1. اختر المرحلة الدراسية:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _stageOptions.keys.map((stage) {
                final selected = _selectedStage == stage;
                return ChoiceChip(
                  label: Text(stage),
                  selected: selected,
                  onSelected: (_) => _onStageChanged(stage),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            if (_selectedStage == 'ثانوي' || _selectedStage == 'جامعي') ...[
              Text(
                _selectedStage == 'ثانوي'
                    ? '2. اختر المسار:'
                    : '2. اختر المجال الجامعي:',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: (_selectedStage == 'ثانوي'
                        ? ['علمي / عام', 'الشرعي']
                        : ['علمي وصحي', 'أدبي وإداري'])
                    .map(
                      (t) => ChoiceChip(
                        label: Text(t),
                        selected: _selectedTrack == t,
                        onSelected: (_) => setState(() => _selectedTrack = t),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 20),
            ],
            Text(
              _selectedStage == 'جامعي'
                  ? '3. اختر الكلية / التخصص:'
                  : 'اختر الصف الدراسي:',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedSub,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: _stageOptions[_selectedStage]!
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedSub = val);
              },
            ),
            if (_selectedStage == 'ثانوي' || _selectedStage == 'جامعي') ...[
              const SizedBox(height: 20),
              const Text(
                'اختبارات قياس الإضافية:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              CheckboxListTile(
                title: const Text('اختبار القدرات العامة'),
                value: _qudurat,
                onChanged: (v) => setState(() => _qudurat = v ?? false),
              ),
              CheckboxListTile(
                title: const Text('الاختبار التحصيلي'),
                value: _tahsili,
                onChanged: (v) => setState(() => _tahsili = v ?? false),
              ),
              CheckboxListTile(
                title: const Text('اختبار كفايات اللغة الإنجليزية (STEP)'),
                value: _step,
                onChanged: (v) => setState(() => _step = v ?? false),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                final name = _nameController.text.trim().isEmpty
                    ? 'طالب مجتهد'
                    : _nameController.text.trim();
                widget.onComplete(
                  StudentProfile(
                    name: name,
                    stage: _selectedStage,
                    subOption: _selectedSub,
                    track: _selectedTrack,
                    hasQudurat: _qudurat,
                    hasTahsili: _tahsili,
                    hasStep: _step,
                  ),
                );
              },
              icon: const Icon(Icons.check_circle),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Text(
                  'ابدأ رحلتي الدراسية',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainDashboardShell extends StatefulWidget {
  final StudentProfile profile;
  final VoidCallback onResetProfile;
  const MainDashboardShell({
    super.key,
    required this.profile,
    required this.onResetProfile,
  });

  @override
  State<MainDashboardShell> createState() => _MainDashboardShellState();
}

class _MainDashboardShellState extends State<MainDashboardShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(profile: widget.profile, onEditProfile: widget.onResetProfile),
      LessonsTab(profile: widget.profile),
      const QuizzesTab(),
      const MistakesBookTab(),
      const AcademicCalendarTab(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_lesson_outlined),
            selectedIcon: Icon(Icons.play_lesson),
            label: 'الدروس',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'الاختبارات',
          ),
          NavigationDestination(
            icon: Icon(Icons.error_outline),
            selectedIcon: Icon(Icons.error),
            label: 'الأخطاء',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'التقويم',
          ),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final StudentProfile profile;
  final VoidCallback onEditProfile;
  const HomeTab({super.key, required this.profile, required this.onEditProfile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة تحليلات الأداء الدراسي'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'تعديل الملف الدراسي',
            onPressed: onEditProfile,
            icon: const Icon(Icons.manage_accounts),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: const Color(0xFFE8EAF6),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مرحباً، ${profile.name} 👋',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text('المرحلة: ${profile.stage} — ${profile.subOption}'),
                  if (profile.track.isNotEmpty) Text('المسار: ${profile.track}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'موادك ومساراتك المفعّلة:',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...profile.subjects.map(
            (sub) => Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFF3F51B5),
                  child: Icon(Icons.menu_book, color: Colors.white, size: 20),
                ),
                title: Text(
                  sub,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('جاهز للشروحات والاختبارات'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LessonsTab extends StatelessWidget {
  final StudentProfile profile;
  const LessonsTab({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الدروس والشروحات والمصادر'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.video_library, color: Colors.red),
              title: Text('قنوات الشرح والكتب الرسمية'),
              subtitle: Text(
                'سيتم ربط روابط دروس اليوتيوب والكتب لكل مادة في الخطوات القادمة.',
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...profile.subjects.map(
            (sub) => Card(
              child: ListTile(
                title: Text(sub),
                subtitle: const Text('الدروس • الكتب المدرسية • ملخصات'),
                trailing: const Icon(Icons.ondemand_video),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class QuizzesTab extends StatelessWidget {
  const QuizzesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الاختبارات التجريبية'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.quiz, size: 64, color: Color(0xFF3F51B5)),
              SizedBox(height: 16),
              Text(
                'اختبارات الفهم والقياس',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'هنا ستختبر فهمك بعد كل درس، وأي سؤال تخطئ فيه سينتقل تلقائياً إلى دفتر الأخطاء.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MistakesBookTab extends StatelessWidget {
  const MistakesBookTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('دفتر الأخطاء الذكي'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_fix_high, size: 64, color: Colors.orange),
              SizedBox(height: 16),
              Text(
                'دفتر الأخطاء وتوليد الأسئلة البديلة',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'لا أخطاء مسجلة حالياً. عند تسجيل أي خطأ في الاختبارات، سيعرض لك التطبيق أسئلة جديدة بنفس الفكرة وبأرقام مختلفة لإتقانها.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AcademicCalendarTab extends StatefulWidget {
  const AcademicCalendarTab({super.key});

  @override
  State<AcademicCalendarTab> createState() => _AcademicCalendarTabState();
}

class _AcademicCalendarTabState extends State<AcademicCalendarTab> {
  String _calendarMode = 'hijri';

  final _hijriMonths = [
    {
      'num': 1,
      'name': 'صفر',
      'year': 1448,
      'days': 29,
      'startWeekday': 6,
      'startGreg': DateTime(2026, 7, 15),
    },
    {
      'num': 2,
      'name': 'ربيع الأول',
      'year': 1448,
      'days': 30,
      'startWeekday': 5,
      'startGreg': DateTime(2026, 8, 14),
    },
    {
      'num': 3,
      'name': 'ربيع الآخر',
      'year': 1448,
      'days': 29,
      'startWeekday': 0,
      'startGreg': DateTime(2026, 9, 13),
    },
    {
      'num': 4,
      'name': 'جمادى الأولى',
      'year': 1448,
      'days': 30,
      'startWeekday': 1,
      'startGreg': DateTime(2026, 10, 12),
    },
    {
      'num': 5,
      'name': 'جمادى الآخرة',
      'year': 1448,
      'days': 30,
      'startWeekday': 3,
      'startGreg': DateTime(2026, 11, 11),
    },
    {
      'num': 6,
      'name': 'رجب',
      'year': 1448,
      'days': 30,
      'startWeekday': 5,
      'startGreg': DateTime(2026, 12, 11),
    },
    {
      'num': 7,
      'name': 'شعبان',
      'year': 1448,
      'days': 29,
      'startWeekday': 0,
      'startGreg': DateTime(2027, 1, 10),
    },
    {
      'num': 8,
      'name': 'رمضان',
      'year': 1448,
      'days': 30,
      'startWeekday': 1,
      'startGreg': DateTime(2027, 2, 8),
    },
    {
      'num': 9,
      'name': 'شوال',
      'year': 1448,
      'days': 29,
      'startWeekday': 3,
      'startGreg': DateTime(2027, 3, 10),
    },
    {
      'num': 10,
      'name': 'ذو القعدة',
      'year': 1448,
      'days': 29,
      'startWeekday': 4,
      'startGreg': DateTime(2027, 4, 8),
    },
    {
      'num': 11,
      'name': 'ذو الحجة',
      'year': 1448,
      'days': 30,
      'startWeekday': 5,
      'startGreg': DateTime(2027, 5, 7),
    },
    {
      'num': 12,
      'name': 'محرم',
      'year': 1449,
      'days': 30,
      'startWeekday': 0,
      'startGreg': DateTime(2027, 6, 6),
    },
  ];

  final _gregMonths = [
    DateTime(2026, 7, 1),
    DateTime(2026, 8, 1),
    DateTime(2026, 9, 1),
    DateTime(2026, 10, 1),
    DateTime(2026, 11, 1),
    DateTime(2026, 12, 1),
    DateTime(2027, 1, 1),
    DateTime(2027, 2, 1),
    DateTime(2027, 3, 1),
    DateTime(2027, 4, 1),
    DateTime(2027, 5, 1),
    DateTime(2027, 6, 1),
    DateTime(2027, 7, 1),
  ];

  final _arabicGregMonths = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  final DateTime _today = DateTime(2026, 12, 12);

  int _hijriMonthIndex = 5;
  int _gregMonthIndex = 5;
  bool _weekReminderEnabled = true;

  late final PageController _hijriPageController;
  late final PageController _gregPageController;

  late final _academicEvents = [
    {
      'date': DateTime(2026, 8, 9),
      'hijri': '26 صفر 1448 هـ',
      'short': 'بداية مكة والمدينة',
      'full': 'انطلاق الدراسة في مكة المكرمة والمدينة المنورة وجدة والطائف',
      'type': 'school',
    },
    {
      'date': DateTime(2026, 8, 23),
      'hijri': '10 ربيع الأول 1448 هـ',
      'short': 'بداية الفصل الأول',
      'full': 'انطلاق العام الدراسي 1448 هـ في عموم المناطق (الأحد 23/8)',
      'type': 'school',
    },
    {
      'date': DateTime(2026, 9, 6),
      'hijri': '24 ربيع الأول 1448 هـ',
      'short': 'اختبار تشخيصي',
      'full': 'اختبار تشخيصي (الأحد 24 ربيع الأول)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 9, 7),
      'hijri': '25 ربيع الأول 1448 هـ',
      'short': 'اختبار تشخيصي',
      'full': 'اختبار تشخيصي (الإثنين 25 ربيع الأول)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 9, 8),
      'hijri': '26 ربيع الأول 1448 هـ',
      'short': 'اختبار تشخيصي',
      'full': 'اختبار تشخيصي (الثلاثاء 26 ربيع الأول)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 9, 23),
      'hijri': '11 ربيع الآخر 1448 هـ',
      'short': 'اليوم الوطني',
      'full': 'إجازة اليوم الوطني السعودي (الأربعاء 11 ربيع الآخر)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2026, 9, 24),
      'hijri': '12 ربيع الآخر 1448 هـ',
      'short': 'إجازة الوطني',
      'full': 'إجازة اليوم الوطني (الخميس 12 ربيع الآخر)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2026, 10, 25),
      'hijri': '14 جمادى الأولى 1448 هـ',
      'short': 'إجازة مطولة (1)',
      'full': 'الإجازة المطولة الأولى (الأحد 14 جمادى الأولى)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2026, 11, 1),
      'hijri': '21 جمادى الأولى 1448 هـ',
      'short': 'شهرية (1)',
      'full': 'الاختبارات الشهرية الأولى (الأحد 21 جمادى الأولى)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 11, 2),
      'hijri': '22 جمادى الأولى 1448 هـ',
      'short': 'شهرية (1)',
      'full': 'الاختبارات الشهرية الأولى (الإثنين 22 جمادى الأولى)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 11, 3),
      'hijri': '23 جمادى الأولى 1448 هـ',
      'short': 'شهرية (1)',
      'full': 'الاختبارات الشهرية الأولى (الثلاثاء 23 جمادى الأولى)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 11, 4),
      'hijri': '24 جمادى الأولى 1448 هـ',
      'short': 'شهرية (1)',
      'full': 'الاختبارات الشهرية الأولى (الأربعاء 24 جمادى الأولى)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 11, 5),
      'hijri': '25 جمادى الأولى 1448 هـ',
      'short': 'شهرية (1)',
      'full': 'الاختبارات الشهرية الأولى (الخميس 25 جمادى الأولى)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 11, 8),
      'hijri': '28 جمادى الأولى 1448 هـ',
      'short': 'استكمال شهرية',
      'full': 'استكمال الاختبارات الشهرية الأولى (الأحد 28 جمادى الأولى)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 11, 9),
      'hijri': '29 جمادى الأولى 1448 هـ',
      'short': 'استكمال شهرية',
      'full': 'استكمال الاختبارات الشهرية الأولى (الإثنين 29 جمادى الأولى)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 11, 10),
      'hijri': '30 جمادى الأولى 1448 هـ',
      'short': 'اختبار مركزي',
      'full': 'اختبار مركزي (الثلاثاء 30 جمادى الأولى)',
      'type': 'exam',
    },
    ...List.generate(
      9,
      (i) => {
        'date': DateTime(2026, 11, 20 + i),
        'hijri': '${10 + i} جمادى الآخرة 1448 هـ',
        'short': 'إجازة الخريف',
        'full': 'إجازة الخريف (${10 + i} جمادى الآخرة)',
        'type': 'holiday',
      },
    ),
    {
      'date': DateTime(2026, 11, 29),
      'hijri': '19 جمادى الآخرة 1448 هـ',
      'short': 'إجازة مطولة (2)',
      'full': 'الإجازة المطولة الثانية (الأحد 19 جمادى الآخرة)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2026, 11, 30),
      'hijri': '20 جمادى الآخرة 1448 هـ',
      'short': 'عودة الدراسة',
      'full': 'عودة الدراسة بعد إجازة الخريف (الإثنين 20 جمادى الآخرة)',
      'type': 'school',
    },
    {
      'date': DateTime(2026, 12, 6),
      'hijri': '26 جمادى الآخرة 1448 هـ',
      'short': 'شهرية (2)',
      'full': 'الاختبارات الشهرية الثانية (الأحد 26 جمادى الآخرة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 7),
      'hijri': '27 جمادى الآخرة 1448 هـ',
      'short': 'شهرية (2)',
      'full': 'الاختبارات الشهرية الثانية (الإثنين 27 جمادى الآخرة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 8),
      'hijri': '28 جمادى الآخرة 1448 هـ',
      'short': 'شهرية (2)',
      'full': 'الاختبارات الشهرية الثانية (الثلاثاء 28 جمادى الآخرة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 9),
      'hijri': '29 جمادى الآخرة 1448 هـ',
      'short': 'شهرية (2)',
      'full': 'الاختبارات الشهرية الثانية (الأربعاء 29 جمادى الآخرة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 10),
      'hijri': '30 جمادى الآخرة 1448 هـ',
      'short': 'شهرية (2)',
      'full': 'الاختبارات الشهرية الثانية (الخميس 30 جمادى الآخرة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 15),
      'hijri': '5 رجب 1448 هـ',
      'short': 'اختبار معياري',
      'full': 'اختبار معياري (الثلاثاء 5 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 20),
      'hijri': '10 رجب 1448 هـ',
      'short': 'عملية وشفهية',
      'full': 'الاختبارات العملية والشفهية (الأحد 10 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 21),
      'hijri': '11 رجب 1448 هـ',
      'short': 'عملية وشفهية',
      'full': 'الاختبارات العملية والشفهية (الإثنين 11 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 22),
      'hijri': '12 رجب 1448 هـ',
      'short': 'عملية وشفهية',
      'full': 'الاختبارات العملية والشفهية (الثلاثاء 12 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 23),
      'hijri': '13 رجب 1448 هـ',
      'short': 'عملية وشفهية',
      'full': 'الاختبارات العملية والشفهية (الأربعاء 13 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 24),
      'hijri': '14 رجب 1448 هـ',
      'short': 'عملية وشفهية',
      'full': 'الاختبارات العملية والشفهية (الخميس 14 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2026, 12, 29),
      'hijri': '19 رجب 1448 هـ',
      'short': 'اختبار معياري',
      'full': 'اختبار معياري (الثلاثاء 19 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 1, 3),
      'hijri': '24 رجب 1448 هـ',
      'short': 'نهائية (ف1)',
      'full': 'الاختبارات النهائية للفصل الدراسي الأول (الأحد 24 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 1, 4),
      'hijri': '25 رجب 1448 هـ',
      'short': 'نهائية (ف1)',
      'full': 'الاختبارات النهائية للفصل الدراسي الأول (الإثنين 25 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 1, 5),
      'hijri': '26 رجب 1448 هـ',
      'short': 'نهائية (ف1)',
      'full': 'الاختبارات النهائية للفصل الدراسي الأول (الثلاثاء 26 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 1, 6),
      'hijri': '27 رجب 1448 هـ',
      'short': 'نهائية (ف1)',
      'full': 'الاختبارات النهائية للفصل الدراسي الأول (الأربعاء 27 رجب)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 1, 7),
      'hijri': '28 رجب 1448 هـ',
      'short': 'إجازة مطولة (3)',
      'full': 'الإجازة المطولة الثالثة (الخميس 28 رجب)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 1, 8),
      'hijri': '29 رجب 1448 هـ',
      'short': 'منتصف العام',
      'full': 'إجازة منتصف العام الدراسي (الجمعة 29 رجب)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 1, 9),
      'hijri': '30 رجب 1448 هـ',
      'short': 'منتصف العام',
      'full': 'إجازة منتصف العام الدراسي (السبت 30 رجب)',
      'type': 'holiday',
    },
    ...List.generate(
      7,
      (i) => {
        'date': DateTime(2027, 1, 10 + i),
        'hijri': '${1 + i} شعبان 1448 هـ',
        'short': 'منتصف العام',
        'full': 'إجازة منتصف العام الدراسي (${1 + i} شعبان)',
        'type': 'holiday',
      },
    ),
    {
      'date': DateTime(2027, 1, 17),
      'hijri': '8 شعبان 1448 هـ',
      'short': 'بداية الفصل الثاني',
      'full': 'انطلاق الفصل الدراسي الثاني (الأحد 8 شعبان)',
      'type': 'school',
    },
    {
      'date': DateTime(2027, 1, 24),
      'hijri': '15 شعبان 1448 هـ',
      'short': 'اختبار تشخيصي',
      'full': 'اختبار تشخيصي للفصل الثاني (الأحد 15 شعبان)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 1, 25),
      'hijri': '16 شعبان 1448 هـ',
      'short': 'اختبار تشخيصي',
      'full': 'اختبار تشخيصي للفصل الثاني (الإثنين 16 شعبان)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 2, 14),
      'hijri': '7 رمضان 1448 هـ',
      'short': 'شهرية (1) - ف2',
      'full': 'الاختبارات الشهرية الأولى للفصل الثاني (الأحد 7 رمضان)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 2, 15),
      'hijri': '8 رمضان 1448 هـ',
      'short': 'شهرية (1) - ف2',
      'full': 'الاختبارات الشهرية الأولى للفصل الثاني (الإثنين 8 رمضان)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 2, 16),
      'hijri': '9 رمضان 1448 هـ',
      'short': 'شهرية (1) - ف2',
      'full': 'الاختبارات الشهرية الأولى للفصل الثاني (الثلاثاء 9 رمضان)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 2, 17),
      'hijri': '10 رمضان 1448 هـ',
      'short': 'شهرية (1) - ف2',
      'full': 'الاختبارات الشهرية الأولى للفصل الثاني (الأربعاء 10 رمضان)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 2, 18),
      'hijri': '11 رمضان 1448 هـ',
      'short': 'شهرية (1) - ف2',
      'full': 'الاختبارات الشهرية الأولى للفصل الثاني (الخميس 11 رمضان)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 2, 19),
      'hijri': '12 رمضان 1448 هـ',
      'short': 'إجازة التأسيس',
      'full': 'إجازة يوم التأسيس (الجمعة 12 رمضان)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 2, 20),
      'hijri': '13 رمضان 1448 هـ',
      'short': 'إجازة التأسيس',
      'full': 'إجازة يوم التأسيس (السبت 13 رمضان)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 2, 21),
      'hijri': '14 رمضان 1448 هـ',
      'short': 'يوم التأسيس',
      'full': 'يوم التأسيس السعودي (الأحد 14 رمضان)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 2, 22),
      'hijri': '15 رمضان 1448 هـ',
      'short': 'إجازة التأسيس',
      'full': 'إجازة يوم التأسيس (الإثنين 15 رمضان)',
      'type': 'holiday',
    },
    ...List.generate(
      12,
      (i) => {
        'date': DateTime(2027, 2, 26).add(Duration(days: i)),
        'hijri': '${19 + i} رمضان 1448 هـ',
        'short': 'إجازة الفطر',
        'full': 'إجازة عيد الفطر المبارك (${19 + i} رمضان)',
        'type': 'holiday',
      },
    ),
    {
      'date': DateTime(2027, 3, 10),
      'hijri': '1 شوال 1448 هـ',
      'short': 'عيد الفطر',
      'full': 'عيد الفطر المبارك (الأربعاء 1 شوال)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 3, 11),
      'hijri': '2 شوال 1448 هـ',
      'short': 'يوم العلم',
      'full': 'إجازة العيد ويوم العلم السعودي (الخميس 2 شوال)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 3, 12),
      'hijri': '3 شوال 1448 هـ',
      'short': 'إجازة العيد',
      'full': 'إجازة عيد الفطر المبارك (الجمعة 3 شوال)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 3, 13),
      'hijri': '4 شوال 1448 هـ',
      'short': 'إجازة العيد',
      'full': 'إجازة عيد الفطر المبارك (السبت 4 شوال)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 3, 14),
      'hijri': '5 شوال 1448 هـ',
      'short': 'عودة الدراسة',
      'full': 'استئناف الدراسة بعد عيد الفطر (الأحد 5 شوال)',
      'type': 'school',
    },
    {
      'date': DateTime(2027, 4, 11),
      'hijri': '4 ذو القعدة 1448 هـ',
      'short': 'إجازة مطولة (4)',
      'full': 'الإجازة المطولة الرابعة (الأحد 4 ذو القعدة)',
      'type': 'holiday',
    },
    {
      'date': DateTime(2027, 4, 25),
      'hijri': '18 ذو القعدة 1448 هـ',
      'short': 'شهرية (2) - ف2',
      'full': 'الاختبارات الشهرية الثانية للفصل الثاني (الأحد 18 ذو القعدة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 4, 26),
      'hijri': '19 ذو القعدة 1448 هـ',
      'short': 'شهرية (2) - ف2',
      'full': 'الاختبارات الشهرية الثانية للفصل الثاني (الإثنين 19 ذو القعدة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 4, 27),
      'hijri': '20 ذو القعدة 1448 هـ',
      'short': 'شهرية (2) - ف2',
      'full': 'الاختبارات الشهرية الثانية للفصل الثاني (الثلاثاء 20 ذو القعدة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 4, 28),
      'hijri': '21 ذو القعدة 1448 هـ',
      'short': 'شهرية (2) - ف2',
      'full': 'الاختبارات الشهرية الثانية للفصل الثاني (الأربعاء 21 ذو القعدة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 4, 29),
      'hijri': '22 ذو القعدة 1448 هـ',
      'short': 'شهرية (2) - ف2',
      'full': 'الاختبارات الشهرية الثانية للفصل الثاني (الخميس 22 ذو القعدة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 5, 2),
      'hijri': '25 ذو القعدة 1448 هـ',
      'short': 'استكمال شهرية',
      'full': 'استكمال الاختبارات الشهرية الثانية (الأحد 25 ذو القعدة)',
      'type': 'exam',
    },
    {
      'date': DateTime(2027, 5, 3),
      'hijri': '26 ذو القعدة 1448 هـ',
      'short': 'استكمال شهرية',
      'full': 'استكمال الاختبارات الشهرية الثانية (الإثنين 26 ذو القعدة)',
      'type': 'exam',
    },
    ...List.generate(16, (i) {
      final hDay = 1 + i;
      String shortLabel = 'إجازة الأضحى';
      String fullLabel = 'إجازة عيد الأضحى المبارك ($hDay ذو الحجة)';
      if (hDay == 8) {
        shortLabel = 'يوم التروية';
        fullLabel = 'يوم التروية — إجازة عيد الأضحى (8 ذو الحجة)';
      } else if (hDay == 9) {
        shortLabel = 'يوم عرفة';
        fullLabel = 'يوم عرفة — إجازة عيد الأضحى (9 ذو الحجة)';
      } else if (hDay == 10) {
        shortLabel = 'عيد الأضحى';
        fullLabel = 'عيد الأضحى المبارك (الأحد 10 ذو الحجة)';
      } else if (hDay >= 11 && hDay <= 13) {
        shortLabel = 'أيام التشريق';
        fullLabel = 'أيام التشريق — إجازة عيد الأضحى ($hDay ذو الحجة)';
      } else if (hDay >= 14 && hDay <= 16) {
        shortLabel = 'إجازة العيد';
        fullLabel = 'إجازة عيد الأضحى المبارك ($hDay ذو الحجة)';
      }
      return {
        'date': DateTime(2027, 5, 7).add(Duration(days: i)),
        'hijri': '$hDay ذو الحجة 1448 هـ',
        'short': shortLabel,
        'full': fullLabel,
        'type': 'holiday',
      };
    }),
    {
      'date': DateTime(2027, 5, 23),
      'hijri': '17 ذو الحجة 1448 هـ',
      'short': 'عودة الدراسة',
      'full': 'العودة للدراسة بعد إجازة عيد الأضحى (الأحد 17 ذو الحجة)',
      'type': 'school',
    },
    ...List.generate(
      5,
      (i) => {
        'date': DateTime(2027, 6, 13 + i),
        'hijri': '${8 + i} محرم 1449 هـ',
        'short': 'عملية (ف2)',
        'full': 'الاختبارات العملية للفصل الثاني (${8 + i} محرم 1449 هـ)',
        'type': 'exam',
      },
    ),
    ...List.generate(
      5,
      (i) => {
        'date': DateTime(2027, 6, 20 + i),
        'hijri': '${15 + i} محرم 1449 هـ',
        'short': 'نهائية (ف2)',
        'full': 'الاختبارات النهائية للفصل الثاني (${15 + i} محرم 1449 هـ)',
        'type': 'exam',
      },
    ),
    ...List.generate(
      11,
      (i) => {
        'date': DateTime(2027, 6, 25).add(Duration(days: i)),
        'hijri': '${20 + i} محرم 1449 هـ',
        'short': 'نهاية العام',
        'full': 'إجازة نهاية العام الدراسي (${20 + i} محرم 1449 هـ)',
        'type': 'holiday',
      },
    ),
  ];

  late final _eventByDateKey = {
    for (final ev in _academicEvents) _dateKey(ev['date'] as DateTime): ev,
  };

  final _qiyasPlans = <String, Map<String, dynamic>>{};
  String _selectedDateKey = '2026-12-12';

  @override
  void initState() {
    super.initState();
    _hijriPageController = PageController(initialPage: _hijriMonthIndex);
    _gregPageController = PageController(initialPage: _gregMonthIndex);
  }

  @override
  void dispose() {
    _hijriPageController.dispose();
    _gregPageController.dispose();
    super.dispose();
  }

  DateTime _norm(DateTime d) => DateTime(d.year, d.month, d.day);

  String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  DateTime _gregFromHijri(int mIdx, int day) {
    final start = _hijriMonths[mIdx]['startGreg'] as DateTime;
    return DateTime(start.year, start.month, start.day).add(Duration(days: day - 1));
  }

  String _hijriLabelForGreg(DateTime d) {
    final nd = _norm(d);
    final ev = _eventByDateKey[_dateKey(nd)];
    if (ev != null && ev['hijri'] != null) {
      return ev['hijri'] as String;
    }
    for (int i = _hijriMonths.length - 1; i >= 0; i--) {
      final start = _norm(_hijriMonths[i]['startGreg'] as DateTime);
      final days = _hijriMonths[i]['days'] as int;
      final diff = nd.difference(start).inDays;
      if (diff >= 0 && diff < days) {
        return '${diff + 1} ${_hijriMonths[i]['name']} ${_hijriMonths[i]['year']} هـ';
      }
    }
    return '';
  }

  void _selectMonthTab(int idx) {
    if (_calendarMode == 'hijri') {
      setState(() => _hijriMonthIndex = idx);
      _hijriPageController.animateToPage(
        idx,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );
    } else {
      setState(() => _gregMonthIndex = idx);
      _gregPageController.animateToPage(
        idx,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _openExamPicker({
    required String dateKey,
    required String titleLabel,
    required int diffDays,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final existing = _qiyasPlans[dateKey]?['type'] as String?;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'تحديد اختبار — $titleLabel',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                'اختر نوع الاختبار لتُحسب الأيام المتبقية وخطة المذاكرة مع تنبيه قبل أسبوع:',
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: ['قدرات', 'تحصيلي', 'STEP'].map((examType) {
                  return ChoiceChip(
                    label: Text(examType),
                    selected: existing == examType,
                    onSelected: (_) {
                      setState(() {
                        _selectedDateKey = dateKey;
                        _qiyasPlans[dateKey] = {
                          'type': examType,
                          'label': titleLabel,
                          'diffDays': diffDays,
                        };
                      });
                      Navigator.pop(ctx);
                      if (_weekReminderEnabled && diffDays > 0 && diffDays <= 7) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '🔔 تنبيه: باقي $diffDays يوم على اختبار $examType ($titleLabel)!',
                            ),
                          ),
                        );
                      }
                    },
                  );
                }).toList(),
              ),
              if (existing != null) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() => _qiyasPlans.remove(dateKey));
                    Navigator.pop(ctx);
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  label: const Text(
                    'إزالة الاختبار من هذا اليوم',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomSummaryCard() {
    if (_qiyasPlans.containsKey(_selectedDateKey)) {
      final info = _qiyasPlans[_selectedDateKey]!;
      final examType = info['type'] as String;
      final label = info['label'] as String;
      final diffDays = info['diffDays'] as int;
      final remaining = diffDays > 0 ? diffDays : 0;
      final foundationDays = (remaining * 0.50).round();
      final trainingDays = (remaining * 0.30).round();
      final reviewDays = remaining - foundationDays - trainingDays;
      final isWithinWeek = diffDays > 0 && diffDays <= 7;

      return Card(
        color: const Color(0xFFF3E5F5),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'خطة اختبار $examType ($label)',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                diffDays > 0
                    ? 'الباقي على الاختبار: $remaining يوم'
                    : (diffDays == 0
                        ? 'موعد الاختبار اليوم!'
                        : 'تاريخ الاختبار مضى منذ ${diffDays.abs()} يوم'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (_weekReminderEnabled && diffDays > 0) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isWithinWeek
                        ? const Color(0xFFFFF8E1)
                        : const Color(0xFFEDE7F6),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isWithinWeek ? Colors.amber : Colors.deepPurple.shade200,
                    ),
                  ),
                  child: Text(
                    isWithinWeek
                        ? '🔔 تنبيه قبل أسبوع: باقي على اختبار $examType أسبوع أو أقل ($remaining يوم).'
                        : '🔔 تذكير قبل أسبوع مفعّل: سيتم تذكيرك قبل موعد اختبار $examType بـ 7 أيام.',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
              if (remaining > 0) ...[
                const SizedBox(height: 8),
                Text('• التأسيس (50%): $foundationDays يوم'),
                Text('• التدريب والتجميعات (30%): $trainingDays يوم'),
                Text(
                  '• المراجعة ودفتر الأخطاء (20%): ${reviewDays < 0 ? 0 : reviewDays} يوم',
                ),
              ],
            ],
          ),
        ),
      );
    }

    final parts = _selectedDateKey.split('-');
    final d = DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
    final gregLabel = '${d.day} ${_arabicGregMonths[d.month - 1]} ${d.year} م';
    final hijriLabel = _hijriLabelForGreg(d);
    final label = hijriLabel.isNotEmpty ? '$hijriLabel ($gregLabel)' : gregLabel;
    final diff = _norm(d).difference(_norm(_today)).inDays;
    final ev = _eventByDateKey[_selectedDateKey];

    if (ev != null) {
      final isHoliday = ev['type'] == 'holiday';
      final isExam = ev['type'] == 'exam';
      final withinWeek = diff > 0 && diff <= 7;
      return Card(
        color: isHoliday
            ? const Color(0xFFE8F5E9)
            : (isExam ? const Color(0xFFFFEBEE) : const Color(0xFFE3F2FD)),
        child: ListTile(
          leading: Icon(
            isHoliday
                ? Icons.celebration
                : (isExam ? Icons.assignment_late : Icons.school),
            color: isHoliday
                ? Colors.green
                : (isExam ? Colors.red : const Color(0xFF3F51B5)),
          ),
          title: Text(
            ev['full'] as String,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            withinWeek && _weekReminderEnabled && isExam
                ? '$label • 🔔 تذكير: باقي أسبوع أو أقل ($diff يوم)'
                : label,
          ),
        ),
      );
    }

    return Card(
      child: ListTile(
        leading: const Icon(Icons.event_available, color: Color(0xFF3F51B5)),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          diff == 0
              ? 'اليوم الحالي'
              : (diff > 0 ? 'بعد $diff يوم من اليوم' : 'قبل ${diff.abs()} يوم'),
        ),
        trailing: TextButton(
          onPressed: () => _openExamPicker(
            dateKey: _selectedDateKey,
            titleLabel: label,
            diffDays: diff,
          ),
          child: const Text('تحديد اختبار'),
        ),
      ),
    );
  }

  Widget _buildGregMonthGrid(DateTime monthDate) {
    final totalDays = DateTime(monthDate.year, monthDate.month + 1, 0).day;
    final firstWeekday = DateTime(monthDate.year, monthDate.month, 1).weekday;
    final emptyCells = firstWeekday % 7;

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
        childAspectRatio: 0.92,
      ),
      itemCount: emptyCells + totalDays,
      itemBuilder: (context, index) {
        if (index < emptyCells) return const SizedBox.shrink();
        final dayNum = index - emptyCells + 1;
        final date = DateTime(monthDate.year, monthDate.month, dayNum);
        final key = _dateKey(date);
        final isWeekend =
            date.weekday == DateTime.friday || date.weekday == DateTime.saturday;

        Color bgColor = Colors.white;
        String badge = '';
        final ev = _eventByDateKey[key];

        if (_isSameDay(date, _today)) {
          bgColor = const Color(0xFFFFF176);
          badge = 'اليوم';
        } else if (_qiyasPlans.containsKey(key)) {
          final type = _qiyasPlans[key]!['type'] as String;
          badge = type;
          if (type == 'قدرات') bgColor = const Color(0xFFFFCC80);
          if (type == 'تحصيلي') bgColor = const Color(0xFFCE93D8);
          if (type == 'STEP') bgColor = const Color(0xFF81D4FA);
        } else if (ev != null) {
          badge = ev['short'] as String;
          if (ev['type'] == 'holiday') bgColor = const Color(0xFFA5D6A7);
          if (ev['type'] == 'exam') bgColor = const Color(0xFFEF9A9A);
          if (ev['type'] == 'school') bgColor = const Color(0xFFBBDEFB);
        }

        final isSelected = _selectedDateKey == key;
        final gregLabel = '${date.day} ${_arabicGregMonths[date.month - 1]} ${date.year} م';
        final hijriLabel = _hijriLabelForGreg(date);
        final label = hijriLabel.isNotEmpty ? '$hijriLabel ($gregLabel)' : gregLabel;
        final diffDays = _norm(date).difference(_norm(_today)).inDays;

        return InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            setState(() => _selectedDateKey = key);
            _openExamPicker(dateKey: key, titleLabel: label, diffDays: diffDays);
          },
          child: Container(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? const Color(0xFF3F51B5) : Colors.black12,
                width: isSelected ? 2 : 1,
              ),
            ),
            padding: const EdgeInsets.all(3),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$dayNum',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: isWeekend ? Colors.black45 : Colors.black87,
                  ),
                ),
                if (badge.isNotEmpty)
                  Text(
                    badge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHijriMonthGrid(int mIdx) {
    final m = _hijriMonths[mIdx];
    final totalDays = m['days'] as int;
    final emptyCells = m['startWeekday'] as int;
    final hName = m['name'] as String;
    final hYear = m['year'] as int;

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
        childAspectRatio: 0.92,
      ),
      itemCount: emptyCells + totalDays,
      itemBuilder: (context, index) {
        if (index < emptyCells) return const SizedBox.shrink();
        final dayNum = index - emptyCells + 1;
        final gregDate = _gregFromHijri(mIdx, dayNum);
        final key = _dateKey(gregDate);
        final colIndex = index % 7;
        final isWeekend = colIndex == 5 || colIndex == 6;

        Color bgColor = Colors.white;
        String badge = '';
        final ev = _eventByDateKey[key];

        if (_isSameDay(gregDate, _today)) {
          bgColor = const Color(0xFFFFF176);
          badge = 'اليوم';
        } else if (_qiyasPlans.containsKey(key)) {
          final type = _qiyasPlans[key]!['type'] as String;
          badge = type;
          if (type == 'قدرات') bgColor = const Color(0xFFFFCC80);
          if (type == 'تحصيلي') bgColor = const Color(0xFFCE93D8);
          if (type == 'STEP') bgColor = const Color(0xFF81D4FA);
        } else if (ev != null) {
          badge = ev['short'] as String;
          if (ev['type'] == 'holiday') bgColor = const Color(0xFFA5D6A7);
          if (ev['type'] == 'exam') bgColor = const Color(0xFFEF9A9A);
          if (ev['type'] == 'school') bgColor = const Color(0xFFBBDEFB);
        }

        final isSelected = _selectedDateKey == key;
        final label = '$dayNum $hName $hYear هـ';
        final diffDays = _norm(gregDate).difference(_norm(_today)).inDays;

        return InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            setState(() => _selectedDateKey = key);
            _openExamPicker(dateKey: key, titleLabel: label, diffDays: diffDays);
          },
          child: Container(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? const Color(0xFF3F51B5) : Colors.black12,
                width: isSelected ? 2 : 1,
              ),
            ),
            padding: const EdgeInsets.all(3),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$dayNum',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: isWeekend ? Colors.black45 : Colors.black87,
                  ),
                ),
                if (badge.isNotEmpty)
                  Text(
                    badge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isHijri = _calendarMode == 'hijri';
    final activeMonthIdx = isHijri ? _hijriMonthIndex : _gregMonthIndex;
    final weekDays = ['أحد', 'إثنين', 'ثلاثاء', 'أربعاء', 'خميس', 'جمعة', 'سبت'];

    final headerTitle = isHijri
        ? '${_hijriMonths[_hijriMonthIndex]['name']} ${_hijriMonths[_hijriMonthIndex]['year']} هـ'
        : '${_arabicGregMonths[_gregMonths[_gregMonthIndex].month - 1]} ${_gregMonths[_gregMonthIndex].year} م';

    return Scaffold(
      appBar: AppBar(
        title: const Text('التقويم السنوي (12 شهر)'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: const Center(child: Text('التقويم الهجري (12 شهر)')),
                  selected: isHijri,
                  onSelected: (_) => setState(() => _calendarMode = 'hijri'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: const Center(child: Text('التقويم الميلادي (12 شهر)')),
                  selected: !isHijri,
                  onSelected: (_) => setState(() => _calendarMode = 'gregorian'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(
              'تذكير قبل الاختبار بأسبوع (قدرات / تحصيلي / STEP / نهائي)',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            value: _weekReminderEnabled,
            onChanged: (v) => setState(() => _weekReminderEnabled = v),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: isHijri ? _hijriMonths.length : _gregMonths.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final chipLabel = isHijri
                    ? '${_hijriMonths[idx]['num']}. ${_hijriMonths[idx]['name']}'
                    : '${_arabicGregMonths[_gregMonths[idx].month - 1]} ${_gregMonths[idx].year}';
                return ChoiceChip(
                  label: Text(chipLabel),
                  selected: idx == activeMonthIdx,
                  onSelected: (_) => _selectMonthTab(idx),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: const [
              _LegendChip(color: Color(0xFFFFF176), label: 'اليوم الحالي'),
              _LegendChip(color: Colors.white, label: 'أيام الشهر'),
              _LegendChip(color: Color(0xFFEF9A9A), label: 'الاختبارات'),
              _LegendChip(color: Color(0xFFA5D6A7), label: 'الإجازات'),
              _LegendChip(color: Color(0xFFBBDEFB), label: 'مواعيد دراسية'),
              _LegendChip(color: Color(0xFFFFCC80), label: 'قدرات'),
              _LegendChip(color: Color(0xFFCE93D8), label: 'تحصيلي'),
              _LegendChip(color: Color(0xFF81D4FA), label: 'STEP'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: activeMonthIdx > 0
                    ? () => _selectMonthTab(activeMonthIdx - 1)
                    : null,
                icon: const Icon(Icons.chevron_right),
              ),
              Text(
                headerTitle,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: activeMonthIdx <
                        (isHijri ? _hijriMonths.length - 1 : _gregMonths.length - 1)
                    ? () => _selectMonthTab(activeMonthIdx + 1)
                    : null,
                icon: const Icon(Icons.chevron_left),
              ),
            ],
          ),
          const SizedBox(height: 4),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.8,
            ),
            itemCount: 7,
            itemBuilder: (_, idx) {
              final isWeekend = idx == 5 || idx == 6;
              return Center(
                child: Text(
                  weekDays[idx],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: isWeekend ? Colors.black45 : Colors.black87,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 315,
            child: isHijri
                ? PageView.builder(
                    controller: _hijriPageController,
                    itemCount: _hijriMonths.length,
                    onPageChanged: (idx) => setState(() => _hijriMonthIndex = idx),
                    itemBuilder: (_, idx) => _buildHijriMonthGrid(idx),
                  )
                : PageView.builder(
                    controller: _gregPageController,
                    itemCount: _gregMonths.length,
                    onPageChanged: (idx) => setState(() => _gregMonthIndex = idx),
                    itemBuilder: (_, idx) => _buildGregMonthGrid(_gregMonths[idx]),
                  ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'اسحب التقويم يميناً أو يساراً للتنقل السريع بين الأشهر، أو اضغط على أي يوم لتحديد اختبار',
              style: TextStyle(fontSize: 11, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),
          _buildBottomSummaryCard(),
        ],
      ),
    );
  }
}

class _LegendChip extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendChip({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black26),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}
