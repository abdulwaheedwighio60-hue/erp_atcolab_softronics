import 'dart:math' as math;

import 'package:flutter/material.dart';

enum MobileWidthType {
  compact,
  standard,
  large,
  extraLarge,
}

enum MobileHeightType {
  short,
  medium,
  tall,
  extraTall,
}

class Responsive {
  Responsive._();

  // Pixel 7 / Samsung S20 Ultra reference design
  static const double designWidth = 412;
  static const double designHeight = 915;

  static const double mobileMaxWidth = 600;

  // Maximum content width on mobile
  static const double maximumMobileContentWidth = 364;

  // =====================================================
  // SCREEN INFORMATION
  // =====================================================

  static MediaQueryData mediaQuery(
      BuildContext context,
      ) {
    return MediaQuery.of(context);
  }

  static Size screenSize(
      BuildContext context,
      ) {
    return MediaQuery.sizeOf(context);
  }

  static double width(
      BuildContext context,
      ) {
    return screenSize(context).width;
  }

  static double height(
      BuildContext context,
      ) {
    return screenSize(context).height;
  }

  static double safeHeight(
      BuildContext context,
      ) {
    final MediaQueryData query =
    mediaQuery(context);

    return query.size.height -
        query.padding.top -
        query.padding.bottom;
  }

  static double keyboardHeight(
      BuildContext context,
      ) {
    return mediaQuery(context).viewInsets.bottom;
  }

  static bool isKeyboardOpen(
      BuildContext context,
      ) {
    return keyboardHeight(context) > 0;
  }

  static bool isMobile(
      BuildContext context,
      ) {
    return width(context) < mobileMaxWidth;
  }

  static bool isPortrait(
      BuildContext context,
      ) {
    return mediaQuery(context).orientation ==
        Orientation.portrait;
  }

  static bool isLandscape(
      BuildContext context,
      ) {
    return mediaQuery(context).orientation ==
        Orientation.landscape;
  }

  // =====================================================
  // MOBILE WIDTH TYPE
  // =====================================================

  static MobileWidthType mobileWidthType(
      BuildContext context,
      ) {
    final double screenWidth = width(context);

    if (screenWidth < 370) {
      // Example: Galaxy S8+ 360px
      return MobileWidthType.compact;
    }

    if (screenWidth < 400) {
      // Example: iPhone SE 375px
      return MobileWidthType.standard;
    }

    if (screenWidth < 425) {
      // Example: Pixel 7 / S20 Ultra / iPhone XR
      return MobileWidthType.large;
    }

    // Example: iPhone 14 Pro Max 430px
    return MobileWidthType.extraLarge;
  }

  // =====================================================
  // MOBILE HEIGHT TYPE
  // =====================================================

  static MobileHeightType mobileHeightType(
      BuildContext context,
      ) {
    final double screenHeight = height(context);

    if (screenHeight < 720) {
      // iPhone SE: 667px
      return MobileHeightType.short;
    }

    if (screenHeight < 820) {
      // Galaxy S8+: 740px
      return MobileHeightType.medium;
    }

    if (screenHeight < 920) {
      // XR 896, Pixel 7 / S20 Ultra 915
      return MobileHeightType.tall;
    }

    // iPhone 14 Pro Max: 932px+
    return MobileHeightType.extraTall;
  }

  static bool isShortMobile(
      BuildContext context,
      ) {
    return mobileHeightType(context) ==
        MobileHeightType.short;
  }

  static bool isMediumHeightMobile(
      BuildContext context,
      ) {
    return mobileHeightType(context) ==
        MobileHeightType.medium;
  }

  static bool isTallMobile(
      BuildContext context,
      ) {
    final MobileHeightType type =
    mobileHeightType(context);

    return type == MobileHeightType.tall ||
        type == MobileHeightType.extraTall;
  }

  // =====================================================
  // SCALE
  // =====================================================

  static double widthScale(
      BuildContext context,
      ) {
    return width(context) / designWidth;
  }

  static double heightScale(
      BuildContext context,
      ) {
    return height(context) / designHeight;
  }

  static double scale(
      BuildContext context, {
        double minimum = 0.80,
        double maximum = 1.00,
      }) {
    final double calculatedScale = math.min(
      widthScale(context),
      heightScale(context),
    );

    return calculatedScale
        .clamp(minimum, maximum)
        .toDouble();
  }

  static double responsiveValue(
      BuildContext context,
      double designValue, {
        double? minimum,
        double? maximum,
      }) {
    double result =
        designValue * scale(context);

    if (minimum != null) {
      result = math.max(
        result,
        minimum,
      );
    }

    if (maximum != null) {
      result = math.min(
        result,
        maximum,
      );
    }

    return result;
  }

  static double widthValue(
      BuildContext context,
      double designValue, {
        double? minimum,
        double? maximum,
      }) {
    double result =
        designValue * widthScale(context);

    if (minimum != null) {
      result = math.max(
        result,
        minimum,
      );
    }

    if (maximum != null) {
      result = math.min(
        result,
        maximum,
      );
    }

    return result;
  }

  // =====================================================
  // PAGE WIDTH AND PADDING
  // =====================================================

