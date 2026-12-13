import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../screens/dad_screen.dart';
import '../theme.dart';
import 'pin_store.dart';

/// The gate in front of Dad's controls. On first use it asks Dad to set a
/// 4-digit PIN (entered twice); after that it asks for the PIN. On success it
/// replaces itself with the controls screen.
class CaregiverGate extends ConsumerStatefulWidget {
  const CaregiverGate({super.key, this.changePin = false});

  /// When true, this is a "set a new PIN" flow launched from inside the
  /// controls (Dad is already authenticated): always ask for a new PIN twice,
  /// and on success just pop back instead of opening the controls.
  final bool changePin;

  @override
  ConsumerState<CaregiverGate> createState() => _CaregiverGateState();
}

class _CaregiverGateState extends ConsumerState<CaregiverGate> {
  bool? _pinIsSet; // null = still loading
  String _entered = '';
  String? _firstEntry; // during set: the first of the two entries
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    if (widget.changePin) {
      _pinIsSet = true; // skip the loading spinner; _settingUp forces set mode
      return;
    }
    ref.read(pinStoreProvider).isPinSet().then((set) {
      if (mounted) setState(() => _pinIsSet = set);
    });
  }

  bool get _settingUp => widget.changePin || _pinIsSet == false;

  String get _prompt {
    if (_settingUp) {
      if (_firstEntry != null) return 'Enter it again to confirm';
      return widget.changePin ? 'Set a new 4-digit PIN' : 'Set a 4-digit PIN';
    }
    return 'Enter your PIN';
  }

  Future<void> _onDigit(String d) async {
    if (_busy || _entered.length >= 4) return;
    HapticFeedback.selectionClick();
    setState(() {
      _entered += d;
      _error = null;
    });
    if (_entered.length == 4) await _submit();
  }

  void _onBackspace() {
    if (_busy || _entered.isEmpty) return;
    setState(() => _entered = _entered.substring(0, _entered.length - 1));
  }

  Future<void> _submit() async {
    final store = ref.read(pinStoreProvider);
    setState(() => _busy = true);

    if (_settingUp) {
      if (_firstEntry == null) {
        setState(() {
          _firstEntry = _entered;
          _entered = '';
          _busy = false;
        });
        return;
      }
      if (_firstEntry != _entered) {
        _fail("Those didn't match. Start again.");
        setState(() => _firstEntry = null);
        return;
      }
      await store.setPin(_entered);
      _succeed();
      return;
    }

    final ok = await store.verify(_entered);
    if (ok) {
      _succeed();
    } else {
      _fail('That PIN is not right.');
    }
  }

  void _fail(String message) {
    HapticFeedback.heavyImpact();
    if (!mounted) return;
    setState(() {
      _error = message;
      _entered = '';
      _busy = false;
    });
  }

  void _succeed() {
    if (!mounted) return;
    if (widget.changePin) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PIN updated.')),
      );
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const DadScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Caregiver controls'),
      ),
      body: _pinIsSet == null
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Column(
                children: [
                  const Spacer(),
                  Icon(
                    _settingUp ? Icons.lock_open_rounded : Icons.lock_rounded,
                    size: 40,
                    color: AppColors.inkMuted,
                  ),
                  const SizedBox(height: AppSpace.lg),
                  Text(
                    _prompt,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: AppSpace.lg),
                  _PinDots(filled: _entered.length),
                  const SizedBox(height: AppSpace.md),
                  SizedBox(
                    height: 24,
                    child: _error == null
                        ? null
                        : Text(
                            _error!,
                            style: const TextStyle(
                              color: AppColors.attention,
                              fontSize: 15,
                            ),
                          ),
                  ),
                  const Spacer(),
                  _Keypad(onDigit: _onDigit, onBackspace: _onBackspace),
                  const SizedBox(height: AppSpace.xl),
                ],
              ),
            ),
    );
  }
}

class _PinDots extends StatelessWidget {
  const _PinDots({required this.filled});
  final int filled;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) {
        final on = i < filled;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: on ? AppColors.primary : Colors.transparent,
            border: Border.all(
              color: on ? AppColors.primary : AppColors.inkFaint,
              width: 2,
            ),
          ),
        );
      }),
    );
  }
}

class _Keypad extends StatelessWidget {
  const _Keypad({required this.onDigit, required this.onBackspace});

  final void Function(String) onDigit;
  final VoidCallback onBackspace;

  @override
  Widget build(BuildContext context) {
    Widget key(Widget child, {VoidCallback? onTap}) {
      return SizedBox(
        width: 84,
        height: 84,
        child: Material(
          color: Colors.transparent,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(onTap: onTap, child: Center(child: child)),
        ),
      );
    }

    Widget digit(String d) => key(
          Text(
            d,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w500,
              color: AppColors.ink,
            ),
          ),
          onTap: () => onDigit(d),
        );

    Widget row(List<Widget> children) => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: children,
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        row([digit('1'), digit('2'), digit('3')]),
        row([digit('4'), digit('5'), digit('6')]),
        row([digit('7'), digit('8'), digit('9')]),
        row([
          key(const SizedBox.shrink()),
          digit('0'),
          key(
            const Icon(Icons.backspace_outlined,
                size: 26, color: AppColors.inkSoft),
            onTap: onBackspace,
          ),
        ]),
      ],
    );
  }
}
