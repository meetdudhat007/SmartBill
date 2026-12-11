import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/widgets/status_badge.dart';
import 'package:smartbill_app/features/customers/data/customer_repository.dart';
import 'package:smartbill_app/features/customers/domain/customer.dart';
import 'package:smartbill_app/features/customers/presentation/customer_controller.dart';

class CustomerDetailScreen extends ConsumerStatefulWidget {
  const CustomerDetailScreen({super.key, required this.customerId});

  final String customerId;

  @override
  ConsumerState<CustomerDetailScreen> createState() =>
      _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends ConsumerState<CustomerDetailScreen> {
  Customer? _customer;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final fetched = await ref
          .read(customerRepositoryProvider)
          .getCustomer(widget.customerId);
      if (!mounted) return;
      setState(() {
        _customer = fetched;
        _isLoading = false;
      });
    } on AppException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.message;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Unable to load customer: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleStatus(Customer customer) async {
    final targetActive = !customer.isActive;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(targetActive ? 'Activate Customer' : 'Deactivate Customer'),
        content: Text(
          targetActive
              ? 'Reactivate ${customer.name} so they can be selected for future billing?'
              : 'Deactivate ${customer.name}? Historical records are preserved safely.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(targetActive ? 'Activate' : 'Deactivate'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final updated = await ref
        .read(customerControllerProvider.notifier)
        .toggleCustomerStatus(customer.id, isActive: targetActive);
    if (!mounted) return;

    if (updated != null) {
      setState(() => _customer = updated);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            updated.isActive ? 'Customer activated.' : 'Customer deactivated.',
          ),
        ),
      );
    } else {
      final err = ref.read(customerControllerProvider).errorMessage;
      if (err != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(err)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null || _customer == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _errorMessage ?? 'Customer not found.',
                    style: textTheme.bodyLarge?.copyWith(color: colors.error),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton(
                    onPressed: () => context.go('/customers'),
                    child: const Text('Back to Customers'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final c = _customer!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => context.go('/customers'),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.name, style: textTheme.headlineSmall),
                      if (c.companyName != null)
                        Text(c.companyName!, style: textTheme.bodyMedium),
                    ],
                  ),
                ],
              ),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  StatusBadge(
                    label: c.isActive ? 'Active' : 'Inactive',
                    tone: c.isActive ? StatusTone.success : StatusTone.error,
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _toggleStatus(c),
                    icon: Icon(
                      c.isActive
                          ? Icons.block_outlined
                          : Icons.check_circle_outline,
                      size: 18,
                    ),
                    label: Text(c.isActive ? 'Deactivate' : 'Activate'),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.go('/customers/${c.id}/edit'),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Edit Customer'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Customer Information', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.md),
                  _InfoLine('Customer Type', c.customerType.label),
                  _InfoLine('Customer Name', c.name),
                  _InfoLine('Company / Legal Name', c.companyName),
                  _InfoLine('Phone Number', c.phone),
                  _InfoLine('Alternate Phone', c.alternatePhone),
                  _InfoLine('Email', c.email),
                  _InfoLine('GSTIN', c.gstin),
                  _InfoLine('Billing Address', c.billingAddress),
                  _InfoLine('Shipping Address', c.shippingAddress),
                  _InfoLine('City', c.city),
                  _InfoLine('State', c.state),
                  _InfoLine('PIN Code', c.pinCode),
                  _InfoLine('Country', c.country),
                  _InfoLine('Notes', c.notes),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine(this.label, this.value);

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final display =
        (value == null || value!.trim().isEmpty) ? 'Not provided' : value!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 170,
            child: Text(label, style: textTheme.bodyMedium),
          ),
          Expanded(
            child: Text(
              display,
              style: display == 'Not provided'
                  ? textTheme.bodyMedium
                  : textTheme.bodyLarge?.copyWith(
                      fontWeight: AppTypography.medium,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
