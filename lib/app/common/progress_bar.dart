import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'colors.dart';

class ProgressBar extends StatelessWidget {
  final bool inAsyncCall;
  final bool wantText;
  final double opacity;
  final Color color;
  final Widget? progressIndicator;
  final String? textValue;
  final Offset? offset;
  final bool dismissible;
  final Widget child;
  final double blur;

  const ProgressBar({
    Key? key,
    required this.inAsyncCall,
    this.wantText = false,
    this.opacity = .4,
    this.color = Colors.grey,
    this.progressIndicator,
    this.textValue,
    this.offset,
    this.dismissible = false,
    required this.child,
    this.blur = .8,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!inAsyncCall) return child;

    // Fallback indicator if custom not provided
    final Widget loader = progressIndicator ??
        CupertinoActivityIndicator(
          radius: 20.0,
          color: primaryColor,
        );

    // Positioning the loader
    final Widget layoutProgressIndicator = offset == null
        ? Center(child: loader)
        : Positioned(
      left: offset!.dx,
      top: offset!.dy,
      child: loader,
    );

    return Stack(
      children: [
        child,
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Opacity(
            opacity: opacity,
            child: ModalBarrier(
              dismissible: dismissible,
              color: color,
            ),
          ),
        ),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              layoutProgressIndicator,
              if (wantText) SizedBox(height: 2.h),
              if (wantText)
                Text(
                  textValue ??
                      'Searching quotes from\nyour local taxi operators…',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 16.sp,
                    color: primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
