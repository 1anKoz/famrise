import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/enums/mode.dart';
import 'package:flutter/material.dart';

class TalkStep {
  final String title;
  final Widget content;

  TalkStep({
    required this.title,
    required this.content,
  });
}

class TalkStepper extends StatefulWidget {
  final List<TalkStep> steps;
  final int currentStep;
  final Function(int) onStepChanged;
  final Mode mode;

  const TalkStepper({
    super.key,
    required this.steps,
    required this.currentStep,
    required this.onStepChanged,
    required this.mode,
  });

  @override
  State<TalkStepper> createState() => _TalkStepperState();
}

class _TalkStepperState extends State<TalkStepper> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildStepIndicator(),
        const SizedBox(height: 24),
        _buildStepContent(),
      ],
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: FamRiseColorPalette.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: FamRiseColorPalette.blackGreySwatch[300]!
                .withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: widget.mode.color[200]!,
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          widget.steps.length * 2 - 1,
          (index) {
            // If even index, it's a step
            if (index % 2 == 0) {
              final stepIndex = index ~/ 2;
              return _buildStep(stepIndex);
            } else {
              // It's a connector
              return Expanded(
                child: Container(
                  height: 2,
                  color: widget.currentStep > index ~/ 2
                      ? widget.mode.color[500]
                      : FamRiseColorPalette.blackGreySwatch[300],
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildStep(int index) {
    final isActive = widget.currentStep == index;
    final isCompleted = widget.currentStep > index;

    return GestureDetector(
      onTap: () => widget.onStepChanged(index),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isActive || isCompleted
                  ? widget.mode.color[500]
                  : FamRiseColorPalette.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isActive || isCompleted
                    ? widget.mode.color[500]!
                    : FamRiseColorPalette.blackGreySwatch[300]!,
                width: 2,
              ),
            ),
            child: Center(
              child: isCompleted
                  ? Icon(
                      Icons.check,
                      color: FamRiseColorPalette.white,
                      size: 24,
                    )
                  : Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: isActive
                            ? FamRiseColorPalette.white
                            : FamRiseColorPalette.blackGreySwatch[700],
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.steps[index].title,
            style: TextStyle(
              color: isActive || isCompleted
                  ? widget.mode.color[700]
                  : FamRiseColorPalette.blackGreySwatch[700],
              fontWeight:
                  isActive || isCompleted ? FontWeight.bold : FontWeight.normal,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.1, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: KeyedSubtree(
        key: ValueKey<int>(widget.currentStep),
        child: widget.steps[widget.currentStep].content,
      ),
    );
  }
}

extension ColorExtension on Color {
  Color withValues({int? red, int? green, int? blue, double? alpha}) {
    return Color.fromRGBO(
      red ?? this.red,
      green ?? this.green,
      blue ?? this.blue,
      alpha ?? this.opacity,
    );
  }
}
