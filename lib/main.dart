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

  // 12 شهراً ميلادياً (أغسطس 2026 إلى يوليو 2027)
  final _gregMonths = [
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

  // الأعمدة: 0=أحد، 1=إثنين، 2=ثلاثاء، 3=أربعاء، 4=خميس، 5=جمعة، 6=سبت
  // رجب: 1 رجب جمعة (col 5) -> 2 رجب سبت (col 6) كما في الواقع
  final _hijriMonths = [
    {'num': 1, 'name': 'محرم', 'year': 1448, 'days': 30, 'startWeekday': 4},
    {'num': 2, 'name': 'صفر', 'year': 1448, 'days': 29, 'startWeekday': 3},
    {'num': 3, 'name': 'ربيع الأول', 'year': 1448, 'days': 30, 'startWeekday': 4},
    {'num': 4, 'name': 'ربيع الآخر', 'year': 1448, 'days': 29, 'startWeekday': 6},
    {'num': 5, 'name': 'جمادى الأولى', 'year': 1448, 'days': 30, 'startWeekday': 0},
    {'num': 6, 'name': 'جمادى الآخرة', 'year': 1448, 'days': 29, 'startWeekday': 2},
    {'num': 7, 'name': 'رجب', 'year': 1448, 'days': 30, 'startWeekday': 5},
    {'num': 8, 'name': 'شعبان', 'year': 1448, 'days': 29, 'startWeekday': 0},
    {'num': 9, 'name': 'رمضان', 'year': 1448, 'days': 30, 'startWeekday': 1},
    {'num': 10, 'name': 'شوال', 'year': 1448, 'days': 29, 'startWeekday': 3},
    {'num': 11, 'name': 'ذو القعدة', 'year': 1448, 'days': 30, 'startWeekday': 4},
    {'num': 12, 'name': 'ذو الحجة', 'year': 1448, 'days': 29, 'startWeekday': 6},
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

  // اليوم الحالي: السبت 12 ديسمبر 2026 الموافق 2 رجب 1448
  final DateTime _today = DateTime(2026, 12, 12);
  final int _todayHijriMonthIndex = 6; // رجب
  final int _todayHijriDay = 2; // 2 رجب (سبت)

  int _gregMonthIndex = 4; // ديسمبر 2026
  int _hijriMonthIndex = 6; // رجب
  bool _weekReminderEnabled = true;

  late final PageController _gregPageController;
  late final PageController _hijriPageController;

  // إجازات هجرية كاملة الأيام (باللون الأخضر)
  final _hijriHolidayRanges = [
    {
      'mIdx': 3, // ربيع الآخر
      'startDay': 11,
      'endDay': 12,
      'title': 'إجازة نهاية أسبوع / وطنية (11 - 12 ربيع الآخر)',
    },
    {
      'mIdx': 4, // جمادى الأولى
      'startDay': 14,
      'endDay': 14,
      'title': 'إجازة مطولة (14 جمادى الأولى - الأحد)',
    },
    {
      'mIdx': 5, // جمادى الآخرة
      'startDay': 10,
      'endDay': 19,
      'title': 'إجازة الخريف (10 إلى 19 جمادى الآخرة)',
    },
    {
      'mIdx': 5, // جمادى الآخرة
      'startDay': 28,
      'endDay': 29,
      'title': 'إجازة نهاية جمادى الآخرة ومنتصف العام',
    },
    {
      'mIdx': 7, // شعبان
      'startDay': 1,
      'endDay': 7,
      'title': 'إجازة منتصف العام / مطولة (إلى 7 شعبان • العودة 8 شعبان)',
    },
    {
      'mIdx': 8, // رمضان
      'startDay': 12,
      'endDay': 15,
      'title': 'إجازة يوم التأسيس (12 - 15 رمضان)',
    },
    {
      'mIdx': 8, // رمضان
      'startDay': 19,
      'endDay': 30,
      'title': 'إجازة عيد الفطر المبارك (19 - 30 رمضان)',
    },
    {
      'mIdx': 9, // شوال
      'startDay': 1,
      'endDay': 4,
      'title': 'إجازة عيد الفطر (1 - 4 شوال • العودة 5 شوال)',
    },
    {
      'mIdx': 10, // ذو القعدة
      'startDay': 4,
      'endDay': 4,
      'title': 'إجازة مطولة (يوم الأحد في الشهر 10)',
    },
    {
      'mIdx': 11, // ذو الحجة
      'startDay': 1,
      'endDay': 16,
      'title': 'إجازة عيد الأضحى (1 إلى 16 ذو الحجة • العودة الأحد 17 ذو الحجة)',
    },
    {
      'mIdx': 0, // محرم
      'startDay': 20,
      'endDay': 30,
      'title': 'إجازة نهاية العام (20 إلى 30 محرم)',
    },
  ];

  // فترات الاختبارات الهجرية (باللون الأحمر - أيام الدراسة الأحد إلى الخميس فقط، بدون جمعة أو سبت)
  final _hijriExamRanges = [
    {
      'mIdx': 4, // جمادى الأولى
      'startDay': 21,
      'endDay': 25,
      'title': 'الاختبارات الشهرية الفترة الأولى (21 - 25 جمادى الأولى)',
    },
    {
      'mIdx': 4, // جمادى الأولى
      'startDay': 28,
      'endDay': 30,
      'title': 'استكمال شهري (28 - 30 جمادى الأولى)',
    },
    {
      'mIdx': 5, // جمادى الآخرة
      'startDay': 26,
      'endDay': 29,
      'title': 'الاختبارات الشهرية (26 - 30 جمادى الآخرة)',
    },
    {
      'mIdx': 6, // رجب
      'startDay': 10,
      'endDay': 14,
      'title': 'الاختبارات الشفهية والعملية (10 - 14 رجب • الأحد - الخميس)',
    },
    {
      'mIdx': 6, // رجب
      'startDay': 24,
      'endDay': 27,
      'title': 'الاختبارات النهائية للترم الأول (24 - 27 رجب)',
    },
    {
      'mIdx': 8, // رمضان
      'startDay': 7,
      'endDay': 11,
      'title': 'الاختبارات الشهرية الأولى للترم الثاني (رمضان • الأحد - الخميس)',
    },
    {
      'mIdx': 10, // ذو القعدة
      'startDay': 18,
      'endDay': 26,
      'title': 'الاختبارات الشهرية الثانية واستكمال شهري (18 - 26 ذو القعدة)',
    },
    {
      'mIdx': 0, // محرم
      'startDay': 8,
      'endDay': 12,
      'title': 'الاختبارات العملية الثانية (8 - 12 محرم)',
    },
    {
      'mIdx': 0, // محرم
      'startDay': 15,
      'endDay': 19,
      'title': 'الاختبارات النهائية الفترة الثانية (15 - 19 محرم)',
    },
  ];

  // إجازات ميلادية متوافقة باللون الأخضر
  final _gregHolidayRanges = [
    {
      'start': DateTime(2026, 11, 18),
      'end': DateTime(2026, 11, 29),
      'title': 'إجازة الخريف ومنتصف العام',
    },
    {
      'start': DateTime(2027, 1, 7),
      'end': DateTime(2027, 1, 14),
      'title': 'إجازة منتصف العام ومطولة (حتى 7 شعبان)',
    },
    {
      'start': DateTime(2027, 2, 19),
      'end': DateTime(2027, 2, 22),
      'title': 'إجازة يوم التأسيس (12 - 15 رمضان)',
    },
    {
      'start': DateTime(2027, 2, 26),
      'end': DateTime(2027, 3, 12),
      'title': 'إجازة عيد الفطر المبارك وشوال',
    },
    {
      'start': DateTime(2027, 5, 8),
      'end': DateTime(2027, 5, 23),
      'title': 'إجازة عيد الأضحى (1 إلى 16 ذو الحجة)',
    },
    {
      'start': DateTime(2027, 6, 14),
      'end': DateTime(2027, 6, 24),
      'title': 'إجازة نهاية العام (20 إلى 30 محرم)',
    },
  ];

  // اختبارات ميلادية (باللون الأحمر - الأحد إلى الخميس فقط، بدون جمعة أو سبت)
  final _gregExamRanges = [
    {
      'start': DateTime(2026, 11, 1),
      'end': DateTime(2026, 11, 5),
      'title': 'الاختبارات الشهرية الفترة الأولى (1 - 5 نوفمبر)',
    },
    {
      'start': DateTime(2026, 12, 20),
      'end': DateTime(2026, 12, 24),
      'title': 'الاختبارات الشفهية والعملية (الأحد - الخميس)',
    },
    {
      'start': DateTime(2027, 1, 3),
      'end': DateTime(2027, 1, 6),
      'title': 'الاختبارات النهائية للترم الأول (3 - 6 يناير)',
    },
    {
      'start': DateTime(2027, 2, 14),
      'end': DateTime(2027, 2, 18),
      'title': 'الاختبارات الشهرية الأولى للترم الثاني (رمضان)',
    },
    {
      'start': DateTime(2027, 4, 25),
      'end': DateTime(2027, 5, 3),
      'title': 'الاختبارات الشهرية الثانية واستكمال شهري (18 - 26 ذو القعدة)',
    },
    {
      'start': DateTime(2027, 6, 2),
      'end': DateTime(2027, 6, 11),
      'title': 'العملية الثانية والنهائية الفترة الثانية (محرم)',
    },
  ];

  final _qiyasPlans = <String, Map<String, dynamic>>{};
  String _selectedKey = 'h_1448-7-2';

  @override
  void initState() {
    super.initState();
    _gregPageController = PageController(initialPage: _gregMonthIndex);
    _hijriPageController = PageController(initialPage: _hijriMonthIndex);
  }

  @override
  void dispose() {
    _gregPageController.dispose();
    _hijriPageController.dispose();
    super.dispose();
  }

  DateTime _norm(DateTime d) => DateTime(d.year, d.month, d.day);

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isSchoolDayGreg(DateTime d) =>
      d.weekday != DateTime.friday && d.weekday != DateTime.saturday;

  bool _isSchoolDayHijriCol(int colIndex) => colIndex != 5 && colIndex != 6;

  String? _gregHolidayTitle(DateTime d) {
    final nd = _norm(d);
    for (final r in _gregHolidayRanges) {
      final s = _norm(r['start'] as DateTime);
      final e = _norm(r['end'] as DateTime);
      if (!nd.isBefore(s) && !nd.isAfter(e)) {
        return r['title'] as String;
      }
    }
    return null;
  }

  String? _gregExamTitle(DateTime d) {
    if (!_isSchoolDayGreg(d)) return null;
    final nd = _norm(d);
    for (final r in _gregExamRanges) {
      final s = _norm(r['start'] as DateTime);
      final e = _norm(r['end'] as DateTime);
      if (!nd.isBefore(s) && !nd.isAfter(e)) {
        return r['title'] as String;
      }
    }
    return null;
  }

  String? _hijriHolidayTitle(int mIdx, int day) {
    for (final r in _hijriHolidayRanges) {
      if (r['mIdx'] == mIdx &&
          day >= (r['startDay'] as int) &&
          day <= (r['endDay'] as int)) {
        return r['title'] as String;
      }
    }
    return null;
  }

  String? _hijriExamTitle(int mIdx, int day, int colIndex) {
    if (!_isSchoolDayHijriCol(colIndex)) return null;
    for (final r in _hijriExamRanges) {
      if (r['mIdx'] == mIdx &&
          day >= (r['startDay'] as int) &&
          day <= (r['endDay'] as int)) {
        return r['title'] as String;
      }
    }
    return null;
  }

  String _gregKey(DateTime d) =>
      'g_${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  String _hijriKey(int mIdx, int day) {
    final m = _hijriMonths[mIdx];
    return 'h_${m['year']}-${m['num']}-$day';
  }

  int _approxHijriDaysFromToday(int mIdx, int day) {
    final currentAbs = (_todayHijriMonthIndex * 29.5 + _todayHijriDay).round();
    final targetAbs = (mIdx * 29.5 + day).round();
    return targetAbs - currentAbs;
  }

  void _selectMonthTab(int idx) {
    if (_calendarMode == 'gregorian') {
      setState(() => _gregMonthIndex = idx);
      _gregPageController.animateToPage(
        idx,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );
    } else {
      setState(() => _hijriMonthIndex = idx);
      _hijriPageController.animateToPage(
        idx,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );
    }
  }

  String _buildCalendarReminderText({
    required String examType,
    required String titleLabel,
    required int diffDays,
  }) {
    final reminderNote = diffDays > 7
        ? 'تذكير قبل الاختبار بأسبوع (قبل $titleLabel بـ 7 أيام)'
        : (diffDays > 0
            ? 'تنبيه عاجل: باقي $diffDays يوم على الاختبار ($titleLabel)'
            : 'موعد الاختبار: $titleLabel');
    return 'اختبار $examType — $titleLabel | $reminderNote';
  }

  void _openExamPicker({
    required String key,
    required String titleLabel,
    required int diffDays,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final existing = _qiyasPlans[key]?['type'] as String?;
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
                'اختر نوع الاختبار ليُلوّن اليوم وتُحسب لك الأيام المتبقية وخطة التأسيس والتدريب والمراجعة مع تنبيه قبل أسبوع:',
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
                        _selectedKey = key;
                        _qiyasPlans[key] = {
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
                    final summary = _buildCalendarReminderText(
                      examType: existing,
                      titleLabel: titleLabel,
                      diffDays: diffDays,
                    );
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('تم تجهيز التذكير: $summary')),
                    );
                  },
                  icon: const Icon(Icons.notifications_active, color: Color(0xFF3F51B5)),
                  label: const Text('تفعيل تذكير المنبه والتقويم قبل أسبوع'),
                ),
                const SizedBox(height: 6),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() => _qiyasPlans.remove(key));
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
    if (_qiyasPlans.containsKey(_selectedKey)) {
      final info = _qiyasPlans[_selectedKey]!;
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
                        ? '🔔 تنبيه قبل أسبوع: باقي على اختبار $examType أسبوع أو أقل ($remaining يوم) — استعد للمراجعة النهائية!'
                        : '🔔 تذكير قبل أسبوع مفعّل: سيصلك تنبيه قبل موعد اختبار $examType بـ 7 أيام.',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              if (remaining > 0) ...[
                const SizedBox(height: 8),
                Text('• خطة التأسيس (50%): $foundationDays يوم'),
                Text('• خطة التدريب وحل التجميعات (30%): $trainingDays يوم'),
                Text(
                  '• خطة المراجعة النهائية ودفتر الأخطاء (20%): ${reviewDays < 0 ? 0 : reviewDays} يوم',
                ),
              ],
            ],
          ),
        ),
      );
    }

    if (_selectedKey.startsWith('g_')) {
      final parts = _selectedKey.substring(2).split('-');
      final d = DateTime(
        int.parse(parts[0]),
        int.parse(parts[1]),
        int.parse(parts[2]),
      );
      final label = '${d.day} ${_arabicGregMonths[d.month - 1]} ${d.year} م';
      final diff = d.difference(_norm(_today)).inDays;
      final holiday = _gregHolidayTitle(d);
      final examTitle = _gregExamTitle(d);

      if (holiday != null) {
        return Card(
          color: const Color(0xFFE8F5E9),
          child: ListTile(
            leading: const Icon(Icons.celebration, color: Colors.green),
            title: Text(holiday, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('$label • إجازة ممتدة بالأخضر'),
          ),
        );
      }

      if (examTitle != null) {
        final withinWeek = diff > 0 && diff <= 7;
        return Card(
          color: const Color(0xFFFFEBEE),
          child: ListTile(
            leading: const Icon(Icons.assignment_late, color: Colors.red),
            title: Text(examTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              withinWeek && _weekReminderEnabled
                  ? '$label • 🔔 تذكير: باقي أسبوع أو أقل ($diff يوم)'
                  : '$label • يوم دراسي ضمن فترة الاختبارات بالأحمر',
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
              key: _selectedKey,
              titleLabel: label,
              diffDays: diff,
            ),
            child: const Text('تحديد اختبار'),
          ),
        ),
      );
    } else {
      final parts = _selectedKey.substring(2).split('-');
      final hYear = int.parse(parts[0]);
      final hNum = int.parse(parts[1]);
      final hDay = int.parse(parts[2]);
      final mIdx = hNum - 1;
      final hName = _hijriMonths[mIdx]['name'] as String;
      final label = '$hDay $hName $hYear هـ';
      final diff = _approxHijriDaysFromToday(mIdx, hDay);
      final holiday = _hijriHolidayTitle(mIdx, hDay);

      if (holiday != null) {
        return Card(
          color: const Color(0xFFE8F5E9),
          child: ListTile(
            leading: const Icon(Icons.celebration, color: Colors.green),
            title: Text(holiday, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('$label • إجازة ممتدة بالأخضر'),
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
                : (diff > 0
                    ? 'بعد حوالي $diff يوم من اليوم'
                    : 'قبل حوالي ${diff.abs()} يوم'),
          ),
          trailing: TextButton(
            onPressed: () => _openExamPicker(
              key: _selectedKey,
              titleLabel: label,
              diffDays: diff,
            ),
            child: const Text('تحديد اختبار'),
          ),
        ),
      );
    }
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
        final key = _gregKey(date);
        final isWeekend =
            date.weekday == DateTime.friday || date.weekday == DateTime.saturday;

        Color bgColor = Colors.white;
        String badge = '';

        final holidayTitle = _gregHolidayTitle(date);
        final examTitle = _gregExamTitle(date);

        if (_isSameDay(date, _today)) {
          bgColor = const Color(0xFFFFF176);
          badge = 'اليوم';
        } else if (_qiyasPlans.containsKey(key)) {
          final type = _qiyasPlans[key]!['type'] as String;
          badge = type;
          if (type == 'قدرات') bgColor = const Color(0xFFFFCC80);
          if (type == 'تحصيلي') bgColor = const Color(0xFFCE93D8);
          if (type == 'STEP') bgColor = const Color(0xFF81D4FA);
        } else if (holidayTitle != null) {
          bgColor = const Color(0xFFA5D6A7);
          badge = 'إجازة';
        } else if (examTitle != null) {
          bgColor = const Color(0xFFEF9A9A);
          badge = 'اختبار';
        }

        final isSelected = _selectedKey == key;
        final label = '${date.day} ${_arabicGregMonths[date.month - 1]} ${date.year} م';
        final diffDays = _norm(date).difference(_norm(_today)).inDays;

        return InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            setState(() => _selectedKey = key);
            _openExamPicker(key: key, titleLabel: label, diffDays: diffDays);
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
                    fontSize: 14,
                    color: isWeekend ? Colors.black45 : Colors.black87,
                  ),
                ),
                if (badge.isNotEmpty)
                  Text(
                    badge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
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
        final key = _hijriKey(mIdx, dayNum);
        final colIndex = index % 7;
        final isWeekend = colIndex == 5 || colIndex == 6;

        Color bgColor = Colors.white;
        String badge = '';

        final isTodayHijri =
            mIdx == _todayHijriMonthIndex && dayNum == _todayHijriDay;
        final holidayTitle = _hijriHolidayTitle(mIdx, dayNum);
        final examTitle = _hijriExamTitle(mIdx, dayNum, colIndex);

        if (isTodayHijri) {
          bgColor = const Color(0xFFFFF176);
          badge = 'اليوم';
        } else if (_qiyasPlans.containsKey(key)) {
          final type = _qiyasPlans[key]!['type'] as String;
          badge = type;
          if (type == 'قدرات') bgColor = const Color(0xFFFFCC80);
          if (type == 'تحصيلي') bgColor = const Color(0xFFCE93D8);
          if (type == 'STEP') bgColor = const Color(0xFF81D4FA);
        } else if (holidayTitle != null) {
          bgColor = const Color(0xFFA5D6A7);
          badge = 'إجازة';
        } else if (examTitle != null) {
          bgColor = const Color(0xFFEF9A9A);
          badge = 'اختبار';
        }

        final isSelected = _selectedKey == key;
        final label = '$dayNum $hName $hYear هـ';
        final diffDays = _approxHijriDaysFromToday(mIdx, dayNum);

        return InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            setState(() => _selectedKey = key);
            _openExamPicker(key: key, titleLabel: label, diffDays: diffDays);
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
                    fontSize: 14,
                    color: isWeekend ? Colors.black45 : Colors.black87,
                  ),
                ),
                if (badge.isNotEmpty)
                  Text(
                    badge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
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
              itemCount: 12,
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
                onPressed: activeMonthIdx < 11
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
