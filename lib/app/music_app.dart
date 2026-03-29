import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:music_beats/core/theme/export.dart';
import 'package:music_beats/export/export.dart';

class MusicBeats extends ConsumerStatefulWidget {
  const MusicBeats({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MusicBeatsState();
}

class _MusicBeatsState extends ConsumerState<MusicBeats> {
  @override
  Widget build(BuildContext context) {
    final themeData = ref.watch(themeProvider);
    return ScreenUtilInit(
      designSize: Size(context.width, context.height),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => child!,
      child: MaterialApp.router(
        routerConfig: appRouter,
        title: 'Music Beats',
        debugShowCheckedModeBanner: false,
        theme: themeData,
        themeAnimationCurve: Curves.fastLinearToSlowEaseIn,
        themeAnimationDuration: const Duration(milliseconds: 300),
        themeAnimationStyle: const AnimationStyle(
          reverseCurve: Curves.easeInBack,
        ),
        // builder: (context, child) {
        //   return ScreenUtilInit(
        //     designSize: Size(context.width, context.height),
        //     minTextAdapt: true,
        //     splitScreenMode: true,
        //     builder: (context, child) => child!,
        //     child: child,
        //   );
        // },
        // home: const BottomBarMusicApp(),
      ),
    );
  }
}
