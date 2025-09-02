import 'package:demo_task/ui/theme/bloc/theme_bloc.dart';
import 'package:demo_task/ui/theme/bloc/theme_event.dart';
import 'package:demo_task/ui/theme/bloc/theme_state.dart';
import 'package:demo_task/utils/app_color.dart';
import 'package:demo_task/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:demo_task/ui/audio_list/bloc/audio_bloc.dart';
import 'package:demo_task/ui/audio_list/bloc/audio_event.dart';
import 'package:demo_task/ui/audio_list/bloc/audio_state.dart';
import 'package:demo_task/model/episode_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class EpisodePlayerScreen extends StatefulWidget {
  final Episode episode;
  const EpisodePlayerScreen({super.key, required this.episode});

  @override
  State<EpisodePlayerScreen> createState() => _EpisodePlayerScreenState();
}

class _EpisodePlayerScreenState extends State<EpisodePlayerScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AudioBloc>().add(SetAudioSourceEvent(widget.episode.audioUrl));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return Scaffold(
          backgroundColor: themeState.isDarkMode ? ColorConstants.blackColor : ColorConstants.primaryColor,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            elevation: 0,
            backgroundColor: themeState.isDarkMode ? ColorConstants.blackColor : ColorConstants.primaryColor,
            leading: InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: const Icon(
                Icons.arrow_back_ios,
                color: ColorConstants.whiteColor,
              ),
            ),
            actions: [
              InkWell(
                onTap: () {
                  context.read<ThemeBloc>().add(ToggleTheme());
                },
                child: Image.asset(ImageConstant.appBarIcon),
              ),
            ],
          ),
          body: BlocBuilder<AudioBloc, AudioState>(
            builder: (context, audioState) {
              if (audioState.error != null) {
                return Center(
                  child: Text(
                    audioState.error!,
                    style: GoogleFonts.outfit(
                      textStyle: Theme.of(context).textTheme.displayLarge,
                      fontSize: 14.sp,
                      color: ColorConstants.whiteColor,
                    ),
                  ),
                );
              }
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: Image.asset(
                            ImageConstant.playerImage,
                            width: 250,
                            height: 250,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          "The Blockchain Experience",
                          style: GoogleFonts.outfit(
                            textStyle: Theme.of(context).textTheme.displayLarge,
                            fontSize: 17.sp,
                            color: ColorConstants.whiteColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          "Media3 Labs LLC",
                          style: GoogleFonts.outfit(
                            textStyle: Theme.of(context).textTheme.displayLarge,
                            fontSize: 14.sp,
                            color: ColorConstants.whiteColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.episode.description,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            textStyle: Theme.of(context).textTheme.displayLarge,
                            fontSize: 14.sp,
                            color: ColorConstants.whiteColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Slider(
                          value: audioState.position.inSeconds.toDouble().clamp(0.0, audioState.duration.inSeconds.toDouble()),
                          max: audioState.duration.inSeconds.toDouble(),
                          activeColor: ColorConstants.whiteColor,
                          inactiveColor: Colors.grey[300],
                          onChanged: (value) {
                            context.read<AudioBloc>().add(SeekEvent(Duration(seconds: value.toInt())));
                          },
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 6.w, right: 6.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _formatDuration(audioState.position),
                                style: GoogleFonts.outfit(
                                  textStyle: Theme.of(context).textTheme.displayLarge,
                                  fontSize: 13.sp,
                                  color: ColorConstants.whiteColor,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                _formatDuration(audioState.duration),
                                style: GoogleFonts.outfit(
                                  textStyle: Theme.of(context).textTheme.displayLarge,
                                  fontSize: 13.sp,
                                  color: ColorConstants.whiteColor,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 2.h),
                        SizedBox(
                          width: 20.w,
                          height: 5.h,
                          child: Card(
                            elevation: 3,
                            color: ColorConstants.secondaryColor,
                            child: Center(
                              child: DropdownButton<double>(
                                value: audioState.playbackSpeed,
                                underline: const SizedBox(),
                                iconDisabledColor: ColorConstants.whiteColor,
                                iconEnabledColor: ColorConstants.whiteColor,
                                style: GoogleFonts.outfit(
                                  textStyle: Theme.of(context).textTheme.displayLarge,
                                  fontSize: 13.sp,
                                  color: ColorConstants.whiteColor,
                                  fontWeight: FontWeight.w400,
                                ),
                                dropdownColor: Colors.grey,
                                items: [
                                  DropdownMenuItem(
                                    value: 0.5,
                                    child: Text(
                                      '0.5x',
                                      style: GoogleFonts.outfit(
                                        textStyle: Theme.of(context).textTheme.displayLarge,
                                        fontSize: 13.sp,
                                        color: ColorConstants.whiteColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  DropdownMenuItem(
                                    value: 1.0,
                                    child: Text(
                                      '1.0x',
                                      style: GoogleFonts.outfit(
                                        textStyle: Theme.of(context).textTheme.displayLarge,
                                        fontSize: 13.sp,
                                        color: ColorConstants.whiteColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  DropdownMenuItem(
                                    value: 1.5,
                                    child: Text(
                                      '1.5x',
                                      style: GoogleFonts.outfit(
                                        textStyle: Theme.of(context).textTheme.displayLarge,
                                        fontSize: 13.sp,
                                        color: ColorConstants.whiteColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  DropdownMenuItem(
                                    value: 2.0,
                                    child: Text(
                                      '2.0x',
                                      style: GoogleFonts.outfit(
                                        textStyle: Theme.of(context).textTheme.displayLarge,
                                        fontSize: 13.sp,
                                        color: ColorConstants.whiteColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ],
                                onChanged: (value) {
                                  if (value != null) {
                                    context.read<AudioBloc>().add(ChangeSpeedEvent(value));
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              iconSize: 40,
                              icon: const Icon(
                                Icons.replay_10,
                                color: ColorConstants.whiteColor,
                              ),
                              onPressed: () {
                                final newPosition = audioState.position - const Duration(seconds: 10);
                                context.read<AudioBloc>().add(SeekEvent(newPosition.inSeconds < 0 ? Duration.zero : newPosition));
                              },
                              tooltip: 'Rewind 10 seconds',
                            ),
                            const SizedBox(width: 20),
                            IconButton(
                              iconSize: 60,
                              icon: Icon(
                                audioState.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                                color: ColorConstants.whiteColor,
                              ),
                              onPressed: () {
                                context.read<AudioBloc>().add(PlayPauseEvent(!audioState.isPlaying));
                              },
                              tooltip: audioState.isPlaying ? 'Pause' : 'Play',
                            ),
                            const SizedBox(width: 20),
                            IconButton(
                              iconSize: 40,
                              icon: const Icon(
                                Icons.forward_10,
                                color: ColorConstants.whiteColor,
                              ),
                              onPressed: () {
                                final newPosition = audioState.position + const Duration(seconds: 10);
                                context
                                    .read<AudioBloc>()
                                    .add(SeekEvent(newPosition > audioState.duration ? audioState.duration : newPosition));
                              },
                              tooltip: 'Forward 10 seconds',
                            ),
                          ],
                        ),
                        SizedBox(height: 2.h),
                        Container(
                          height: 7.h,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(25), color: ColorConstants.secondaryColor),
                          child: Padding(
                            padding: EdgeInsets.only(left: 3.w, right: 3.w, top: 1.h, bottom: 1.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ClipOval(child: Image.asset(ImageConstant.playerDetailsImage)),
                                SizedBox(width: 3.w),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "The Blockchain Experience",
                                      style: GoogleFonts.outfit(
                                        textStyle: Theme.of(context).textTheme.displayLarge,
                                        fontSize: 16.sp,
                                        color: ColorConstants.whiteColor,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 0.6.h),
                                    Text(
                                      widget.episode.title,
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.outfit(
                                        textStyle: Theme.of(context).textTheme.displayLarge,
                                        fontSize: 14.sp,
                                        color: ColorConstants.whiteColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Image.asset(ImageConstant.playAudioIcon),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
