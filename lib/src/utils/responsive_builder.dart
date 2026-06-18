// import 'package:erp_atcolab/src/utils/responsive.dart';
// import 'package:flutter/material.dart';
//
// class ResponsiveBuilder extends StatelessWidget {
//   final Widget mobile;
//   final Widget? tablet;
//   final Widget? desktop;
//   final Widget? largeDesktop;
//
//   const ResponsiveBuilder({
//     super.key,
//     required this.mobile,
//     this.tablet,
//     this.desktop,
//     this.largeDesktop,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     switch (Responsive.deviceType(context)) {
//       case DeviceType.mobile:
//         return mobile;
//
//       case DeviceType.tablet:
//         return tablet ?? mobile;
//
//       case DeviceType.desktop:
//         return desktop ?? tablet ?? mobile;
//
//       case DeviceType.largeDesktop:
//         return largeDesktop ??
//             desktop ??
//             tablet ??
//             mobile;
//     }
//   }
// }