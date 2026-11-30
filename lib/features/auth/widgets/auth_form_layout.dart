import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// The page layout of the auth form screens (login, register, ...): a back arrow at the top and the content vertically centered below it, scrolling when the keyboard needs the space. Params: [onBack]: called when the back arrow is tapped. [children]: the screen content, stretched to the full width.
class AuthFormLayout extends StatelessWidget {
  final VoidCallback onBack;
  final List<Widget> children;

  const AuthFormLayout({
    super.key,
    required this.onBack,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: LayoutBuilder(
              // Fills the screen so the content can be vertically centered, but scrolls when the keyboard is open.
              builder: (context, constraints) => SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: getHeight(AppDimensions.space10)),

                        // Back
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: GestureDetector(
                            onTap: onBack,
                            behavior: HitTestBehavior.opaque,
                            child: Transform.flip(
                              flipX:
                                  Directionality.of(context) ==
                                  TextDirection.rtl,
                              child: CustomSvgIcon(
                                assetName: IconPath.backArrow,
                                width: getRadius(AppDimensions.icon32),
                                height: getRadius(AppDimensions.icon32),
                                color: colors.textSecondary,
                              ),
                            ),
                          ),
                        ),

                        // Content
                        Expanded(
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(
                                  height: getHeight(AppDimensions.space24),
                                ),
                                ...children,
                                SizedBox(
                                  height: getHeight(AppDimensions.space24),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
