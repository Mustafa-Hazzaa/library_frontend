import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/widgets/l10n.dart';
import '../../data/admin_wallet_providers.dart';

class WalletTopUpScreen extends ConsumerStatefulWidget {
  const WalletTopUpScreen({super.key});

  @override
  ConsumerState<WalletTopUpScreen> createState() => _WalletTopUpScreenState();
}

class _WalletTopUpScreenState extends ConsumerState<WalletTopUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _phoneConfirm = TextEditingController();
  final _amount = TextEditingController();

  bool _loading = false;


  String? _idempotencyKey;

  @override
  void dispose() {
    _phone.dispose();
    _phoneConfirm.dispose();
    _amount.dispose();
    super.dispose();
  }

  String _digits(String value) => value.replaceAll(RegExp(r'[^0-9]'), '');

  double? _parseAmount(String text) {
    final normalized = text.trim().replaceAll(',', '.');
    if (!RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(normalized)) return null;

    final value = double.tryParse(normalized);
    if (value == null || value <= 0) return null;
    return value;
  }

  String _uuidV4() {
    final random = Random.secure();
    final b = List<int>.generate(16, (_) => random.nextInt(256));
    b[6] = (b[6] & 0x0f) | 0x40;
    b[8] = (b[8] & 0x3f) | 0x80;

    String h(int i) => b[i].toRadixString(16).padLeft(2, '0');

    return '${h(0)}${h(1)}${h(2)}${h(3)}-${h(4)}${h(5)}-${h(6)}${h(7)}-'
        '${h(8)}${h(9)}-${h(10)}${h(11)}${h(12)}${h(13)}${h(14)}${h(15)}';
  }

  String _errorMessage(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map) {
        final errors = data['errors'];
        if (errors is Map && errors.isNotEmpty) {
          final first = errors.values.first;
          if (first is List && first.isNotEmpty) return '${first.first}';
        }
        final message = data['message'];
        if (message is String && message.isNotEmpty) return message;
      }
    }
    return context.l10n.adminOrderFailed;
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _submit() async {
    if (_loading) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final l10n = context.l10n;
    final amount = _parseAmount(_amount.text)!;
    final repository = ref.read(adminWalletRepositoryProvider);

    setState(() => _loading = true);

    final user;
    try {
      user = await repository.findUserByPhone(_phone.text.trim());
    } catch (error) {
      if (!mounted) return;
      setState(() => _loading = false);
      _snack(_errorMessage(error));
      return;
    }

    if (!mounted) return;
    setState(() => _loading = false);

    if (user == null) {
      _snack(l10n.walletUserNotFound);
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.walletTopUpTitle),
        content: Text(
          dialogContext.l10n.walletConfirmMessage(
            user.name,
            user.phone,
            '\$${amount.toStringAsFixed(2)}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(dialogContext.l10n.bookFormCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(dialogContext.l10n.walletConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    _idempotencyKey ??= _uuidV4();
    setState(() => _loading = true);

    try {
      await repository.topUp(
        userId: user.id,
        amount: amount,
        idempotencyKey: _idempotencyKey!,
      );

      if (!mounted) return;
      _idempotencyKey = null;
      _phone.clear();
      _phoneConfirm.clear();
      _amount.clear();
      _formKey.currentState?.reset();
      _snack(l10n.walletTopUpDone);
    } catch (error) {
      if (!mounted) return;
      _snack(_errorMessage(error));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    InputDecoration decoration(String label) => InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );

    final phoneFormatters = [FilteringTextInputFormatter.allow(RegExp(r'[0-9+]'))];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.walletTopUpTitle)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              inputFormatters: phoneFormatters,
              decoration: decoration(l10n.walletPhone),
              onChanged: (_) => _idempotencyKey = null,
              validator: (v) =>
                  _digits(v ?? '').length < 8 ? l10n.walletInvalidPhone : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneConfirm,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              inputFormatters: phoneFormatters,
              decoration: decoration(l10n.walletPhoneConfirm),
              onChanged: (_) => _idempotencyKey = null,
              validator: (v) {
                if (_digits(v ?? '').length < 8) return l10n.walletInvalidPhone;
                if (_digits(v!) != _digits(_phone.text)) {
                  return l10n.walletPhonesMismatch;
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textDirection: TextDirection.ltr,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: decoration(l10n.walletAmount),
              onChanged: (_) => _idempotencyKey = null,
              validator: (v) =>
                  _parseAmount(v ?? '') == null ? l10n.walletInvalidAmount : null,
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: _loading ? null : _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: scheme.tertiary,
                  foregroundColor: scheme.onTertiary,
                  shape: const StadiumBorder(),
                ),
                child: _loading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: Colors.white,
                        ),
                      )
                    : Text(l10n.walletContinue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}