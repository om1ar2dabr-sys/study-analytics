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
  final String stage; // ابتدائي، متوسط، ثانوي، جامعي
  final String subOption; // الصف أو التخصص
  final String track; // المسار للثانوي أو الجامعي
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
    List<String> list = [];
    if (stage == 'ابتدائي') {
      list = [
        'القرآن الكريم والدراسات الإسلامية',
        'لغتي الجميلة',
        'الرياضيات',
        'العلوم',
        'اللغة الإنجليزية',
        'الدراسات الاجتماعية',
      ];
    } else if (stage == 'متوسط') {
      list = [
        'الدراسات الإسلامية',
        'لغتي الخالدة',
        'الرياضيات',
        'العلوم',
        'اللغة الإنجليزية',
        'الدراسات الاجتماعية',
        'المهارات الرقمية',
      ];
    } else if (stage == 'ثانوي') {
      if (track == 'الشرعي') {
        list = [
          'التوحيد والفقه',
          'الكفايات اللغوية',
          'الرياضيات العامة',
          'التاريخ والجغرافيا',
          'اللغة الإنجليزية',
          'المهارات الرقمية',
        ];
      } else {
        list = [
          'الرياضيات',
          'الفيزياء',
          'الكيمياء',
          'الأحياء',
          'علم الأرض والفضاء',
          'اللغة الإنجليزية',
          'الكفايات اللغوية',
        ];
      }
    } else if (stage == 'جامعي') {
      if (track == 'علمي وصحي') {
        list = [
          'مقررات التخصص الأساسية',
          'التفاضل والتكامل / الإحصاء',
          'العلوم الأساسية',
          'المصطلحات الإنجليزية',
          'مهارات البحث العلمي',
        ];
      } else {
        list = [
          'مقررات التخصص النظرية',
          'مناهج البحث العلمي',
          'مهارات الاتصال والكتابة',
          'اللغة الإنجليزية',
          'التدريب الميداني',
        ];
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

  final Map<String, List<String>> _stageOptions = {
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
  // الأشهر الـ 12 (من ديسمبر 2026 إلى نوفمبر 2027)
  final List<DateTime> _months = [
    DateTime(2026, 12, 1),
    DateTime(2027, 1, 1),
    DateTime(2027, 2, 1),
    DateTime(2027, 3, 1),
    DateTime(2027, 4, 1),
    DateTime(2027, 5, 1),
    DateTime(2027, 6, 1),
    DateTime(2027, 7, 1),
    DateTime(2027, 8, 1),
    DateTime(2027, 9, 1),
    DateTime(2027, 10, 1),
    DateTime(2027, 11, 1),
  ];

  final List<String> _arabicMonths = [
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

  // اليوم الحالي للتطبيق
  final DateTime _today = DateTime(2026, 12, 12);

  int _selectedMonthIndex = 0;
  DateTime? _selectedDay;

  // إجازات رسمية ومناسبات (باللون الأخضر)
  final Map<DateTime, String> _holidays = {
    DateTime(2027, 2, 22): 'إجازة يوم التأسيس',
    DateTime(2027, 3, 1): 'بداية إجازة عيد الفطر المبارك',
    DateTime(2027, 3, 11): 'يوم العلم السعودي',
    DateTime(2027, 5, 13): 'بداية إجازة عيد الأضحى المبارك',
    DateTime(2027, 9, 23): 'إجازة اليوم الوطني السعودي',
  };

  // أيام اختبارات دراسية (باللون الأحمر)
  final Set<DateTime> _schoolExamDays = {
    DateTime(2027, 1, 3),
    DateTime(2027, 1, 4),
    DateTime(2027, 1, 5),
    DateTime(2027, 1, 6),
  };

  // اختبارات قياس يحددها الطالب: 'قدرات' | 'تحصيلي' | 'STEP'
  final Map<DateTime, String> _userQiyasExams = {};

  DateTime _norm(DateTime d) => DateTime(d.year, d.month, d.day);

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _monthTitle(DateTime m) => '${_arabicMonths[m.month - 1]} ${m.year} م';

  int _daysInMonth(DateTime m) => DateTime(m.year, m.month + 1, 0).day;

  // تحويل weekday في Dart (1=الاثنين .. 7=الأحد) إلى فهرس يبدأ بالأحد (0=الأحد .. 6=السبت)
  int _leadingEmptyCells(DateTime m) {
    final firstWeekday = DateTime(m.year, m.month, 1).weekday;
    return firstWeekday % 7;
  }

  Color _getDayBgColor(DateTime day) {
    final d = _norm(day);
    if (_isSameDay(d, _today)) {
      return const Color(0xFFFFF176); // أصفر لليوم الحالي
    }
    if (_userQiyasExams.containsKey(d)) {
      final type = _userQiyasExams[d]!;
      if (type == 'قدرات') return const Color(0xFFFFCC80); // برتقالي للقدرات
      if (type == 'تحصيلي') return const Color(0xFFCE93D8); // بنفسجي للتحصيلي
      return const Color(0xFF81D4FA); // أزرق فاتح لـ STEP
    }
    if (_schoolExamDays.contains(d)) {
      return const Color(0xFFEF9A9A); // أحمر للاختبارات
    }
    if (_holidays.containsKey(d)) {
      return const Color(0xFFA5D6A7); // أخضر للإجازات
    }
    return Colors.white; // باقي الأيام بيضاء واضحة
  }

  String _getDayBadge(DateTime day) {
    final d = _norm(day);
    if (_isSameDay(d, _today)) return 'اليوم';
    if (_userQiyasExams.containsKey(d)) return _userQiyasExams[d]!;
    if (_schoolExamDays.contains(d)) return 'اختبار';
    if (_holidays.containsKey(d)) return 'إجازة';
    return '';
  }

  void _openExamPickerForDay(DateTime day) {
    final d = _norm(day);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final current = _userQiyasExams[d];
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'تحديد اختبار قياس ليوم ${d.day} ${_arabicMonths[d.month - 1]} ${d.year}',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                'اختر نوع الاختبار ليظهر بلونه على التقويم وتُحسب لك الأيام المتبقية وخطة التأسيس والمراجعة:',
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: ['قدرات', 'تحصيلي', 'STEP'].map((examType) {
                  final isSelected = current == examType;
                  return ChoiceChip(
                    label: Text(examType),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _userQiyasExams[d] = examType;
                        _selectedDay = d;
                      });
                      Navigator.pop(ctx);
                    },
                  );
                }).toList(),
              ),
              if (current != null) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _userQiyasExams.remove(d);
                    });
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

  Widget _buildPlanCardForSelectedDay(DateTime day) {
    final d = _norm(day);
    final examType = _userQiyasExams[d];
    final holidayName = _holidays[d];
    final isSchoolExam = _schoolExamDays.contains(d);
    final diffDays = d.difference(_norm(_today)).inDays;

    if (examType != null) {
      final remaining = diffDays > 0 ? diffDays : 0;
      final foundationDays = (remaining * 0.50).round();
      final trainingDays = (remaining * 0.30).round();
      final reviewDays = remaining - foundationDays - trainingDays;

      return Card(
        color: const Color(0xFFF3E5F5),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'خطة اختبار $examType (${d.day} ${_arabicMonths[d.month - 1]} ${d.year})',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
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

    if (holidayName != null) {
      return Card(
        color: const Color(0xFFE8F5E9),
        child: ListTile(
          leading: const Icon(Icons.celebration, color: Colors.green),
          title: Text(
            holidayName,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            '${d.day} ${_arabicMonths[d.month - 1]} ${d.year} • إجازة معتمدة',
          ),
        ),
      );
    }

    if (isSchoolExam) {
      return Card(
        color: const Color(0xFFFFEBEE),
        child: ListTile(
          leading: const Icon(Icons.assignment_late, color: Colors.red),
          title: const Text(
            'يوم اختبار دراسي',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            '${d.day} ${_arabicMonths[d.month - 1]} ${d.year} • استعد جيداً وراجع ملخصاتك',
          ),
        ),
      );
    }

    return Card(
      child: ListTile(
        leading: const Icon(Icons.event_available, color: Color(0xFF3F51B5)),
        title: Text(
          '${d.day} ${_arabicMonths[d.month - 1]} ${d.year}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          diffDays == 0
              ? 'اليوم الحالي'
              : (diffDays > 0
                  ? 'بعد $diffDays يوم من اليوم'
                  : 'قبل ${diffDays.abs()} يوم'),
        ),
        trailing: TextButton(
          onPressed: () => _openExamPickerForDay(d),
          child: const Text('تحديد اختبار'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentMonth = _months[_selectedMonthIndex];
    final totalDays = _daysInMonth(currentMonth);
    final emptyCells = _leadingEmptyCells(currentMonth);
    final weekDays = ['أحد', 'إثنين', 'ثلاثاء', 'أربعاء', 'خميس', 'جمعة', 'سبت'];

    final activeDay = _selectedDay ?? _today;

    return Scaffold(
      appBar: AppBar(
        title: const Text('التقويم السنوي (12 شهر)'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // شريط اختيار الأشهر الـ 12
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _months.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final m = _months[idx];
                final selected = idx == _selectedMonthIndex;
                return ChoiceChip(
                  label: Text('${_arabicMonths[m.month - 1]} ${m.year}'),
                  selected: selected,
                  onSelected: (_) {
                    setState(() {
                      _selectedMonthIndex = idx;
                    });
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // دليل الألوان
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
          const SizedBox(height: 14),

          // عنوان الشهر وأزرار التنقل بين الأشهر
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: _selectedMonthIndex > 0
                    ? () => setState(() => _selectedMonthIndex--)
                    : null,
                icon: const Icon(Icons.chevron_right),
              ),
              Text(
                _monthTitle(currentMonth),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: _selectedMonthIndex < _months.length - 1
                    ? () => setState(() => _selectedMonthIndex++)
                    : null,
                icon: const Icon(Icons.chevron_left),
              ),
            ],
          ),
          const SizedBox(height: 6),

          // رؤوس أيام الأسبوع (الأحد إلى السبت)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.8,
            ),
            itemCount: 7,
            itemBuilder: (_, idx) {
              final isSaturday = idx == 6;
              return Center(
                child: Text(
                  weekDays[idx],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: isSaturday ? Colors.black45 : Colors.black87,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 4),

          // شبكة أيام الشهر الكاملة
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 0.92,
            ),
            itemCount: emptyCells + totalDays,
            itemBuilder: (context, index) {
              if (index < emptyCells) {
                return const SizedBox.shrink();
              }
              final dayNum = index - emptyCells + 1;
              final date = DateTime(currentMonth.year, currentMonth.month, dayNum);
              final isSaturday = date.weekday == DateTime.saturday;
              final bgColor = _getDayBgColor(date);
              final badge = _getDayBadge(date);
              final isPicked =
                  _selectedDay != null && _isSameDay(_selectedDay!, date);

              return InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  setState(() => _selectedDay = date);
                  _openExamPickerForDay(date);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isPicked ? const Color(0xFF3F51B5) : Colors.black12,
                      width: isPicked ? 2 : 1,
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
                          color: isSaturday ? Colors.black54 : Colors.black87,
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
          ),
          const SizedBox(height: 16),

          // بطاقة التفاصيل وحساب الأيام المتبقية وخطة التأسيس/التدريب/المراجعة
          _buildPlanCardForSelectedDay(activeDay),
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
