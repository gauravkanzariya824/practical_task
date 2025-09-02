import 'package:demo_task/model/episode_list.dart';
import 'package:demo_task/ui/audio_list/ui/episode_player_screen.dart';

import 'package:demo_task/ui/theme/bloc/theme_bloc.dart';
import 'package:demo_task/ui/theme/bloc/theme_event.dart';
import 'package:demo_task/ui/theme/bloc/theme_state.dart';
import 'package:demo_task/utils/GradientBorderPainter.dart';
import 'package:demo_task/utils/app_color.dart';
import 'package:demo_task/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class EpisodeDetailsScreen extends StatefulWidget {
  const EpisodeDetailsScreen({super.key, required});

  @override
  State<EpisodeDetailsScreen> createState() => _EpisodeDetailsScreenState();
}

class _EpisodeDetailsScreenState extends State<EpisodeDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: state.isDarkMode ? ColorConstants.blackColor : ColorConstants.primaryColor,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            elevation: 0,
            backgroundColor: state.isDarkMode ? ColorConstants.blackColor : ColorConstants.primaryColor,
            leading: InkWell(
              /* onTap: () {
                Navigator.of(context).pop();
              },*/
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
                  child: Image.asset(ImageConstant.appBarIcon))
            ],
          ),
          body: BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              return Padding(
                padding: EdgeInsets.only(left: 3.w, right: 3.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisSize: ,
                  children: [
                    Center(child: Image.asset(ImageConstant.playerDetailsImage, width: 45.w, height: 22.h, fit: BoxFit.fill)),
                    SizedBox(
                      height: 3.h,
                    ),
                    Text(
                      "The Blockchain Experience",
                      style: GoogleFonts.outfit(
                        textStyle: Theme.of(context).textTheme.displayLarge,
                        fontSize: 17.sp,
                        color: ColorConstants.whiteColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(
                      height: 0.5.h,
                    ),
                    Text(
                      "Media3 Labs LLC",
                      style: GoogleFonts.outfit(
                        textStyle: Theme.of(context).textTheme.displayLarge,
                        fontSize: 14.sp,
                        color: ColorConstants.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Text(
                      "Welcome to The Blockchain Experience, a podcast hosted by meta-david, where we dive deep into the world of blockchain technology including, web3, NFTs, and decentralized systems. Join us on an exhilarating journey through this transformative digital landscape, exploring the groundbreaking applications, potential disruptions, and fascinating stories that emerge from the blockchain revolution.",
                      style: GoogleFonts.outfit(
                        textStyle: Theme.of(context).textTheme.displayLarge,
                        fontSize: 14.sp,
                        color: ColorConstants.whiteColor,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                      ),
                    ),
                    SizedBox(
                      height: 3.h,
                    ),
                    Text(
                      "Available episodes",
                      style: GoogleFonts.outfit(
                        textStyle: Theme.of(context).textTheme.displayLarge,
                        fontSize: 15.sp,
                        color: ColorConstants.whiteColor,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.normal,
                      ),
                    ),
                    SizedBox(
                      height: 3.h,
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: episodes.length,
                        itemBuilder: (context, index) {
                          final episode = episodes[index];
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EpisodePlayerScreen(episode: episode),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomPaint(
                                painter: GradientBorderPainter(
                                  gradient: const LinearGradient(colors: [
                                    ColorConstants.blueColors,
                                    Colors.orange,
                                  ]),
                                  borderWidth: 0.7.h,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: 10.h,
                                  decoration: BoxDecoration(
                                    color: state.isDarkMode ? ColorConstants.blackColor : ColorConstants.primaryColor, // Inner color
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 3.w, right: 3.w, top: 1.h),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                episode.title,
                                                style: GoogleFonts.outfit(
                                                  textStyle: Theme.of(context).textTheme.displayLarge,
                                                  fontSize: 15.sp,
                                                  color: ColorConstants.whiteColor,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle: FontStyle.normal,
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.only(top: 0.7.h),
                                                child: Text(
                                                  episode.duration,
                                                  style: GoogleFonts.outfit(
                                                    textStyle: Theme.of(context).textTheme.displayLarge,
                                                    fontSize: 13.sp,
                                                    color: ColorConstants.grayColor,
                                                    fontWeight: FontWeight.w400,
                                                    fontStyle: FontStyle.normal,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.only(top: 0.7.h),
                                                child: Text(
                                                  episode.description,
                                                  maxLines: 3,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: GoogleFonts.outfit(
                                                    textStyle: Theme.of(context).textTheme.displayLarge,
                                                    fontSize: 13.sp,
                                                    color: ColorConstants.whiteColor,
                                                    fontWeight: FontWeight.w400,
                                                    fontStyle: FontStyle.normal,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.play_circle_filled,
                                              color: ColorConstants.whiteColor,
                                            ),
                                            SizedBox(
                                              height: 0.2.h,
                                            ),
                                            Text(
                                              "13.00",
                                              style: GoogleFonts.outfit(
                                                textStyle: Theme.of(context).textTheme.displayLarge,
                                                fontSize: 13.sp,
                                                color: ColorConstants.grayColor,
                                                fontWeight: FontWeight.w400,
                                                fontStyle: FontStyle.normal,
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
