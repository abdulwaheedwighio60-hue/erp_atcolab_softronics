import 'dart:async';
import 'dart:ui';
import 'package:erp_atcolab/src/constants/app_colors.dart';
import 'package:erp_atcolab/src/constants/app_images.dart';
import 'package:erp_atcolab/src/constants/app_string.dart';
import 'package:erp_atcolab/src/models/login_model.dart';
import 'package:erp_atcolab/src/screens/dashboard_screen/dashboard_screen.dart';
import 'package:erp_atcolab/src/services/user_authentication.dart';
import 'package:erp_atcolab/src/utils/responsive.dart';
import 'package:erp_atcolab/src/widgets/app_text.dart';
import 'package:erp_atcolab/src/widgets/app_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _userIdController =
  TextEditingController();

  final TextEditingController _passwordController =
  TextEditingController();

  final FocusNode _userIdFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  final List<CompanyModel> _companies = const [
    CompanyModel(
      id: '001',
      name: 'ATCO Laboratories Limited',
    ),
    CompanyModel(
      id: '002',
      name: 'Softronic Systems',
    ),
    CompanyModel(
      id: '003',
      name: 'Demo Company',
    ),
  ];

  final List<String> _backgroundImages = const [
    AppImages.bannerImage1,
    AppImages.bannerImage2,
  ];

  CompanyModel? _selectedCompany;

  Timer? _backgroundTimer;

  int _currentBackgroundIndex = 0;

  bool _obscurePassword = true;
  bool _rememberMe = false;
  bool _isLoading = false;
  bool _imagesPrecached = false;

  static const String appFontFamily = 'Inter';

  // static const Color primaryGreen = Color(0xFF69BE45);
  // static const Color primaryGreenLight = Color(0xFF7AC94F);
  // static const Color darkBlue = Color(0xFF102738);
  // static const Color darkerBlue = Color(0xFF07141D);
  // static const Color fieldBackground = Color(0xFFF4F7F9);
  // static const Color fieldBorder = Color(0xFFE4E9ED);
  // static const Color bodyTextColor = Color(0xFF5E6B75);

  @override
  void initState() {
    super.initState();

    if (_companies.isNotEmpty) {
      _selectedCompany = _companies.first;
    }

    _startBackgroundSlider();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_imagesPrecached) {
      _imagesPrecached = true;
      _precacheBackgroundImages();
    }
  }

  Future<void> _precacheBackgroundImages() async {
    for (final String imagePath in _backgroundImages) {
      try {
        await precacheImage(
          AssetImage(imagePath),
          context,
        );
      } catch (_) {
        // Gradient fallback will appear if an image is unavailable.
      }
    }
  }

  void _startBackgroundSlider() {
    if (_backgroundImages.length <= 1) {
      return;
    }

    _backgroundTimer?.cancel();

    _backgroundTimer = Timer.periodic(
      const Duration(seconds: 6),
          (_) {
        if (!mounted) {
          return;
        }

        setState(() {
          _currentBackgroundIndex =
              (_currentBackgroundIndex + 1) %
                  _backgroundImages.length;
        });
      },
    );
  }

  void _dismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> _login() async {
    _dismissKeyboard();

    if (_isLoading) {
      return;
    }

    // Form validation
    final bool isValid =
        _formKey.currentState?.validate() ?? false;

    if (!isValid) {
      return;
    }

    final String email =
    _userIdController.text.trim();

    final String password =
        _passwordController.text;

    setState(() {
      _isLoading = true;
    });

    try {
      final UserAuthentication login =
      Provider.of<UserAuthentication>(
        context,
        listen: false,
      );

      // loginUser Map<String, dynamic> return karta hai
      final Map<String, dynamic> result =
      await login.loginUser(
        context: context,
        email: email,
        password: password,
      );

      if (!mounted) {
        return;
      }

      final bool isLoginSuccessful =
          result["success"] == true;

      if (isLoginSuccessful) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: AppText(
                AppString.loginSuccess,
                fontFamily: appFontFamily,
                fontWeight: FontWeight.w600,
              ),
              backgroundColor:
              AppColors.primaryGreen,
              behavior:
              SnackBarBehavior.floating,
            ),
          );

        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => DashboardScreen(),
            ),
        );
      } else {
        final String message =
            result["message"]?.toString() ??
                AppString.invalidEmailPassword;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: AppText(
                message,
                fontFamily: appFontFamily,
                fontWeight: FontWeight.w500,
              ),
              backgroundColor:
              AppColors.error,
              behavior:
              SnackBarBehavior.floating,
            ),
          );
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: AppText(
              'Login failed: $error',
              fontFamily: appFontFamily,
            ),
            backgroundColor:
            AppColors.error,
            behavior:
            SnackBarBehavior.floating,
          ),
        );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _forgotPassword() {
    _dismissKeyboard();

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: AppText(
            AppString.forgetPasswordScreen,
              fontFamily: appFontFamily,
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );

    /*
     * Navigator.pushNamed(
     *   context,
     *   '/forgot-password',
     * );
     */
  }

  @override
  void dispose() {
    _backgroundTimer?.cancel();

    _userIdController.dispose();
    _passwordController.dispose();

    _userIdFocusNode.dispose();
    _passwordFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,

        // Android: time, battery aur network icons white
        statusBarIconBrightness: Brightness.light,

        // iOS: status bar content white
        statusBarBrightness: Brightness.dark,

        // Android navigation bar
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,

        // Android par unwanted contrast background remove
        systemStatusBarContrastEnforced: false,
        systemNavigationBarContrastEnforced: false,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: _dismissKeyboard,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackgroundSlider(),
              _buildDarkOverlay(),
              _buildDecorativeBackground(),
              _buildFixedPageContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundSlider() {
    return Positioned.fill(
      child: ClipRect(
        child: AnimatedSwitcher(
          duration: const Duration(
            milliseconds: 1600,
          ),
          reverseDuration: const Duration(
            milliseconds: 1600,
          ),
          switchInCurve: Curves.easeInOut,
          switchOutCurve: Curves.easeInOut,
          layoutBuilder: (
              Widget? currentChild,
              List<Widget> previousChildren,
              ) {
            return Stack(
              fit: StackFit.expand,
              children: [
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            );
          },
          transitionBuilder: (
              Widget child,
              Animation<double> animation,
              ) {
            final Animation<double> fadeAnimation =
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            );

            final Animation<double> scaleAnimation =
            Tween<double>(
              begin: 1.07,
              end: 1,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              ),
            );

            return FadeTransition(
              opacity: fadeAnimation,
              child: ScaleTransition(
                scale: scaleAnimation,
                child: child,
              ),
            );
          },
          child: ImageFiltered(
            key: ValueKey<int>(
              _currentBackgroundIndex,
            ),
            imageFilter: ImageFilter.blur(
              sigmaX: 3.5,
              sigmaY: 3.5,
            ),
            child: Transform.scale(
              scale: 1.025,
              child: Image.asset(
                _backgroundImages[
                _currentBackgroundIndex],
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                filterQuality: FilterQuality.high,
                errorBuilder: (
                    BuildContext context,
                    Object error,
                    StackTrace? stackTrace,
                    ) {
                  return _buildBackgroundFallback();
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundFallback() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.backgroundBlueStart,
            AppColors.backgroundBlueMiddle,
            AppColors.backgroundBlueEnd,
          ],
        ),
      ),
    );
  }

  Widget _buildDarkOverlay() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [
                0,
                0.30,
                0.68,
                1,
              ],
              colors: [
                 AppColors.overlayTop
                    .withOpacity(0.42),
                 AppColors.overlayUpperMiddle
                    .withOpacity(0.58),
                AppColors.overlayLowerMiddle
                    .withOpacity(0.80),
                AppColors.overlayBottom
                    .withOpacity(0.95),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDecorativeBackground() {
    return Stack(
      children: [
        Positioned(
          top: -120,
          right: -105,
          child: IgnorePointer(
            child: Container(
              width: 290,
              height: 290,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryGreen.withOpacity(0.18),
                    AppColors.primaryGreen.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: -120,
          bottom: -150,
          child: IgnorePointer(
            child: Container(
              width: 310,
              height: 310,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.white.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
  // Widget _buildFixedPageContent() {
  //   return SafeArea(
  //     child: LayoutBuilder(
  //       builder: (
  //           BuildContext context,
  //           BoxConstraints constraints,
  //           ) {
  //         const double horizontalPadding = 15;
  //         const double verticalPadding = 8;
  //
  //         final double availableWidth =
  //             constraints.maxWidth -
  //                 (horizontalPadding * 2);
  //
  //         final double availableHeight =
  //             constraints.maxHeight -
  //                 (verticalPadding * 2);
  //
  //
  //         const double designHeight = 790;
  //
  //         return Padding(
  //           padding: const EdgeInsets.symmetric(
  //             horizontal: horizontalPadding,
  //             vertical: verticalPadding,
  //           ),
  //           child: SizedBox(
  //             width: availableWidth,
  //             height: availableHeight,
  //             child: FittedBox(
  //               fit: BoxFit.scaleDown,
  //               alignment: Alignment.topCenter,
  //               child: SizedBox(
  //                 width: availableWidth,
  //                 height: designHeight,
  //                 child: Column(
  //                   crossAxisAlignment:
  //                   CrossAxisAlignment.stretch,
  //                   children: [
  //                     SizedBox(height: screenHeight * 0.030),
  //                     _buildHeader(),
  //
  //                     SizedBox(height: screenHeight * 0.024),
  //
  //                     _buildWelcomeSection(),
  //
  //                     SizedBox(height: screenHeight * 0.030),
  //
  //                     _buildLoginCard(),
  //
  //                     const Spacer(),
  //
  //                     _buildSocialMediaIcons(),
  //
  //                     SizedBox(height: screenHeight * 0.020),
  //
  //                     _buildFooter(),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  Widget _buildFixedPageContent() {
    return SafeArea(
      child: LayoutBuilder(
        builder: (
            BuildContext context,
            BoxConstraints constraints,
            ) {
          final double horizontalPadding =
          Responsive.horizontalPadding(
            context,
          );

          final double verticalPadding =
          Responsive.verticalPadding(
            context,
          );

          final double availableHeight =
              constraints.maxHeight -
                  (verticalPadding * 2);

          final double contentWidth =
          Responsive.mobileContentWidth(
            context,
          );

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                width: contentWidth,
                height: availableHeight,
                child: CustomScrollView(
                  physics:
                  const ClampingScrollPhysics(),
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior
                      .onDrag,
                  slivers: [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            height:
                            Responsive.topSpacing(
                              context,
                            ),
                          ),

                          _buildHeader(),

                          SizedBox(
                            height: Responsive
                                .headerWelcomeSpacing(
                              context,
                            ),
                          ),

                          _buildWelcomeSection(),

                          SizedBox(
                            height: Responsive
                                .welcomeCardSpacing(
                              context,
                            ),
                          ),

                          _buildLoginCard(),


                          const Spacer(),

                          SizedBox(
                            height: Responsive
                                .cardSocialMinimumSpacing(
                              context,
                            ),
                          ),

                          _buildSocialMediaIcons(),

                          SizedBox(
                            height: Responsive
                                .socialFooterSpacing(
                              context,
                            ),
                          ),

                          _buildFooter(),

                          SizedBox(
                            height:
                            Responsive.bottomSpacing(
                              context,
                            ),
                          ),
                        ],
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
  }
  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.97),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: Colors.white.withOpacity(0.60),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.20),
                blurRadius: 18,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Image.asset(
            AppImages.companyLogo,
            fit: BoxFit.contain,
            // errorBuilder: (
            //     BuildContext context,
            //     Object error,
            //     StackTrace? stackTrace,
            //     ) {
            //   return const Icon(
            //     Icons.business_rounded,
            //     color: AppColors.primaryGreen,
            //     size: 30,
            //   );
            // },
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              AppText(
                AppString.softronics,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                  fontFamily: appFontFamily,
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.4,
                  height: 1.1,
              ),
              SizedBox(height: 4),
              AppText(
                AppString.enterprisesBusinessSolution,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                  fontFamily: appFontFamily,
                  color: AppColors.lightText,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
            ],
          ),
        ),

        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.white.withOpacity(0.10),
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.white.withOpacity(0.18),
            ),
          ),
          child: const Icon(
            Icons.shield_outlined,
            color: AppColors.white,
            size: 19,
          ),
        ),
      ],
    );
  }

  Widget _buildWelcomeSection() {
    return const Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          AppText(
            'Welcome back',
              fontFamily: appFontFamily,
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w700,
              height: 1.08,
              letterSpacing: -0.5,
          ),
          SizedBox(height: 7),
          AppText(
            '${AppString.signInSecureText} '
                '${AppString.businessSolution}',
            maxLines: 2,
              fontFamily: appFontFamily,
              color: AppColors.lightText,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
        ],
      ),
    );
  }

  Widget _buildLoginCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 16,
          sigmaY: 16,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          // padding: const EdgeInsets.fromLTRB(
          //   19,
          //   18,
          //   19,
          //   16,
          // ),
          decoration: BoxDecoration(
            color: AppColors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppColors.white.withOpacity(0.68),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(0.28),
                blurRadius: 30,
                spreadRadius: 1,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  _buildCardHeading(),

                  const SizedBox(height: 15),

                  _buildLabel('Company'),

                  const SizedBox(height: 6),

                  _buildCompanyDropdown(),

                  const SizedBox(height: 12),

                  _buildLabel('User ID'),

                  const SizedBox(height: 6),

                  AppFormField<String>.text(
                    controller: _userIdController,
                    focusNode: _userIdFocusNode,
                    enabled: !_isLoading,
                    hintText: 'Enter your user ID',
                    prefixIcon: Icons.person_outline_rounded,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [
                      AutofillHints.username,
                    ],
                    onFieldSubmitted: (_) {
                      _passwordFocusNode.requestFocus();
                    },
                    textValidator: (String? value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'User ID is required';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  _buildLabel('Password'),

                  const SizedBox(height: 6),

                  AppFormField<String>.text(
                    controller: _passwordController,
                    focusNode: _passwordFocusNode,
                    enabled: !_isLoading,
                    hintText: 'Enter your password',
                    prefixIcon: Icons.lock_outline_rounded,
                    obscureText: _obscurePassword,
                    keyboardType: TextInputType.visiblePassword,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [
                      AutofillHints.password,
                    ],
                    autocorrect: false,
                    enableSuggestions: false,
                    suffixIcon: IconButton(
                      tooltip: _obscurePassword
                          ? 'Show password'
                          : 'Hide password',
                      onPressed: _isLoading
                          ? null
                          : () {
                        setState(() {
                          _obscurePassword =
                          !_obscurePassword;
                        });
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.grey.shade600,
                        size: 20,
                      ),
                    ),
                    onFieldSubmitted: (_) {
                      _login();
                    },
                    textValidator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 6),

                  _buildLoginOptions(),

                  const SizedBox(height: 12),

                  _buildLoginButton(),

                  const SizedBox(height: 13),

                  _buildSecureDivider(),

                  const SizedBox(height: 9),

                  const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        color: AppColors.primaryGreen,
                        size: 17,
                      ),
                      SizedBox(width: 6),
                      Flexible(
                        child: AppText(
                          '${AppString.informationSecurelyProtected}',
                          textAlign: TextAlign.center,
                            fontFamily:
                            appFontFamily,
                            color: AppColors.bodyText,
                            fontSize: 10.5,
                            fontWeight:
                            FontWeight.w500,

                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardHeading() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.lock_person_outlined,
            color: AppColors.primaryGreen,
            size: 21,
          ),
        ),

        const SizedBox(width: 11),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              AppText(
                '${AppString.loginAccountText}',
                  fontFamily: appFontFamily,
                  color: AppColors.darkBlue,
                  fontSize: 18.5,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
              ),
              const SizedBox(height: 3),
              AppText(
                '${AppString.enterCompanyCredentials}',
                  fontFamily: appFontFamily,
                  color: Colors.grey.shade600,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompanyDropdown() {
    return Center(
      child: SizedBox(
        width: 300,
        child: AppFormField<CompanyModel>.dropdown(
          hintText: 'Select company',
          prefixIcon: Icons.business_outlined,
          dropdownValue: _selectedCompany,
          enabled: !_isLoading,
          menuMaxHeight: 260,
          dropdownColor: Colors.white,
          dropdownIcon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.darkBlue,
            size: 22,
          ),
          dropdownItems: _companies.map(
                (CompanyModel company) {
              return DropdownMenuItem<CompanyModel>(
                value: company,
                child: Text(
                  company.displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: appFontFamily,
                    color: AppColors.darkBlue,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            },
          ).toList(),
          onDropdownChanged: (CompanyModel? company) {
            setState(() {
              _selectedCompany = company;
            });
          },
          dropdownValidator: (CompanyModel? value) {
            if (value == null) {
              return 'Please select a company';
            }

            return null;
          },
        ),
      ),
    );
  }

  Widget _buildLoginOptions() {
    return Row(
      children: [
        SizedBox(
          width: 22,
          height: 22,
          child: Checkbox(
            value: _rememberMe,
            activeColor: AppColors.primaryGreen,
            checkColor: Colors.white,
            side: const BorderSide(
              color: AppColors.grey400,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            onChanged: _isLoading
                ? null
                : (bool? value) {
              setState(() {
                _rememberMe = value ?? false;
              });
            },
          ),
        ),

        const SizedBox(width: 7),

        const Expanded(
          child: AppText(
            '${AppString.keepSignedIn}',
              fontFamily: appFontFamily,
              color: AppColors.bodyText,
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
          ),
        ),

        TextButton(
          onPressed:
          _isLoading ? null : _forgotPassword,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primaryGreen,
            padding: const EdgeInsets.symmetric(
              horizontal: 4,
              vertical: 5,
            ),
            minimumSize: Size.zero,
            tapTargetSize:
            MaterialTapTargetSize.shrinkWrap,
          ),
          child: const AppText(
            '${AppString.forgetPassword}',
              fontFamily: appFontFamily,
              color: AppColors.primaryGreen,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,

          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 49,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              AppColors.primaryGreen,
              AppColors.primaryGreenLight,
            ],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: _isLoading
              ? const []
              : [
            BoxShadow(
              color: AppColors.primaryGreen.withOpacity(0.30),
              blurRadius: 16,
              offset: const Offset(0, 7),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: _isLoading ? null : _login,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            disabledBackgroundColor:
            Colors.white.withOpacity(0.12),
            disabledForegroundColor:
            Colors.white.withOpacity(0.80),
            shadowColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(
              milliseconds: 220,
            ),
            child: _isLoading
                ? const SizedBox(
              key: ValueKey<String>('loader'),
              width: 21,
              height: 21,
              child: CircularProgressIndicator(
                strokeWidth: 2.3,
                color: Colors.white,
              ),
            )
                : const Row(
              key: ValueKey<String>('login'),
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                AppText(
                  'LOGIN',
                    fontFamily:
                    appFontFamily,
                    fontSize: 13.5,
                    fontWeight:
                    FontWeight.w800,
                    letterSpacing: 1.3,
                ),
                SizedBox(width: 9),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSecureDivider() {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            color: AppColors.fieldBorder,
            thickness: 1,
            height: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          child: AppText(
            '${AppString.secureAccessText}',
              fontFamily: appFontFamily,
              color: Colors.grey.shade500,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.9,
          ),
        ),
        const Expanded(
          child: Divider(
            color: AppColors.fieldBorder,
            thickness: 1,
            height: 1,
          ),
        ),
      ],
    );
  }



  Widget _buildSocialMediaIcons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialIcon(
          icon: FontAwesomeIcons.linkedinIn,
          tooltip: 'LinkedIn',
          onTap: () {
            // LinkedIn URL open karein.
          },
        ),
        const SizedBox(width: 12),
        _buildSocialIcon(
          icon: FontAwesomeIcons.xTwitter,
          tooltip: 'X / Twitter',
          onTap: () {
            // X / Twitter URL open karein.
          },
        ),
        const SizedBox(width: 12),
        _buildSocialIcon(
          icon: FontAwesomeIcons.facebookF,
          tooltip: 'Facebook',
          onTap: () {
            // Facebook URL open karein.
          },
        ),
      ],
    );
  }

  Widget _buildSocialIcon({
    required FaIconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.18),
              ),
            ),
            child: FaIcon(
              icon,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
      ),
    );
  }
  Widget _buildLabel(String text) {
    return AppText(
      text,
        fontFamily: appFontFamily,
        color: AppColors.darkBlue,
        fontSize: 12,
        fontWeight: FontWeight.w700,
    );
  }


  Widget _buildFooter() {
    return const Column(
      children: [
        AppText(
          '${AppString.appVersion}',
          textAlign: TextAlign.center,
            fontFamily: appFontFamily,
            color: Colors.white60,
            fontSize: 9.5,
            fontWeight: FontWeight.w500,

        ),
        SizedBox(height: 3),
        AppText(
          '${AppString.softronicSystem}',
          textAlign: TextAlign.center,
            fontFamily: appFontFamily,
            color: Colors.white70,
            fontSize: 9.5,
            fontWeight: FontWeight.w400,
          ),
      ],
    );
  }
}