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
      list = ['القرآن الكريم والدراسات الإسلامية', 'لغتي الجميلة', 'الرياضيات', 'العلوم', 'اللغة الإنجليزية', 'الدراسات الاجتماعية'];
    } else if (stage == 'متوسط') {
      list = ['الدراسات الإسلامية', 'لغتي الخالدة', 'الرياضيات', 'العلوم', 'اللغة الإنجليزية', 'الدراسات الاجتماعية', 'المهارات الرقمية'];
    } else if (stage == 'ثانوي') {
      if (track == 'الشرعي') {
        list = ['التوحيد والفقه', 'الكفايات اللغوية', 'الرياضيات العامة', 'التاريخ والجغرافيا', 'اللغة الإنجليزية', 'المهارات الرقمية'];
      } else {
        list = ['الرياضيات', 'الفيزياء', 'الكيمياء', 'الأحياء', 'علم الأرض والفضاء', 'اللغة الإنجليزية', 'الكفايات اللغوية'];
      }
    } else if (stage == 'جامعي') {
      if (track == 'علمي وصحي') {
        list = ['مقررات التخصص الأساسية', 'التفاضل والتكامل / الإحصاء', 'العلوم الأساسية', 'المصطلحات الإنجليزية', 'مهارات البحث العلمي'];
      } else {
        list = ['مقررات التخصص النظرية', 'مناهج البحث العلمي', 'مهارات الاتصال والكتابة', 'اللغة الإنجليزية', 'التدريب الميداني'];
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
    'ابتدائي': ['أول ابتدائي', 'ثاني ابتدائي', 'ثالث ابتدائي', 'رابع ابتدائي', 'خامس ابتدائي', 'سادس ابتدائي'],
    'متوسط': ['أول متوسط', 'ثاني متوسط', 'ثالث متوسط'],
    'ثانوي': ['أول ثانوي', 'ثاني ثانوي', 'ثالث ثانوي'],
    'جامعي': ['الطب والعلوم الصحية', 'الهندسة والحاسب', 'العلوم الطبيعية', 'الشريعة والدراسات الإسلامية', 'إدارة الأعمال والقانون', 'الآداب واللغات'],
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
            const Text('1. اختر المرحلة الدراسية:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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
                _selectedStage == 'ثانوي' ? '2. اختر المسار:' : '2. اختر المجال الجامعي:',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: (_selectedStage == 'ثانوي'
                        ? ['علمي / عام', 'الشرعي']
                        : ['علمي وصحي', 'أدبي وإداري'])
                    .map((t) => ChoiceChip(
                          label: Text(t),
                          selected: _selectedTrack == t,
                          onSelected: (_) => setState(() => _selectedTrack = t),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 20),
            ],
            Text(
              _selectedStage == 'جامعي' ? '3. اختر الكلية / التخصص:' : 'اختر الصف الدراسي:',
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
              const Text('اختبارات قياس الإضافية:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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
                final name = _nameController.text.trim().isEmpty ? 'طالب مجتهد' : _nameController.text.trim();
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
                child: Text('ابدأ رحلتي الدراسية', style: TextStyle(fontSize: 16)),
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
  const MainDashboardShell({super.key, required this.profile, required this.onResetProfile});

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
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.play_lesson_outlined), selectedIcon: Icon(Icons.play_lesson), label: 'الدروس'),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'الاختبارات'),
          NavigationDestination(icon: Icon(Icons.error_outline), selectedIcon: Icon(Icons.error), label: 'الأخطاء'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month), label: 'التقويم'),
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
                  Text('مرحباً، ${profile.name} 👋', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('المرحلة: ${profile.stage} — ${profile.subOption}'),
                  if (profile.track.isNotEmpty) Text('المسار: ${profile.track}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('موادك ومساراتك المفعّلة:', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...profile.subjects.map(
            (sub) => Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFF3F51B5),
                  child: Icon(Icons.menu_book, color: Colors.white, size: 20),
                ),
                title: Text(sub, style: const TextStyle(fontWeight: FontWeight.w600)),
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
              subtitle: Text('سيتم ربط روابط دروس اليوتيوب والكتب لكل مادة في الإصدار الثاني.'),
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
              Text('اختبارات الفهم والقياس', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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
              Text('دفتر الأخطاء وتوليد الأسئلة البديلة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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

class AcademicCalendarTab extends StatelessWidget {
  const AcademicCalendarTab({super.key});

  @override
  Widget build(BuildContext context) {
    final events = [
      {'day': 'السبت', 'hijri': '2 رجب 1448 هـ', 'greg': '12 ديسمبر 2026 م', 'title': 'اليوم الحالي — استمرار الدراسة', 'type': 'today'},
      {'day': 'الأحد', 'hijri': '24 رجب 1448 هـ', 'greg': '3 يناير 2027 م', 'title': 'بداية اختبارات نهاية الفصل', 'type': 'exam'},
      {'day': 'الأربعاء', 'hijri': '27 رجب 1448 هـ', 'greg': '6 يناير 2027 م', 'title': 'نهاية اختبارات الفصل', 'type': 'exam'},
      {'day': 'الاثنين', 'hijri': '15 رمضان 1448 هـ', 'greg': '22 فبراير 2027 م', 'title': 'إجازة يوم التأسيس', 'type': 'holiday'},
      {'day': 'الخميس', 'hijri': '22 رمضان 1448 هـ', 'greg': '1 مارس 2027 م', 'title': 'بداية إجازة عيد الفطر المبارك', 'type': 'holiday'},
      {'day': 'الخميس', 'hijri': '2 شوال 1448 هـ', 'greg': '11 مارس 2027 م', 'title': 'يوم العلم السعودي', 'type': 'holiday'},
      {'day': 'الخميس', 'hijri': '6 ذو الحجة 1448 هـ', 'greg': '13 مايو 2027 م', 'title': 'بداية إجازة عيد الأضحى المبارك', 'type': 'holiday'},
      {'day': 'الأربعاء', 'hijri': '12 ربيع الآخر 1449 هـ', 'greg': '23 سبتمبر 2027 م', 'title': 'إجازة اليوم الوطني السعودي', 'type': 'holiday'},
    ];

    Color getCardColor(String type) {
      if (type == 'today') return const Color(0xFFFFF9C4); // أصفر لليوم الحالي
      if (type == 'exam') return const Color(0xFFFFCDD2); // أحمر للاختبارات
      return const Color(0xFFC8E6C9); // أخضر للإجازات
    }

    IconData getIcon(String type) {
      if (type == 'today') return Icons.today;
      if (type == 'exam') return Icons.assignment_late;
      return Icons.celebration;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('التقويم الدراسي والخطة الزمنية'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _LegendBadge(color: const Color(0xFFFFF9C4), label: 'اليوم الحالي'),
              _LegendBadge(color: const Color(0xFFFFCDD2), label: 'الاختبارات'),
              _LegendBadge(color: const Color(0xFFC8E6C9), label: 'الإجازات'),
            ],
          ),
          const SizedBox(height: 16),
          ...events.map((e) {
            final type = e['type']!;
            return Card(
              color: getCardColor(type),
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(getIcon(type), color: Colors.black87),
                title: Text(e['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${e['day']} | ${e['hijri']} — ${e['greg']}'),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _LegendBadge extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendBadge({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black26),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }
}
