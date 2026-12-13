import 'dart:async';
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
  final int enrollmentAcademicStartYear;

  StudentProfile({
    required this.name,
    required this.stage,
    required this.subOption,
    this.track = '',
    this.hasQudurat = false,
    this.hasTahsili = false,
    this.hasStep = false,
    int? enrollmentAcademicStartYear,
  }) : enrollmentAcademicStartYear =
            enrollmentAcademicStartYear ?? _currentAcademicStartYear(DateTime.now());

  static int _currentAcademicStartYear(DateTime now) {
    return now.month >= 8 ? now.year : now.year - 1;
  }

  static const List<String> _primaryGrades = [
    'أول ابتدائي',
    'ثاني ابتدائي',
    'ثالث ابتدائي',
    'رابع ابتدائي',
    'خامس ابتدائي',
    'سادس ابتدائي',
  ];

  static const List<String> _middleGrades = [
    'أول متوسط',
    'ثاني متوسط',
    'ثالث متوسط',
  ];

  static const List<String> _secondaryGrades = [
    'أول ثانوي',
    'ثاني ثانوي',
    'ثالث ثانوي',
  ];

  String effectiveSubOption([DateTime? referenceDate]) {
    final now = referenceDate ?? DateTime.now();
    final currentStart = _currentAcademicStartYear(now);
    final yearsElapsed = currentStart - enrollmentAcademicStartYear;
    if (yearsElapsed <= 0) return subOption;

    if (stage == 'ابتدائي') {
      final baseIdx = _primaryGrades.indexOf(subOption);
      if (baseIdx >= 0) {
        final nextIdx = baseIdx + yearsElapsed;
        if (nextIdx < _primaryGrades.length) {
          return _primaryGrades[nextIdx];
        }
        return 'خريج المرحلة الابتدائية';
      }
    } else if (stage == 'متوسط') {
      final baseIdx = _middleGrades.indexOf(subOption);
      if (baseIdx >= 0) {
        final nextIdx = baseIdx + yearsElapsed;
        if (nextIdx < _middleGrades.length) {
          return _middleGrades[nextIdx];
        }
        return 'خريج المرحلة المتوسطة';
      }
    } else if (stage == 'ثانوي') {
      final baseIdx = _secondaryGrades.indexOf(subOption);
      if (baseIdx >= 0) {
        final nextIdx = baseIdx + yearsElapsed;
        if (nextIdx < _secondaryGrades.length) {
          return _secondaryGrades[nextIdx];
        }
        return 'خريج المرحلة الثانوية';
      }
    }
    return subOption;
  }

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
    final activeSub = profile.effectiveSubOption(DateTime.now());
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
                  Text('المرحلة: ${profile.stage} — $activeSub'),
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

class _HijriMonthData {
  final int num;
  final String name;
  final int year;
  final int days;
  final int startWeekday;
  final DateTime startGreg;

  const _HijriMonthData({
    required this.num,
    required this.name,
    required this.year,
    required this.days,
    required this.startWeekday,
    required this.startGreg,
  });
}

class AcademicCalendarTab extends StatefulWidget {
  const AcademicCalendarTab({super.key});

  @override
  State<AcademicCalendarTab> createState() => _AcademicCalendarTabState();
}

