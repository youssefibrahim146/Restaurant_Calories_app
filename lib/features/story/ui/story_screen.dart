import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/networking/api_constants.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/image_network.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';

class StoryScreen extends StatefulWidget {
  final UserStories user;

  const StoryScreen({super.key, required this.user});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _dragOffset = 0.0;
  int _currentIndex = 0;

  Story get _currentStory => widget.user.stories[_currentIndex];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 10))
      ..forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _nextStory();
      }
    });
  }

  void _nextStory() {
    if (_currentIndex < widget.user.stories.length - 1) {
      setState(() => _currentIndex++);
      _controller.forward(from: 0);
    } else {
      context.pop();
    }
  }

  void _prevStory() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
      _controller.forward(from: 0);
    } else {
      _controller.forward(from: 0);
    }
  }

  void _pauseStory() => _controller.stop();

  void _resumeStory() => _controller.forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalStories = widget.user.stories.length;
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onLongPress: _pauseStory,
        onLongPressUp: _resumeStory,
        onTapDown: (details) {
          final width = MediaQuery.of(context).size.width;
          final isRTL = Directionality.of(context) == TextDirection.rtl;

          if (isRTL) {
            if (details.localPosition.dx < width / 2) {
              _nextStory();
            } else {
              _prevStory();
            }
          } else {
            if (details.localPosition.dx < width / 2) {
              _prevStory();
            } else {
              _nextStory();
            }
          }
        },
        onVerticalDragUpdate: (details) {
          if (details.delta.dy > 0) {
            setState(() {
              _dragOffset += details.delta.dy;
            });
          }
        },
        onVerticalDragEnd: (details) {
          if (_dragOffset > 100) {
            context.pop();
          } else {
            setState(() => _dragOffset = 0.0);
          }
        },
        child: Transform.translate(
          offset: Offset(0, _dragOffset),
          child: Stack(
            children: [
              Center(
                child: AbsorbPointer(
                  child: ImageNetwork(
                    url: '${ApiConstants.socketUrl}${_currentStory.imageUrl}',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.none,
                  ),
                ),
              ),
              PositionedDirectional(
                top: 50,
                start: 16,
                end: 16,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => context.pop(),
                          child: Container(
                            width: 30,
                            height: 30,
                            padding: EdgeInsetsDirectional.all(2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF252725),
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              AppAssets.arrowLeft,
                              colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                              matchTextDirection: true,
                            ),
                          ),
                        ),
                        Text(
                          widget.user.fullName,
                          style: TextStyles.font20SemiBold.copyWith(color: Colors.white),
                        ),
                        Container(
                          width: 30,
                          height: 30,
                          padding: EdgeInsetsDirectional.all(2),
                          // decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          // child: SvgPicture.asset(AppStrings.heart),
                        ),
                      ],
                    ),
                    // AnimatedBuilder(
                    //   animation: _controller,
                    //   builder: (context, child) {
                    //     return LinearProgressIndicator(
                    //       value: _controller.value,
                    //       backgroundColor: const Color(0xFFAFB2AE),
                    //       color: const Color(0xFFF6F6F5),
                    //       minHeight: 8,
                    //       borderRadius: BorderRadius.circular(10),
                    //     );
                    //   },
                    // ),
                    16.margin,
                    Row(
                      children: List.generate(widget.user.stories.length, (index) {
                        if (index == _currentIndex) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsetsDirectional.symmetric(horizontal: 2),
                              child: AnimatedBuilder(
                                animation: _controller,
                                builder: (context, child) {
                                  return LinearProgressIndicator(
                                    value: _controller.value,
                                    backgroundColor: const Color(0xFFAFB2AE),
                                    color: const Color(0xFFF6F6F5),
                                    minHeight: 8,
                                    borderRadius: BorderRadius.circular(4),
                                  );
                                },
                              ),
                            ),
                          );
                        } else if (index < _currentIndex) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsetsDirectional.symmetric(horizontal: 2),
                              child: LinearProgressIndicator(
                                value: 1.0,
                                backgroundColor: const Color(0xFFAFB2AE),
                                color: const Color(0xFFF6F6F5),
                                minHeight: 8,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          );
                        } else {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsetsDirectional.symmetric(horizontal: 2),
                              child: LinearProgressIndicator(
                                value: 0.0,
                                backgroundColor: const Color(0xFFAFB2AE),
                                color: const Color(0xFFF6F6F5),
                                minHeight: 8,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          );
                        }
                      }),
                    ),
                  ],
                ),
              ),
              PositionedDirectional(
                bottom: 0,
                start: 0,
                end: 0,
                child: Container(
                  padding: EdgeInsetsDirectional.symmetric(vertical: 10, horizontal: 16),
                  decoration: BoxDecoration(color: const Color(0xB26D6F6B)),
                  height: 60,
                  child: Text(
                    _currentStory.content,
                    textAlign: TextAlign.center,
                    style: TextStyles.font14Medium.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