  static double horizontalPadding(
      BuildContext context,
      ) {
    switch (mobileWidthType(context)) {
      case MobileWidthType.compact:
        return 16;

      case MobileWidthType.standard:
        return 18;

      case MobileWidthType.large:
        return 24;

      case MobileWidthType.extraLarge:
        return 28;
    }
  }

  static double verticalPadding(
      BuildContext context,
      ) {
    switch (mobileHeightType(context)) {
      case MobileHeightType.short:
        return 4;

      case MobileHeightType.medium:
        return 5;

      case MobileHeightType.tall:
        return 6;

      case MobileHeightType.extraTall:
        return 8;
    }
  }

  static double availableWidth(
      BuildContext context,
      ) {
    final double result =
        width(context) -
            (horizontalPadding(context) * 2);

    return math.max(
      result,
      0,
    );
  }

  static double mobileContentWidth(
      BuildContext context,
      ) {
    return math.min(
      availableWidth(context),
      maximumMobileContentWidth,
    );
  }

  static EdgeInsets pagePadding(
      BuildContext context,
      ) {
    return EdgeInsets.symmetric(
      horizontal:
      horizontalPadding(context),
      vertical:
      verticalPadding(context),
    );
  }

  // =====================================================
  // PAGE SPACING
  // =====================================================

  static double topSpacing(
      BuildContext context,
      ) {
    switch (mobileHeightType(context)) {
      case MobileHeightType.short:
        return 2;

      case MobileHeightType.medium:
        return 5;

      case MobileHeightType.tall:
        return 8;

      case MobileHeightType.extraTall:
        return 10;
    }
  }

  static double headerWelcomeSpacing(
      BuildContext context,
      ) {
    switch (mobileHeightType(context)) {
      case MobileHeightType.short:
        return 8;

      case MobileHeightType.medium:
        return 10;

      case MobileHeightType.tall:
        return 12;

      case MobileHeightType.extraTall:
        return 14;
    }
  }

  static double welcomeCardSpacing(
      BuildContext context,
      ) {
    switch (mobileHeightType(context)) {
      case MobileHeightType.short:
        return 10;

      case MobileHeightType.medium:
        return 13;

      case MobileHeightType.tall:
        return 50;

      case MobileHeightType.extraTall:
        return 18;
    }
  }

  static double cardSocialMinimumSpacing(
      BuildContext context,
      ) {
    switch (mobileHeightType(context)) {
      case MobileHeightType.short:
        return 12;

      case MobileHeightType.medium:
        return 16;

      case MobileHeightType.tall:
        return 20;

      case MobileHeightType.extraTall:
        return 24;
    }
  }

  static double socialFooterSpacing(
      BuildContext context,
      ) {
    switch (mobileHeightType(context)) {
      case MobileHeightType.short:
        return 7;

      case MobileHeightType.medium:
        return 9;

      case MobileHeightType.tall:
        return 12;

      case MobileHeightType.extraTall:
        return 14;
    }
  }

  static double bottomSpacing(
      BuildContext context,
      ) {
    switch (mobileHeightType(context)) {
      case MobileHeightType.short:
        return 3;

      case MobileHeightType.medium:
        return 5;

      case MobileHeightType.tall:
        return 7;

      case MobileHeightType.extraTall:
        return 9;
    }
  }

  // =====================================================
  // FONT SIZES
  // =====================================================

  static double headingFontSize(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      28,
      minimum: 23,
      maximum: 28,
    );
  }

  static double titleFontSize(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      20,
      minimum: 17,
      maximum: 20,
    );
  }

  static double bodyFontSize(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      14,
      minimum: 12,
      maximum: 14,
    );
  }

  static double fieldFontSize(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      13.5,
      minimum: 12,
      maximum: 13.5,
    );
  }

  static double labelFontSize(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      13,
      minimum: 11.5,
      maximum: 13,
    );
  }

  // =====================================================
  // COMPONENT SIZES
  // =====================================================

  static double loginCardPadding(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      20,
      minimum: 15,
      maximum: 20,
    );
  }

  static double loginCardRadius(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      24,
      minimum: 20,
      maximum: 24,
    );
  }

  static double fieldHeight(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      54,
      minimum: 48,
      maximum: 54,
    );
  }

  static double buttonHeight(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      54,
      minimum: 48,
      maximum: 54,
    );
  }

  static double iconSize(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      22,
      minimum: 19,
      maximum: 22,
    );
  }

  static double logoSize(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      54,
      minimum: 46,
      maximum: 54,
    );
  }

  static double socialIconSize(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      46,
      minimum: 40,
      maximum: 46,
    );
  }

  // =====================================================
  // INTERNAL CARD SPACING
  // =====================================================

  static double cardSectionSpacing(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      14,
      minimum: 9,
      maximum: 14,
    );
  }

  static double labelFieldSpacing(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      7,
      minimum: 5,
      maximum: 7,
    );
  }

  static double fieldSpacing(
      BuildContext context,
      ) {
    return responsiveValue(
      context,
      13,
      minimum: 9,
      maximum: 13,
    );
  }
}