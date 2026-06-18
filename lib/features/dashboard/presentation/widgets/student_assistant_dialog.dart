import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../courses/data/models/course_model.dart';
import '../../../courses/presentation/cubit/catalog_cubit.dart';
import '../../../courses/presentation/cubit/catalog_state.dart';
import '../../data/models/dashboard_summary_model.dart';
import '../../data/models/notice_model.dart';
import '../../data/models/registration_model.dart';

class StudentAssistantDialog extends StatefulWidget {
  final DashboardSummaryModel summary;
  final List<RegistrationModel> registrations;
  final List<NoticeModel> notices;
  final String? studentName;

  const StudentAssistantDialog({
    Key? key,
    required this.summary,
    required this.registrations,
    required this.notices,
    this.studentName,
  }) : super(key: key);

  @override
  State<StudentAssistantDialog> createState() => _StudentAssistantDialogState();
}

class _StudentAssistantDialogState extends State<StudentAssistantDialog> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final List<_AssistantMessage> _messages;

  static const Color primaryColor = Color(0xFF0EA5E9);
  static const Color secondaryColor = Color(0xFF06B6D4);
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  final List<String> _suggestions = const [
    'عرفني بالتطبيق',
    'إزاي أسجل مادة؟',
    'ما هي المواد المتاحة؟',
    'إيه نظام المحتوى داخل المادة؟',
  ];

  @override
  void initState() {
    super.initState();

    final catalogCubit = context.read<CatalogCubit>();
    if (catalogCubit.state is! CatalogLoaded &&
        catalogCubit.state is! CatalogLoading) {
      catalogCubit.loadCourses();
    }

    _messages = [
      _AssistantMessage.bot(
        _buildWelcomeMessage(widget.studentName),
        timestamp: DateTime.now(),
      ),
    ];
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final dialogWidth = constraints.maxWidth > 520
              ? 520.0
              : constraints.maxWidth;
          final dialogHeight = constraints.maxHeight > 680
              ? 680.0
              : constraints.maxHeight;

          return Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: dialogWidth,
              height: dialogHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.16),
                    blurRadius: 30,
                    offset: const Offset(0, 18),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: BlocBuilder<CatalogCubit, CatalogState>(
                      builder: (context, catalogState) {
                        final availableCourses = catalogState is CatalogLoaded
                            ? catalogState.courses
                            : const <CourseModel>[];

                        return Column(
                          children: [
                            _buildSuggestions(),
                            Expanded(
                              child: ListView.builder(
                                controller: _scrollController,
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  8,
                                  16,
                                  12,
                                ),
                                itemCount: _messages.length,
                                itemBuilder: (context, index) {
                                  return _buildMessageBubble(
                                    _messages[index],
                                    availableCourses.isEmpty &&
                                        index == _messages.length - 1 &&
                                        catalogState is CatalogLoading,
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  _buildComposer(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 14, 18),
      decoration: const BoxDecoration(
        gradient: primaryGradient,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.support_agent_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Student Assistant',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Ask about the app, registration, and course system',
                  style: TextStyle(color: Colors.white70, fontSize: 12.5),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestions() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _suggestions.map((suggestion) {
          return ActionChip(
            label: Text(suggestion),
            avatar: const Icon(
              Icons.auto_awesome_rounded,
              size: 16,
              color: primaryColor,
            ),
            backgroundColor: primaryColor.withOpacity(0.08),
            side: BorderSide(color: primaryColor.withOpacity(0.14)),
            onPressed: () => _submitMessage(presetMessage: suggestion),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMessageBubble(_AssistantMessage message, bool isLoadingCourses) {
    final isUser = message.isUser;
    final bubbleColor = isUser ? primaryColor : const Color(0xFFF3F6FB);
    final textColor = isUser ? Colors.white : const Color(0xFF1F2937);
    final alignment = isUser
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          Row(
            mainAxisAlignment: isUser
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isUser) ...[
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.smart_toy_outlined,
                    color: primaryColor,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: bubbleColor,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: Radius.circular(isUser ? 18 : 6),
                      bottomRight: Radius.circular(isUser ? 6 : 18),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message.text,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 14,
                          height: 1.45,
                        ),
                      ),
                      if (isLoadingCourses) ...[
                        const SizedBox(height: 10),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: textColor.withOpacity(0.8),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Loading available courses...',
                              style: TextStyle(
                                color: textColor.withOpacity(0.8),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: EdgeInsets.only(left: isUser ? 0 : 44, right: isUser ? 6 : 0),
            child: Text(
              _formatTime(message.timestamp),
              style: TextStyle(fontSize: 11, color: Colors.grey[500]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComposer() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey[200]!)),
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _submitMessage(),
                decoration: InputDecoration(
                  hintText: 'Ask about subjects, registration, or content...',
                  filled: true,
                  fillColor: Colors.grey[100],
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              decoration: const BoxDecoration(
                gradient: primaryGradient,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: _submitMessage,
                icon: const Icon(Icons.send_rounded, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submitMessage({String? presetMessage}) {
    final rawMessage = presetMessage ?? _messageController.text;
    final message = rawMessage.trim();

    if (message.isEmpty) {
      return;
    }

    final catalogState = context.read<CatalogCubit>().state;
    final availableCourses = catalogState is CatalogLoaded
        ? catalogState.courses
        : const <CourseModel>[];

    final assistant = _StudentAssistantBrain(
      summary: widget.summary,
      registrations: widget.registrations,
      notices: widget.notices,
      availableCourses: availableCourses,
    );

    setState(() {
      _messages.add(
        _AssistantMessage.user(message, timestamp: DateTime.now()),
      );
      _messages.add(
        _AssistantMessage.bot(
          assistant.replyTo(message),
          timestamp: DateTime.now(),
        ),
      );
    });

    _messageController.clear();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) {
        return;
      }

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 80,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
    });
  }

  String _buildWelcomeMessage(String? studentName) {
    final currentSemester =
        '${widget.summary.semester[0].toUpperCase()}${widget.summary.semester.substring(1)} ${widget.summary.year}';
    final studentPrefix = (studentName != null && studentName.trim().isNotEmpty)
        ? 'يا ${studentName.trim()}'
        : '';

    return 'أهلًا $studentPrefix، أنا مساعدك داخل التطبيق.\n'
        'أقدر أوضح لك نظام المواد، خطوات التسجيل، المحتوى الدراسي، والإشعارات المهمة.\n'
        'الفصل الحالي عندك هو $currentSemester وبداخله ${widget.summary.creditHours} ساعة معتمدة مسجلة.';
  }

  String _formatTime(DateTime time) {
    final hour = time.hour > 12 ? time.hour - 12 : (time.hour == 0 ? 12 : time.hour);
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }
}

class _StudentAssistantBrain {
  final DashboardSummaryModel summary;
  final List<RegistrationModel> registrations;
  final List<NoticeModel> notices;
  final List<CourseModel> availableCourses;

  const _StudentAssistantBrain({
    required this.summary,
    required this.registrations,
    required this.notices,
    required this.availableCourses,
  });

  String replyTo(String query) {
    final normalizedQuery = _normalize(query);
    final matchedCourse = _findCourse(normalizedQuery);

    if (matchedCourse != null) {
      return _courseReply(matchedCourse);
    }

    if (_matchesAny(normalizedQuery, ['اهلا', 'السلام', 'hello', 'hi', 'start'])) {
      return _introReply();
    }

    if (_matchesAny(normalizedQuery, [
      'التطبيق',
      'app',
      'home',
      'dashboard',
      'tabs',
      'تبويب',
      'ازاي استخدم',
      'استخدم',
    ])) {
      return _appOverviewReply();
    }

    if (_matchesAny(normalizedQuery, [
      'موادي',
      'مواد',
      'كورساتي',
      'مسجل',
      'registered',
      'current course',
      'current courses',
    ])) {
      return _currentCoursesReply();
    }

    if (_matchesAny(normalizedQuery, [
      'gpa',
      'معدل',
      'ساعات',
      'credit',
      'hours',
      'semester',
      'term',
      'الفصل',
      'الترم',
    ])) {
      return _summaryReply();
    }

    if (_matchesAny(normalizedQuery, [
      'سجل',
      'تسجيل',
      'register',
      'registration',
      'browse',
      'اضيف',
      'أضيف',
      'cart',
      'review',
    ])) {
      return _registrationReply();
    }

    if (_matchesAny(normalizedQuery, [
      'متاح',
      'available',
      'catalog',
      'مقررات',
      'courses available',
      'course list',
    ])) {
      return _availableCoursesReply();
    }

    if (_matchesAny(normalizedQuery, [
      'محتوى',
      'المحتوى',
      'content',
      'week',
      'weeks',
      'video',
      'videos',
      'فيديو',
      'محاضرات',
      'lecture',
      'lectures',
    ])) {
      return _contentReply();
    }

    if (_matchesAny(normalizedQuery, [
      'اعلان',
      'اعلانات',
      'notices',
      'notification',
      'notifications',
      'تنبيه',
      'calendar',
    ])) {
      return _noticesReply();
    }

    if (_matchesAny(normalizedQuery, [
      'سعر',
      'رسوم',
      'تكلفة',
      'price',
      'cost',
      'payment',
      'دفع',
    ])) {
      return _pricingReply();
    }

    if (_matchesAny(normalizedQuery, [
      'prerequisite',
      'prerequisites',
      'متطلب',
      'متطلبات',
      'شرط',
      'شروط',
    ])) {
      return _prerequisitesReply();
    }

    return _fallbackReply();
  }

  String _introReply() {
    return 'أنا موجود علشان أساعدك بسرعة داخل التطبيق.\n'
        'أقدر أشرح لك:\n'
        '• التبويبات الأساسية في الشاشة الرئيسية\n'
        '• المواد الحالية والمواد المتاحة\n'
        '• خطوات التسجيل والدفع\n'
        '• طريقة الوصول إلى محتوى المادة بعد التسجيل';
  }

  String _appOverviewReply() {
    return 'التطبيق عندك منظم بالشكل التالي:\n'
        '• Home: ملخص سريع للمعدل، عدد المواد، والساعات المعتمدة\n'
        '• Courses: المواد التي سجلتها بالفعل\n'
        '• Browse: استكشاف المواد الجديدة والتسجيل فيها\n'
        '• Notices: الإعلانات والتنبيهات المهمة\n'
        'ولو المادة مدفوعة، يظهر لك زر View Content لفتح المحتوى الدراسي داخلها.';
  }

  String _currentCoursesReply() {
    if (registrations.isEmpty) {
      return 'أنت غير مسجل في أي مادة حاليًا.\n'
          'ابدأ من تبويب Browse أو من زر Register ثم أضف المادة للسلة وأكمل المراجعة والدفع.';
    }

    final totalHours = registrations.fold<int>(
      0,
      (sum, item) => sum + item.creditHours,
    );
    final lines = registrations.take(4).map((registration) {
      return '• ${registration.courseCode} - ${registration.courseName} '
          '(${registration.creditHours} ساعات، ${_paymentStatusArabic(registration.paymentStatus)})';
    }).join('\n');

    final remaining = registrations.length - 4;
    final remainingLine = remaining > 0 ? '\n• وهناك $remaining مادة إضافية.' : '';

    return 'أنت مسجل حاليًا في ${registrations.length} مادة بإجمالي $totalHours ساعة معتمدة:\n'
        '$lines$remainingLine\n'
        'أي مادة حالتها Paid يمكن فتح محتواها مباشرة من داخل البطاقة.';
  }

  String _summaryReply() {
    final semesterText =
        '${summary.semester[0].toUpperCase()}${summary.semester.substring(1)} ${summary.year}';

    return 'ملخصك الحالي داخل النظام:\n'
        '• الفصل الدراسي: $semesterText\n'
        '• المعدل الحالي: ${summary.currentGpa.toStringAsFixed(2)}\n'
        '• المواد المسجلة: ${summary.enrolledCourses}\n'
        '• الساعات المعتمدة: ${summary.creditHours}';
  }

  String _registrationReply() {
    return 'خطوات التسجيل الحالية داخل التطبيق بسيطة:\n'
        '1. افتح تبويب Browse أو اضغط Register.\n'
        '2. ابحث عن المادة أو استخدم فلتر الفصل الدراسي.\n'
        '3. أضف المادة المناسبة إلى السلة.\n'
        '4. راجع اختيارك من شاشة Review.\n'
        '5. أكمل الدفع من Payment.\n'
        '6. بعد نجاح الدفع ستقدر تفتح View Content للمادة المسجلة.';
  }

  String _availableCoursesReply() {
    if (availableCourses.isEmpty) {
      return 'ما زلت أجلب قائمة المواد المتاحة من بيانات المشروع.\n'
          'افتح تبويب Browse، أو اسألني بعد لحظة عن المواد المتاحة وسأعرضها لك.';
    }

    final lines = availableCourses.take(5).map((course) {
      final semester = _capitalize(course.semester);
      return '• ${course.courseCode} - ${course.courseName} '
          '(${course.creditHours} ساعات، $semester، ${course.totalPrice.toStringAsFixed(2)} EGP)';
    }).join('\n');

    final remaining = availableCourses.length - 5;
    final remainingLine = remaining > 0 ? '\n• وهناك $remaining مادة أخرى في القائمة.' : '';

    return 'المواد المتاحة حاليًا في بيانات التطبيق:\n'
        '$lines$remainingLine\n'
        'لو تحب مادة بعينها اكتب كودها مثل CS301 أو اسمها وسأشرحها لك.';
  }

  String _contentReply() {
    return 'نظام المادة بعد التسجيل يعمل كالتالي:\n'
        '• بعد الدفع تظهر لك المادة ضمن Current Registrations\n'
        '• من زر View Content تدخل إلى محتوى المادة\n'
        '• المحتوى منظم إلى Weeks\n'
        '• كل Week تحتوي فيديوهات مرتبة داخل المادة\n'
        'والموديل الحالي جاهز لاحقًا لدعم القفل والفتح التدريجي للمحتوى عند ربط الباك إند.';
  }

  String _noticesReply() {
    if (notices.isEmpty) {
      return 'لا توجد إعلانات متاحة الآن داخل البيانات الحالية.';
    }

    final lines = notices.take(3).map((notice) {
      final date = notice.date == null ? '' : ' - ${notice.date}';
      return '• ${notice.title}$date';
    }).join('\n');

    return 'أهم الإعلانات الحالية داخل الشاشة:\n'
        '$lines\n'
        'يمكنك مراجعة التفاصيل الكاملة من تبويب Notices.';
  }

  String _pricingReply() {
    if (availableCourses.isEmpty) {
      final registeredTotal = registrations.fold<double>(
        0,
        (sum, item) => sum + item.amount,
      );
      return 'إجمالي المواد المسجلة لديك حاليًا هو ${registeredTotal.toStringAsFixed(2)} EGP.\n'
          'وعند اكتمال تحميل الكتالوج أقدر أوضح لك تكلفة كل مادة متاحة أيضًا.';
    }

    final firstCourse = availableCourses.first;
    final registeredTotal = registrations.fold<double>(
      0,
      (sum, item) => sum + item.amount,
    );

    return 'في البيانات الحالية السعر لكل ساعة معتمدة يبدأ من '
        '${firstCourse.pricePerCredit.toStringAsFixed(2)} EGP.\n'
        'مثال: مادة ${firstCourse.courseCode} تكلف ${firstCourse.totalPrice.toStringAsFixed(2)} EGP.\n'
        'إجمالي المواد المسجلة عندك الآن هو ${registeredTotal.toStringAsFixed(2)} EGP.';
  }

  String _prerequisitesReply() {
    final coursesWithPrerequisites = availableCourses
        .where((course) => course.prerequisiteIds.isNotEmpty)
        .toList();

    if (coursesWithPrerequisites.isEmpty) {
      return 'في البيانات الحالية لا توجد متطلبات سابقة مضافة على المواد المعروضة.\n'
          'لكن بنية المشروع جاهزة لإضافة prerequisiteIds لاحقًا عند ربط الباك إند.';
    }

    final lines = coursesWithPrerequisites.map((course) {
      return '• ${course.courseCode} يحتاج ${course.prerequisiteIds.length} متطلب سابق';
    }).join('\n');

    return 'المواد التي لديها متطلبات سابقة الآن:\n$lines';
  }

  String _fallbackReply() {
    return 'أقدر أساعدك في 5 مواضيع أساسية الآن:\n'
        '• شرح شاشة الهوم والتبويبات\n'
        '• المواد الحالية والمواد المتاحة\n'
        '• التسجيل والسلة والدفع\n'
        '• نظام المحتوى داخل المادة\n'
        '• الإعلانات والمعدل والساعات\n'
        'جرّب مثلًا: "إزاي أسجل مادة؟" أو "ما هي المواد المتاحة؟"';
  }

  String _courseReply(CourseModel course) {
    final semester = _capitalize(course.semester);
    final prerequisites = course.prerequisiteIds.isEmpty
        ? 'لا توجد متطلبات سابقة مضافة حاليًا'
        : 'لها ${course.prerequisiteIds.length} متطلبات سابقة';

    return 'تفاصيل ${course.courseCode} - ${course.courseName}:\n'
        '• الوصف: ${course.description}\n'
        '• الساعات المعتمدة: ${course.creditHours}\n'
        '• الفصل الدراسي: $semester\n'
        '• التكلفة الإجمالية: ${course.totalPrice.toStringAsFixed(2)} EGP\n'
        '• المتطلبات السابقة: $prerequisites';
  }

  CourseModel? _findCourse(String normalizedQuery) {
    for (final course in availableCourses) {
      final normalizedCode = course.courseCode.toLowerCase();
      final normalizedName = course.courseName.toLowerCase();

      if (normalizedQuery.contains(normalizedCode) ||
          normalizedQuery.contains(normalizedName)) {
        return course;
      }

      final nameWords = normalizedName.split(' ').where((word) => word.length > 3);
      if (nameWords.any(normalizedQuery.contains)) {
        return course;
      }
    }
    return null;
  }

  bool _matchesAny(String query, List<String> keywords) {
    return keywords.any(query.contains);
  }

  String _normalize(String input) {
    return input.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  String _capitalize(String text) {
    if (text.isEmpty) {
      return text;
    }
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  String _paymentStatusArabic(String status) {
    switch (status) {
      case 'paid':
        return 'مدفوعة';
      case 'pending':
        return 'قيد الدفع';
      case 'failed':
        return 'فشل الدفع';
      case 'refunded':
        return 'مسترجعة';
      default:
        return status;
    }
  }
}

class _AssistantMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  const _AssistantMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });

  factory _AssistantMessage.user(String text, {required DateTime timestamp}) {
    return _AssistantMessage(
      text: text,
      isUser: true,
      timestamp: timestamp,
    );
  }

  factory _AssistantMessage.bot(String text, {required DateTime timestamp}) {
    return _AssistantMessage(
      text: text,
      isUser: false,
      timestamp: timestamp,
    );
  }
}
