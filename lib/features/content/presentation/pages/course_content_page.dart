import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../cubit/content_cubit.dart';
import '../cubit/content_state.dart';
import '../widgets/week_card.dart';
import '../widgets/content_list_item.dart';

class CourseContentPage extends StatefulWidget {
  final int courseId;
  final String courseCode;
  final String courseName;

  const CourseContentPage({
    super.key,
    required this.courseId,
    required this.courseCode,
    required this.courseName,
  });

  @override
  State<CourseContentPage> createState() => _CourseContentPageState();
}

class _CourseContentPageState extends State<CourseContentPage> {
  int _selectedWeekIndex = 0;

  @override
  void initState() {
    super.initState();

    print('🟧 [CourseContentPage] initState');
    print('🟧 [CourseContentPage] courseId = ${widget.courseId}');
    print('🟧 [CourseContentPage] courseCode = ${widget.courseCode}');
    print('🟧 [CourseContentPage] courseName = ${widget.courseName}');

    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('🟧 [CourseContentPage] postFrameCallback -> loadCourseContent');

      context.read<ContentCubit>().loadCourseContent(
        courseId: widget.courseId,
        courseCode: widget.courseCode,
        courseName: widget.courseName,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    print('🟧 [CourseContentPage] build');

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Course Content',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: BlocBuilder<ContentCubit, ContentState>(
        builder: (context, state) {
          print('🟧 [CourseContentPage] BlocBuilder state = $state');

          if (state is ContentLoading) {
            print('🟧 [CourseContentPage] UI -> Loading');
            return const Center(child: LoadingIndicator());
          }

          if (state is ContentError) {
            print('❌ [CourseContentPage] UI -> Error = ${state.message}');

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(state.message, textAlign: TextAlign.center),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      print('🔁 [CourseContentPage] Retry pressed');

                      context.read<ContentCubit>().loadCourseContent(
                        courseId: widget.courseId,
                        courseCode: widget.courseCode,
                        courseName: widget.courseName,
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is ContentLoaded) {
            print('✅ [CourseContentPage] UI -> Loaded');
            print('✅ [CourseContentPage] weeks length = ${state.weeks.length}');

            if (state.weeks.isEmpty) {
              print('⚠️ [CourseContentPage] UI -> Empty weeks');
              return const Center(child: Text('No content available yet'));
            }

            // ضمان عدم خروج الـ Index عن الحدود عند التحديث
            if (_selectedWeekIndex >= state.weeks.length) {
              _selectedWeekIndex = 0;
            }

            final currentWeek = state.weeks[_selectedWeekIndex];

            // حساب إجمالي المواد للكورس كاملاً لعرضها في الكارت العلوي
            int totalVideos = 0;
            int totalDocs = 0;
            int totalQuizzes = 0;
            int overallCompleted = 0;
            int overallTotal = 0;

            for (var w in state.weeks) {
              overallCompleted += w.completed;
              overallTotal += w.total;
              for (var item in w.content) {
                switch (item.contentType.toLowerCase()) {
                  case 'video':
                    totalVideos++;
                    break;
                  case 'document':
                  case 'pdf':
                    totalDocs++;
                    break;
                  case 'assignment':
                    totalQuizzes++;
                    break;
                }
              }
            }

            double progress = overallTotal > 0
                ? overallCompleted / overallTotal
                : 0.0;

            return RefreshIndicator(
              onRefresh: () {
                print('🔁 [CourseContentPage] pull to refresh');
                return context.read<ContentCubit>().refresh(
                  courseId: widget.courseId,
                  courseCode: widget.courseCode,
                  courseName: widget.courseName,
                );
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. كارت إحصائيات الكورس العلوي
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.withOpacity(0.2)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Course: ${widget.courseName}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 8,
                              backgroundColor: Colors.grey[200],
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.blue,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '$totalVideos videos, $totalDocs docs, $totalQuizzes quiz',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 2. شريط الأسابيع الأفقي
                    SizedBox(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.weeks.length,
                        itemBuilder: (context, index) {
                          final isSelected = index == _selectedWeekIndex;
                          print(
                            '🟧 [CourseContentPage] building WeekCard index = $index, isSelected = $isSelected',
                          );

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedWeekIndex = index;
                              });
                            },
                            child: WeekCard(
                              week: state.weeks[index],
                              isSelected: isSelected,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 3. عرض تصنيفات الأسبوع الحالي المختار القابلة للفتح والطي
                    _buildCategoryExpandableSection(
                      title: 'Videos',
                      items: currentWeek.content
                          .where((i) => i.contentType.toLowerCase() == 'video')
                          .toList(),
                    ),
                    _buildCategoryExpandableSection(
                      title: 'Docs',
                      items: currentWeek.content
                          .where(
                            (i) =>
                                i.contentType.toLowerCase() == 'document' ||
                                i.contentType.toLowerCase() == 'pdf',
                          )
                          .toList(),
                    ),
                    _buildCategoryExpandableSection(
                      title: 'Quizzes',
                      items: currentWeek.content
                          .where(
                            (i) => i.contentType.toLowerCase() == 'assignment',
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            );
          }

          print('⚠️ [CourseContentPage] UI -> Initial / Empty widget');
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCategoryExpandableSection({
    required String title,
    required List<dynamic> items,
  }) {
    int completedCount = items.where((element) => element.isCompleted).length;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded:
              title == 'Videos', // يفتح قسم الفيديو تلقائياً محاكاة للتصميم
          title: Row(
            children: [
              Text(
                '$title ($completedCount/${items.length})',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
              const Spacer(),
              if (title == 'Videos')
                const Icon(Icons.circle, size: 10, color: Colors.blue)
              else if (title == 'Docs')
                const Icon(Icons.circle, size: 10, color: Colors.red)
              else
                const Icon(Icons.circle, size: 10, color: Colors.orange),
            ],
          ),
          iconColor: Colors.grey,
          collapsedIconColor: Colors.grey,
          children: [
            if (items.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'No items available in this category',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                    Divider(height: 1, color: Colors.grey[100]),
                itemBuilder: (context, index) {
                  return ContentListItem(item: items[index], index: index + 1);
                },
              ),
          ],
        ),
      ),
    );
  }
}
