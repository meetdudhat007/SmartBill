import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/utils/form_validators.dart';
import 'package:smartbill_app/core/widgets/responsive_form_row.dart';
import 'package:smartbill_app/features/customers/data/customer_repository.dart';
import 'package:smartbill_app/features/customers/domain/customer.dart';
import 'package:smartbill_app/features/customers/presentation/customer_controller.dart';

class CustomerFormScreen extends ConsumerStatefulWidget {
  const CustomerFormScreen({super.key, this.customerId});

  final String? customerId;

  bool get isEditing => customerId != null;

  @override
  ConsumerState<CustomerFormScreen> createState() => _CustomerFormScreenState();
}

class _CustomerFormScreenState extends ConsumerState<CustomerFormScreen> {
  final _formKey = GlobalKey<FormState>();

  CustomerType _customerType = CustomerType.individual;
  final _nameCtrl = TextEditingController();
  final _companyCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _altPhoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _gstinCtrl = TextEditingController();
  final _billingCtrl = TextEditingController();
  final _shippingCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _stateCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();
  final _countryCtrl = TextEditingController(text: 'India');
  final _notesCtrl = TextEditingController();

  bool _loadingExisting = false;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      _loadCustomer();
    }
  }

  Future<void> _loadCustomer() async {
    setState(() => _loadingExisting = true);
    try {
      final customer = await ref
          .read(customerRepositoryProvider)
          .getCustomer(widget.customerId!);
      if (!mounted) return;
      _customerType = customer.customerType;
      _nameCtrl.text = customer.name;
      _companyCtrl.text = customer.companyName ?? '';
      _phoneCtrl.text = customer.phone ?? '';
      _altPhoneCtrl.text = customer.alternatePhone ?? '';
      _emailCtrl.text = customer.email ?? '';
      _gstinCtrl.text = customer.gstin ?? '';
      _billingCtrl.text = customer.billingAddress ?? '';
      _shippingCtrl.text = customer.shippingAddress ?? '';
      _cityCtrl.text = customer.city ?? '';
      _stateCtrl.text = customer.state ?? '';
      _pinCtrl.text = customer.pinCode ?? '';
      _countryCtrl.text = customer.country;
      _notesCtrl.text = customer.notes ?? '';
    } finally {
      if (mounted) {
        setState(() => _loadingExisting = false);
      }
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _companyCtrl.dispose();
    _phoneCtrl.dispose();
    _altPhoneCtrl.dispose();
    _emailCtrl.dispose();
    _gstinCtrl.dispose();
    _billingCtrl.dispose();
    _shippingCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _pinCtrl.dispose();
    _countryCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final input = CustomerInput(
      customerType: _customerType,
      name: _nameCtrl.text,
      companyName: _companyCtrl.text,
      phone: _phoneCtrl.text,
      alternatePhone: _altPhoneCtrl.text,
      email: _emailCtrl.text,
      gstin: _gstinCtrl.text,
      billingAddress: _billingCtrl.text,
      shippingAddress: _shippingCtrl.text,
      city: _cityCtrl.text,
      state: _stateCtrl.text,
      pinCode: _pinCtrl.text,
      country: _countryCtrl.text,
      notes: _notesCtrl.text,
    );

    final notifier = ref.read(customerControllerProvider.notifier);
    final saved = widget.isEditing
        ? await notifier.updateCustomer(widget.customerId!, input)
        : await notifier.createCustomer(input);

    if (!mounted) return;
    if (saved != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.isEditing ? 'Customer updated.' : 'Customer added.',
          ),
        ),
      );
      context.go('/customers/${saved.id}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(customerControllerProvider);
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

    if (_loadingExisting) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppDimensions.formCardMaxWidth,
          ),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => context.go(
                            widget.isEditing
                                ? '/customers/${widget.customerId}'
                                : '/customers',
                          ),
                          icon: const Icon(Icons.arrow_back),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          widget.isEditing ? 'Edit Customer' : 'Add Customer',
                          style: textTheme.headlineSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    if (state.errorMessage != null) ...[
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: colors.errorContainer,
                          borderRadius: BorderRadius.circular(AppRadii.sm),
                        ),
                        child: Text(
                          state.errorMessage!,
                          style:
                              textTheme.bodySmall?.copyWith(color: colors.error),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    SegmentedButton<CustomerType>(
                      segments: const [
                        ButtonSegment(
                          value: CustomerType.individual,
                          label: Text('Individual'),
                          icon: Icon(Icons.person_outline),
                        ),
                        ButtonSegment(
                          value: CustomerType.business,
                          label: Text('Business'),
                          icon: Icon(Icons.business_outlined),
                        ),
                      ],
                      selected: {_customerType},
                      onSelectionChanged: (selected) {
                        setState(() => _customerType = selected.first);
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveFormRow(
                      first: TextFormField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Customer Name *',
                        ),
                        validator: (v) =>
                            SmartBillValidators.validateRequiredText(
                          v,
                          label: 'Customer name',
                          minLength: 2,
                          maxLength: 200,
                        ),
                      ),
                      second: TextFormField(
                        controller: _companyCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Company / Legal Name',
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveFormRow(
                      first: TextFormField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Phone Number',
                        ),
                        validator: SmartBillValidators.validateOptionalPhone,
                      ),
                      second: TextFormField(
                        controller: _altPhoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Alternate Phone',
                        ),
                        validator: SmartBillValidators.validateOptionalPhone,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveFormRow(
                      first: TextFormField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                        ),
                        validator: SmartBillValidators.validateOptionalEmail,
                      ),
                      second: TextFormField(
                        controller: _gstinCtrl,
                        textCapitalization: TextCapitalization.characters,
                        decoration: const InputDecoration(
                          labelText: 'GSTIN (Optional)',
                        ),
                        validator: SmartBillValidators.validateOptionalGstin,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      controller: _billingCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Billing Address',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      controller: _shippingCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Shipping Address',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveFormRow(
                      first: TextFormField(
                        controller: _cityCtrl,
                        decoration: const InputDecoration(labelText: 'City'),
                      ),
                      second: TextFormField(
                        controller: _stateCtrl,
                        decoration: const InputDecoration(labelText: 'State'),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveFormRow(
                      first: TextFormField(
                        controller: _pinCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'PIN Code'),
                        validator: (v) =>
                            SmartBillValidators.validateOptionalPinCode(
                          v,
                          country: _countryCtrl.text,
                        ),
                      ),
                      second: TextFormField(
                        controller: _countryCtrl,
                        decoration: const InputDecoration(labelText: 'Country'),
                        validator: (v) =>
                            SmartBillValidators.validateRequiredText(
                          v,
                          label: 'Country',
                          minLength: 2,
                          maxLength: 100,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      controller: _notesCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Customer Notes',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Wrap(
                      alignment: WrapAlignment.end,
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        OutlinedButton(
                          onPressed: state.isSubmitting
                              ? null
                              : () => context.go(
                                    widget.isEditing
                                        ? '/customers/${widget.customerId}'
                                        : '/customers',
                                  ),
                          child: const Text('Cancel'),
                        ),
                        FilledButton(
                          onPressed: state.isSubmitting ? null : _save,
                          child: state.isSubmitting
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  widget.isEditing
                                      ? 'Update Customer'
                                      : 'Save Customer',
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
      ),
    );
  }
}
