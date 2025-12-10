import 'package:flutter/material.dart';

class StepProgressBar extends StatelessWidget {
  final int currentStep; // the current step
  final int totalSteps; // total number of steps in the progress bar
  final double circleSize; // radius of each circle
  final Color
  circleColorActive; // color when active (completed or current step)
  final Color
  circleColorInactive; // color when inactive (future steps)
  final double
  fontSize; // font size for the step number inside the circle
  final FontWeight fontWeight; // font weight for the step no
  final Color fontColorActive;
  final Color fontColorInactive;
  final double
  spacing; // spacing between each step (the line between)

  const StepProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.circleSize = 50,
    this.circleColorActive = const Color(0xFF027C68),
    this.circleColorInactive = const Color(0xFFFFFFFF),
    this.fontSize = 18,
    this.fontWeight = FontWeight.w500,
    this.fontColorActive = const Color(0xFFFFFFFF),
    this.fontColorInactive = const Color(0xFF000000),
    this.spacing = 30,
  });

  const StepProgressBar.standard({Key? key, required int currentStep})
    : this(
        key: key,
        currentStep: currentStep,
        totalSteps: 2,
        circleSize: 25,
        circleColorActive: const Color(0xFF027C68),
        circleColorInactive: const Color(0xFFFFFFFF),
        fontSize: 18,
        fontWeight: FontWeight.w500,
        fontColorActive: const Color(0xFFFFFFFF),
        fontColorInactive: const Color(0xFF000000),
        spacing: 30,
      );

  @override
  Widget build(BuildContext context) {
    // list to hold the widgets
    List<Widget> steps = [];

    // loop each step no from 1 to total steps
    for (int i = 1; i <= totalSteps; i++) {
      // if theis step should be active
      final bool isActive = i <= currentStep;

      // add the circle indiator
      steps.add(
        Material(
          elevation: 2,
          shape: CircleBorder(),
          color: isActive ? circleColorActive : circleColorInactive,
          child: CircleAvatar(
            radius: circleSize,
            backgroundColor: Colors.transparent,
            child: Text(
              '$i',
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: fontWeight,
                color: isActive ? fontColorActive : fontColorInactive,
              ),
            ),
          ),
        ),
      );
      if (i != totalSteps) {
        final bool isActive = i < currentStep;

        steps.add(
          Container(
            width: spacing,
            height: 2,
            alignment: Alignment.center,
            color: isActive ? circleColorActive : circleColorInactive,
            margin: EdgeInsets.symmetric(horizontal: 0),
          ),
        );
      }
    }

    return Row(mainAxisSize: MainAxisSize.min, children: steps);
  }
}
