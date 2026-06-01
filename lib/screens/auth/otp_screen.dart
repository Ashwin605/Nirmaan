import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_otp_field.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.phone});

  final String phone;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _resendDelaySeconds = 60;

  final _otpFieldKey = GlobalKey<CustomOtpFieldState>();

  Timer? _countdownTimer;
  String _otp = '';
  String? _errorMessage;
  int _secondsRemaining = _resendDelaySeconds;
  bool _canResend = false;
  bool _isVerifying = false;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _countdownTimer?.cancel();
    setState(() {
      _secondsRemaining = _resendDelaySeconds;
      _canResend = false;
    });

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 1) {
        timer.cancel();
        if (mounted) {
          setState(() => _canResend = true);
        }
        return;
      }

      if (mounted) {
        setState(() => _secondsRemaining--);
      }
    });
  }

  String _formatCountdown(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  Future<void> _resendOtp() async {
    if (!_canResend || _isResending) return;

    setState(() {
      _isResending = true;
      _errorMessage = null;
    });

    await Future<void>.delayed(const Duration(milliseconds: 600));

    if (!mounted) return;

    _otpFieldKey.currentState?.clear();
    setState(() {
      _otp = '';
      _isResending = false;
    });
    _startCountdown();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text('A new OTP has been sent to +91 ${widget.phone}'),
      ),
    );
  }

  Future<void> _verifyOtp() async {
    final error = Validators.otp(_otp);
    if (error != null) {
      setState(() => _errorMessage = error);
      return;
    }

    setState(() {
      _errorMessage = null;
      _isVerifying = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    setState(() => _isVerifying = false);
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isCompact = size.width < 600;
    final horizontalPadding = isCompact ? size.width * 0.06 : 32.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
          onPressed: _isVerifying ? null : () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 24,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isCompact ? size.width * 0.9 : 420,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.sms_outlined,
                    size: isCompact ? 56 : 64,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Verify OTP',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'We sent a verification code to\n+91 ${widget.phone}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: AppColors.text.withValues(alpha: 0.72),
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: size.height * 0.05),
                  CustomOtpField(
                    key: _otpFieldKey,
                    errorText: _errorMessage,
                    onChanged: (value) {
                      setState(() {
                        _otp = value;
                        if (_errorMessage != null) {
                          _errorMessage = null;
                        }
                      });
                    },
                    onCompleted: (_) => _verifyOtp(),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _canResend
                            ? "Didn't receive the code?"
                            : 'Resend OTP in ${_formatCountdown(_secondsRemaining)}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.text.withValues(alpha: 0.65),
                        ),
                      ),
                      if (_canResend) ...[
                        const SizedBox(width: 6),
                        TextButton(
                          onPressed: _isResending ? null : _resendOtp,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.secondary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                          ),
                          child: _isResending
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.secondary,
                                  ),
                                )
                              : const Text(
                                  'Resend',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: size.height * 0.04),
                  CustomButton(
                    label: 'Verify',
                    icon: Icons.verified_rounded,
                    isLoading: _isVerifying,
                    onPressed: _isVerifying ? null : _verifyOtp,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