class _AcademicCalendarTabState extends State<AcademicCalendarTab>
    with WidgetsBindingObserver {
  String _calendarMode = 'hijri';

  static const List<String> _hijriMonthNames = [
    'محرم',
    'صفر',
    'ربيع الأول',
    'ربيع الآخر',
    'جمادى الأولى',
    'جمادى الآخرة',
    'رجب',
    'شعبان',
    'رمضان',
    'شوال',
    'ذو القعدة',
    'ذو الحجة',
  ];

  static const List<String> _arabicGregMonths = [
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

  DateTime _today = _normalizeDate(DateTime.now());
  late int _cycleStartYear;
  late List<_HijriMonthData> _hijriMonths;
  late List<DateTime> _gregMonths;
  late Map<String, Map<String, dynamic>> _eventByDateKey;

  late String _selectedDateKey;
  int _hijriMonthIndex = 0;
  int _gregMonthIndex = 0;
  bool _weekReminderEnabled = true;

  PageController? _hijriPageController;
  PageController? _gregPageController;
  Timer? _midnightTimer;
  final _qiyasPlans = <String, Map<String, dynamic>>{};

  static DateTime _normalizeDate(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime _hijriToGregorian(int hYear, int hMonth, int hDay) {
    final jd = ((11 * hYear + 3) ~/ 30) +
        354 * hYear +
        30 * hMonth -
        ((hMonth - 1) ~/ 2) +
        hDay +
        1948440 -
        385;
    final l = jd + 68569;
    final n = (4 * l) ~/ 146097;
    final l1 = l - (146097 * n + 3) ~/ 4;
    final i = (4000 * (l1 + 1)) ~/ 1461001;
    final l2 = l1 - (1461 * i) ~/ 4 + 31;
    final j = (80 * l2) ~/ 2447;
    final day = l2 - (2447 * j) ~/ 80;
    final l3 = j ~/ 11;
    final month = j + 2 - (12 * l3);
    final year = 100 * (n - 49) + i + l3;
    return DateTime(year, month, day);
  }

  static List<int> _gregorianToHijri(DateTime gDate) {
    final d = _normalizeDate(gDate);
    final year = d.year;
    final month = d.month;
    final day = d.day;
    final jd = ((1461 * (year + 4800 + (month - 14) ~/ 12)) ~/ 4) +
        ((367 * (month - 2 - 12 * ((month - 14) ~/ 12))) ~/ 12) -
        ((3 * ((year + 4900 + (month - 14) ~/ 12) ~/ 100)) ~/ 4) +
        day -
        32075;
    final l = jd - 1948440 + 10632;
    final n = (l - 1) ~/ 10631;
    final l1 = l - 10631 * n + 354;
    final j = ((10985 - l1) ~/ 5316) * ((50 * l1) ~/ 17719) +
        (l1 ~/ 5670) * ((43 * l1) ~/ 15238);
    final l2 = l1 -
        ((30 - j) ~/ 15) * ((17719 * j) ~/ 50) -
        (j ~/ 16) * ((15238 * j) ~/ 43) +
        29;
    final hMonth = (24 * l2) ~/ 709;
    final hDay = l2 - (709 * hMonth) ~/ 24;
    final hYear = 30 * n + j - 30;
    return [hYear, hMonth, hDay];
  }

  void _rebuildCalendarForDate(DateTime refDate, {bool jumpPage = false}) {
    final startYear = refDate.month >= 7 ? refDate.year : refDate.year - 1;
    _cycleStartYear = startYear;

    _gregMonths = List.generate(12, (i) {
      final mOffset = 6 + i;
      final y = startYear + (mOffset ~/ 12);
      final m = (mOffset % 12) + 1;
      return DateTime(y, m, 1);
    });

    final anchorHijri = _gregorianToHijri(DateTime(startYear, 7, 15));
    int curHYear = anchorHijri[0];
    int curHMonth = anchorHijri[1];
    final builtHijri = <_HijriMonthData>[];
    for (int i = 0; i < 12; i++) {
      final mStart = _hijriToGregorian(curHYear, curHMonth, 1);
      int nextHYear = curHYear;
      int nextHMonth = curHMonth + 1;
      if (nextHMonth > 12) {
        nextHMonth = 1;
        nextHYear += 1;
      }
      final nextStart = _hijriToGregorian(nextHYear, nextHMonth, 1);
      final monthDays = nextStart.difference(mStart).inDays.clamp(29, 30);
      final startWeekday = mStart.weekday % 7;

      builtHijri.add(
        _HijriMonthData(
          num: i + 1,
          name: _hijriMonthNames[curHMonth - 1],
          year: curHYear,
          days: monthDays,
          startWeekday: startWeekday,
          startGreg: mStart,
        ),
      );

      curHYear = nextHYear;
      curHMonth = nextHMonth;
    }
    _hijriMonths = builtHijri;

    _eventByDateKey = _generateAnnualEvents(startYear);

    final hIdx = _findHijriMonthIndexForDate(refDate);
    final gIdx = _findGregMonthIndexForDate(refDate);
    _hijriMonthIndex = hIdx;
    _gregMonthIndex = gIdx;

    if (jumpPage &&
        _hijriPageController != null &&
        _hijriPageController!.hasClients &&
        _gregPageController != null &&
        _gregPageController!.hasClients) {
      _hijriPageController!.jumpToPage(hIdx);
      _gregPageController!.jumpToPage(gIdx);
    }
  }

  Map<String, Map<String, dynamic>> _generateAnnualEvents(int startYear) {
    final map = <String, Map<String, dynamic>>{};

    void addEvent(
      DateTime date,
      String shortLabel,
      String fullLabel,
      String type, {
      String? fixedHijri,
    }) {
      final nd = _normalizeDate(date);
      final h = _gregorianToHijri(nd);
      final hStr = fixedHijri ??
          '${h[2]} ${_hijriMonthNames[(h[1] - 1).clamp(0, 11)]} ${h[0]} هـ';
      map[_dateKey(nd)] = {
        'date': nd,
        'hijri': hStr,
        'short': shortLabel,
        'full': fullLabel,
        'type': type,
      };
    }

    // مواعيد العام الدراسي 1448-1449 هـ (2026-2027 م) ومولّدة تلقائياً لأي سنة قادمة بنفس الإزاحة
    final yearShift = startYear - 2026;
    DateTime shiftedDate(int y, int m, int d) =>
        DateTime(y + yearShift, m, d);

    addEvent(
      shiftedDate(2026, 8, 9),
      'بداية مكة والمدينة',
      'انطلاق الدراسة في مكة المكرمة والمدينة المنورة وجدة والطائف',
      'school',
    );
    addEvent(
      shiftedDate(2026, 8, 23),
      'بداية الفصل الأول',
      'انطلاق العام الدراسي في عموم المناطق',
      'school',
    );
    for (int i = 0; i < 3; i++) {
      addEvent(
        shiftedDate(2026, 9, 6 + i),
        'اختبار تشخيصي',
        'اختبار تشخيصي (${6 + i} سبتمبر)',
        'exam',
      );
    }
    addEvent(
      shiftedDate(2026, 9, 23),
      'اليوم الوطني',
      'إجازة اليوم الوطني السعودي',
      'holiday',
    );
    addEvent(
      shiftedDate(2026, 9, 24),
      'إجازة الوطني',
      'إجازة اليوم الوطني',
      'holiday',
    );
    addEvent(
      shiftedDate(2026, 10, 25),
      'إجازة مطولة (1)',
      'الإجازة المطولة الأولى',
      'holiday',
    );
    for (int i = 0; i < 5; i++) {
      addEvent(
        shiftedDate(2026, 11, 1 + i),
        'شهرية (1)',
        'الاختبارات الشهرية الأولى (${1 + i} نوفمبر)',
        'exam',
      );
    }
    addEvent(
      shiftedDate(2026, 11, 8),
      'استكمال شهرية',
      'استكمال الاختبارات الشهرية الأولى (8 نوفمبر)',
      'exam',
    );
    addEvent(
      shiftedDate(2026, 11, 9),
      'استكمال شهرية',
      'استكمال الاختبارات الشهرية الأولى (9 نوفمبر)',
      'exam',
    );
    addEvent(
      shiftedDate(2026, 11, 10),
      'اختبار مركزي',
      'اختبار مركزي (10 نوفمبر)',
      'exam',
    );
    for (int i = 0; i < 9; i++) {
      addEvent(
        shiftedDate(2026, 11, 20 + i),
        'إجازة الخريف',
        'إجازة الخريف (${20 + i} نوفمبر)',
        'holiday',
      );
    }
    addEvent(
      shiftedDate(2026, 11, 29),
      'إجازة مطولة (2)',
      'الإجازة المطولة الثانية',
      'holiday',
    );
    addEvent(
      shiftedDate(2026, 11, 30),
      'عودة الدراسة',
      'عودة الدراسة بعد إجازة الخريف',
      'school',
    );
    for (int i = 0; i < 5; i++) {
      addEvent(
        shiftedDate(2026, 12, 6 + i),
        'شهرية (2)',
        'الاختبارات الشهرية الثانية (${6 + i} ديسمبر)',
        'exam',
      );
    }
    addEvent(
      shiftedDate(2026, 12, 15),
      'اختبار معياري',
      'اختبار معياري (15 ديسمبر)',
      'exam',
    );
    // الاختبارات العملية والشفهية المذكورة
    for (int i = 0; i < 5; i++) {
      addEvent(
        shiftedDate(2026, 12, 20 + i),
        'عملية وشفهية',
        'الاختبارات العملية والشفهية (${20 + i} ديسمبر)',
        'exam',
      );
    }
    addEvent(
      shiftedDate(2026, 12, 29),
      'اختبار معياري',
      'اختبار معياري (29 ديسمبر)',
      'exam',
    );

    // نهاية الفصل الأول، منتصف العام، وبداية الفصل الثاني
    for (int i = 0; i < 4; i++) {
      addEvent(
        shiftedDate(2027, 1, 3 + i),
        'نهائية (ف1)',
        'الاختبارات النهائية للفصل الدراسي الأول (${3 + i} يناير)',
        'exam',
      );
    }
    addEvent(
      shiftedDate(2027, 1, 7),
      'إجازة مطولة (3)',
      'الإجازة المطولة الثالثة',
      'holiday',
    );
    for (int i = 0; i < 10; i++) {
      addEvent(
        shiftedDate(2027, 1, 8 + i),
        'منتصف العام',
        'إجازة منتصف العام الدراسي (${8 + i} يناير)',
        'holiday',
      );
    }
    addEvent(
      shiftedDate(2027, 1, 17),
      'بداية الفصل الثاني',
      'انطلاق الفصل الدراسي الثاني',
      'school',
    );
    addEvent(
      shiftedDate(2027, 1, 24),
      'اختبار تشخيصي',
      'اختبار تشخيصي للفصل الثاني (24 يناير)',
      'exam',
    );
    addEvent(
      shiftedDate(2027, 1, 25),
      'اختبار تشخيصي',
      'اختبار تشخيصي للفصل الثاني (25 يناير)',
      'exam',
    );

    // شهرية (1) - ف2 وإجازة التأسيس
    for (int i = 0; i < 5; i++) {
      addEvent(
        shiftedDate(2027, 2, 14 + i),
        'شهرية (1) - ف2',
        'الاختبارات الشهرية الأولى للفصل الثاني (${14 + i} فبراير)',
        'exam',
      );
    }
    for (int i = 0; i < 4; i++) {
      addEvent(
        shiftedDate(2027, 2, 19 + i),
        i == 2 ? 'يوم التأسيس' : 'إجازة التأسيس',
        i == 2 ? 'يوم التأسيس السعودي' : 'إجازة يوم التأسيس',
        'holiday',
      );
    }

    // إجازة الفطر وعيد الفطر ويوم العلم
    for (int i = 0; i < 12; i++) {
      addEvent(
        shiftedDate(2027, 2, 26).add(Duration(days: i)),
        'إجازة الفطر',
        'إجازة عيد الفطر المبارك',
        'holiday',
      );
    }
    addEvent(
      shiftedDate(2027, 3, 10),
      'عيد الفطر',
      'عيد الفطر المبارك',
      'holiday',
    );
    addEvent(
      shiftedDate(2027, 3, 11),
      'يوم العلم',
      'إجازة العيد ويوم العلم السعودي',
      'holiday',
    );
    addEvent(
      shiftedDate(2027, 3, 12),
      'إجازة العيد',
      'إجازة عيد الفطر المبارك',
      'holiday',
    );
    addEvent(
      shiftedDate(2027, 3, 13),
      'إجازة العيد',
      'إجازة عيد الفطر المبارك',
      'holiday',
    );
    addEvent(
      shiftedDate(2027, 3, 14),
      'عودة الدراسة',
      'استئناف الدراسة بعد عيد الفطر',
      'school',
    );

    // إجازة مطولة (4) وشهرية (2) - ف2
    addEvent(
      shiftedDate(2027, 4, 11),
      'إجازة مطولة (4)',
      'الإجازة المطولة الرابعة',
      'holiday',
    );
    for (int i = 0; i < 5; i++) {
      addEvent(
        shiftedDate(2027, 4, 25 + i),
        'شهرية (2) - ف2',
        'الاختبارات الشهرية الثانية للفصل الثاني (${25 + i} أبريل)',
        'exam',
      );
    }
    addEvent(
      shiftedDate(2027, 5, 2),
      'استكمال شهرية',
      'استكمال الاختبارات الشهرية الثانية (2 مايو)',
      'exam',
    );
    addEvent(
      shiftedDate(2027, 5, 3),
      'استكمال شهرية',
      'استكمال الاختبارات الشهرية الثانية (3 مايو)',
      'exam',
    );

    // إجازة عيد الأضحى والعودة والعملية والنهائية ونهاية العام
    for (int i = 0; i < 16; i++) {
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
        fullLabel = 'عيد الأضحى المبارك (10 ذو الحجة)';
      } else if (hDay >= 11 && hDay <= 13) {
        shortLabel = 'أيام التشريق';
        fullLabel = 'أيام التشريق — إجازة عيد الأضحى ($hDay ذو الحجة)';
      } else if (hDay >= 14 && hDay <= 16) {
        shortLabel = 'إجازة العيد';
        fullLabel = 'إجازة عيد الأضحى المبارك ($hDay ذو الحجة)';
      }
      addEvent(
        shiftedDate(2027, 5, 7).add(Duration(days: i)),
        shortLabel,
        fullLabel,
        'holiday',
      );
    }
    addEvent(
      shiftedDate(2027, 5, 23),
      'عودة الدراسة',
      'العودة للدراسة بعد إجازة عيد الأضحى',
      'school',
    );
    for (int i = 0; i < 5; i++) {
      addEvent(
        shiftedDate(2027, 6, 13 + i),
        'عملية (ف2)',
        'الاختبارات العملية للفصل الثاني (${13 + i} يونيو)',
        'exam',
      );
    }
    for (int i = 0; i < 5; i++) {
      addEvent(
        shiftedDate(2027, 6, 20 + i),
        'نهائية (ف2)',
        'الاختبارات النهائية للفصل الثاني (${20 + i} يونيو)',
        'exam',
      );
    }
    for (int i = 0; i < 11; i++) {
      addEvent(
        shiftedDate(2027, 6, 25).add(Duration(days: i)),
        'نهاية العام',
        'إجازة نهاية العام الدراسي',
        'holiday',
      );
    }

    return map;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _selectedDateKey = _dateKey(_today);
    _rebuildCalendarForDate(_today, jumpPage: false);
    _hijriPageController = PageController(initialPage: _hijriMonthIndex);
    _gregPageController = PageController(initialPage: _gregMonthIndex);
    _scheduleMidnightTick();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshTodayIfNeeded(syncMonth: true);
      _scheduleMidnightTick();
    }
  }

  @override
  void dispose() {
    _midnightTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _hijriPageController?.dispose();
    _gregPageController?.dispose();
    super.dispose();
  }

  void _scheduleMidnightTick() {
    _midnightTimer?.cancel();
    final now = DateTime.now();
    final nextMidnight =
        DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
    final waitDuration = nextMidnight.difference(now) + const Duration(seconds: 2);
    _midnightTimer = Timer(waitDuration, () {
      _refreshTodayIfNeeded(syncMonth: true);
      _scheduleMidnightTick();
    });
  }

  int _findHijriMonthIndexForDate(DateTime d) {
    final nd = _normalizeDate(d);
    for (int i = _hijriMonths.length - 1; i >= 0; i--) {
      final start = _normalizeDate(_hijriMonths[i].startGreg);
      final days = _hijriMonths[i].days;
      final diff = nd.difference(start).inDays;
      if (diff >= 0 && diff < days) {
        return i;
      }
    }
    return 0;
  }

  int _findGregMonthIndexForDate(DateTime d) {
    final idx =
        _gregMonths.indexWhere((m) => m.year == d.year && m.month == d.month);
    return idx >= 0 ? idx : 0;
  }

  void _refreshTodayIfNeeded({required bool syncMonth}) {
    final previousToday = _today;
    final actualToday = _normalizeDate(DateTime.now());
    final dayChanged = !_isSameDay(previousToday, actualToday);
    final newStartYear =
        actualToday.month >= 7 ? actualToday.year : actualToday.year - 1;
    final cycleChanged = newStartYear != _cycleStartYear;

    if (!dayChanged && !cycleChanged) return;

    setState(() {
      _today = actualToday;
      if (_selectedDateKey == _dateKey(previousToday)) {
        _selectedDateKey = _dateKey(actualToday);
      }
      if (cycleChanged || syncMonth) {
        _rebuildCalendarForDate(actualToday, jumpPage: syncMonth);
      }
    });
  }

  DateTime _norm(DateTime d) => DateTime(d.year, d.month, d.day);

  String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  DateTime _gregFromHijri(int mIdx, int day) {
    final start = _hijriMonths[mIdx].startGreg;
    return DateTime(start.year, start.month, start.day)
        .add(Duration(days: day - 1));
  }

  String _hijriLabelForGreg(DateTime d) {
    final nd = _norm(d);
    final ev = _eventByDateKey[_dateKey(nd)];
    if (ev != null && ev['hijri'] != null) {
      return ev['hijri'] as String;
    }
    final h = _gregorianToHijri(nd);
    return '${h[2]} ${_hijriMonthNames[(h[1] - 1).clamp(0, 11)]} ${h[0]} هـ';
  }

  void _selectMonthTab(int idx) {
    _refreshTodayIfNeeded(syncMonth: false);
    if (_calendarMode == 'hijri') {
      setState(() => _hijriMonthIndex = idx);
      _hijriPageController?.animateToPage(
        idx,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );
    } else {
      setState(() => _gregMonthIndex = idx);
      _gregPageController?.animateToPage(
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
                      color: isWithinWeek
                          ? Colors.amber
                          : Colors.deepPurple.shade200,
                    ),
                  ),
                  child: Text(
                    isWithinWeek
                        ? '🔔 تنبيه قبل أسبوع: باقي على اختبار $examType أسبوع أو أقل ($remaining يوم).'
                        : '🔔 تذكير قبل أسبوع مفعّل: سيتم تذكيرك قبل موعد اختبار $examType بـ 7 أيام.',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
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
        final gregLabel =
            '${date.day} ${_arabicGregMonths[date.month - 1]} ${date.year} م';
        final hijriLabel = _hijriLabelForGreg(date);
        final label =
            hijriLabel.isNotEmpty ? '$hijriLabel ($gregLabel)' : gregLabel;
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
    final totalDays = m.days;
    final emptyCells = m.startWeekday;
    final hName = m.name;
    final hYear = m.year;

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
    final weekDays = [
      'أحد',
      'إثنين',
      'ثلاثاء',
      'أربعاء',
      'خميس',
      'جمعة',
      'سبت',
    ];

    final headerTitle = isHijri
        ? '${_hijriMonths[_hijriMonthIndex].name} ${_hijriMonths[_hijriMonthIndex].year} هـ'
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
                    ? '${_hijriMonths[idx].num}. ${_hijriMonths[idx].name}'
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
                        (isHijri
                            ? _hijriMonths.length - 1
                            : _gregMonths.length - 1)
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
