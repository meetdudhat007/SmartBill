import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/utils/form_validators.dart';
import 'package:smartbill_app/core/widgets/responsive_form_row.dart';
import 'package:smartbill_app/core/widgets/status_badge.dart';
import 'package:smartbill_app/features/authentication/presentation/auth_controller.dart';
import 'package:smartbill_app/features/business_profile/domain/business_profile.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';

class BusinessProfileScreen extends ConsumerStatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  ConsumerState<BusinessProfileScreen> createState() =>
      _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends ConsumerState<BusinessProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  // Basic Information
  final _businessNameCtrl = TextEditingController();
  final _legalNameCtrl = TextEditingController();
  final _ownerNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _altPhoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _businessTypeCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  final _logoPathCtrl = TextEditingController();

  // Address Information
  final _addressLine1Ctrl = TextEditingController();
  final _addressLine2Ctrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _stateCtrl = TextEditingController();
  final _pinCodeCtrl = TextEditingController();
  final _countryCtrl = TextEditingController(text: 'India');

  // GST Information
  bool _isGstRegistered = false;
  final _gstinCtrl = TextEditingController();
  final _gstRegTypeCtrl = TextEditingController();

  // Bank Details
  final _bankNameCtrl = TextEditingController();
  final _bankHolderCtrl = TextEditingController();
  final _bankAccountCtrl = TextEditingController();
  final _bankIfscCtrl = TextEditingController();
  final _bankBranchCtrl = TextEditingController();

  // UPI Details
  final _upiIdCtrl = TextEditingController();
  final _upiNameCtrl = TextEditingController();

  // Invoice Information
  final _invoiceFooterCtrl = TextEditingController();
  final _signaturePathCtrl = TextEditingController();
  final _additionalNotesCtrl = TextEditingController();

  bool _isEditing = false;

  static const List<String> _gstRegTypes = [
    'Regular',
    'Composition',
    'SEZ',
    'Unregistered',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final current = ref.read(businessControllerProvider).profile;
      if (current == null) {
        await ref
            .read(businessControllerProvider.notifier)
            .loadBusinessProfile();
      }
      if (!mounted) return;
      final loaded = ref.read(businessControllerProvider).profile;
      if (loaded != null) {
        _populateFromProfile(loaded);
      } else {
        setState(() => _isEditing = true);
        final user = ref.read(authControllerProvider).user;
        if (user != null) {
          _ownerNameCtrl.text = user.fullName;
          _emailCtrl.text = user.email;
          _phoneCtrl.text = user.phone ?? '';
        }
      }
    });
  }

  void _populateFromProfile(BusinessProfile p) {
    _businessNameCtrl.text = p.businessName;
    _legalNameCtrl.text = p.legalName ?? '';
    _ownerNameCtrl.text = p.ownerName;
    _phoneCtrl.text = p.phone;
    _altPhoneCtrl.text = p.alternatePhone ?? '';
    _emailCtrl.text = p.email;
    _businessTypeCtrl.text = p.businessType ?? '';
    _descriptionCtrl.text = p.description ?? '';
    _logoPathCtrl.text = p.logoPath ?? '';

    _addressLine1Ctrl.text = p.addressLine1 ?? p.address;
    _addressLine2Ctrl.text = p.addressLine2 ?? '';
    _cityCtrl.text = p.city ?? '';
    _stateCtrl.text = p.state ?? '';
    _pinCodeCtrl.text = p.pinCode ?? '';
    _countryCtrl.text = p.country;

    _isGstRegistered = p.isGstRegistered;
    _gstinCtrl.text = p.gstin ?? '';
    _gstRegTypeCtrl.text = p.gstRegistrationType ?? '';

    _bankNameCtrl.text = p.bankName ?? '';
    _bankHolderCtrl.text = p.bankAccountHolder ?? '';
    _bankAccountCtrl.text = p.bankAccountNumber ?? '';
    _bankIfscCtrl.text = p.bankIfscCode ?? '';
    _bankBranchCtrl.text = p.bankBranchName ?? '';

    _upiIdCtrl.text = p.upiId ?? '';
    _upiNameCtrl.text = p.upiDisplayName ?? '';

    _invoiceFooterCtrl.text = p.invoiceFooterText ?? '';
    _signaturePathCtrl.text = p.signaturePath ?? '';
    _additionalNotesCtrl.text = p.additionalNotes ?? '';
  }

  @override
  void dispose() {
    _businessNameCtrl.dispose();
    _legalNameCtrl.dispose();
    _ownerNameCtrl.dispose();
    _phoneCtrl.dispose();
    _altPhoneCtrl.dispose();
    _emailCtrl.dispose();
    _businessTypeCtrl.dispose();
    _descriptionCtrl.dispose();
    _logoPathCtrl.dispose();
    _addressLine1Ctrl.dispose();
    _addressLine2Ctrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _pinCodeCtrl.dispose();
    _countryCtrl.dispose();
    _gstinCtrl.dispose();
    _gstRegTypeCtrl.dispose();
    _bankNameCtrl.dispose();
    _bankHolderCtrl.dispose();
    _bankAccountCtrl.dispose();
    _bankIfscCtrl.dispose();
    _bankBranchCtrl.dispose();
    _upiIdCtrl.dispose();
    _upiNameCtrl.dispose();
    _invoiceFooterCtrl.dispose();
    _signaturePathCtrl.dispose();
    _additionalNotesCtrl.dispose();
    super.dispose();
  }

  String _composeAddress() {
    final parts = [
      _addressLine1Ctrl.text.trim(),
      _addressLine2Ctrl.text.trim(),
      _cityCtrl.text.trim(),
      _stateCtrl.text.trim(),
      _pinCodeCtrl.text.trim(),
      _countryCtrl.text.trim(),
    ].where((s) => s.isNotEmpty).toList();
    return parts.join(', ');
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final ownerId = ref.read(authControllerProvider).user?.id;
    if (ownerId == null) return;

    final ok =
        await ref.read(businessControllerProvider.notifier).saveBusinessProfile(
              ownerId: ownerId,
              businessName: _businessNameCtrl.text,
              legalName: _legalNameCtrl.text,
              ownerName: _ownerNameCtrl.text,
              phone: _phoneCtrl.text,
              alternatePhone: _altPhoneCtrl.text,
              email: _emailCtrl.text,
              businessType: _businessTypeCtrl.text,
              description: _descriptionCtrl.text,
              logoPath: _logoPathCtrl.text,
              address: _composeAddress(),
              addressLine1: _addressLine1Ctrl.text,
              addressLine2: _addressLine2Ctrl.text,
              city: _cityCtrl.text,
              stateName: _stateCtrl.text,
              pinCode: _pinCodeCtrl.text,
              country: _countryCtrl.text,
              isGstRegistered: _isGstRegistered,
              gstin: _isGstRegistered ? _gstinCtrl.text : null,
              gstRegistrationType:
                  _isGstRegistered ? _gstRegTypeCtrl.text : null,
              bankName: _bankNameCtrl.text,
              bankAccountHolder: _bankHolderCtrl.text,
              bankAccountNumber: _bankAccountCtrl.text,
              bankIfscCode: _bankIfscCtrl.text,
              bankBranchName: _bankBranchCtrl.text,
              upiId: _upiIdCtrl.text,
              upiDisplayName: _upiNameCtrl.text,
              invoiceFooterText: _invoiceFooterCtrl.text,
              signaturePath: _signaturePathCtrl.text,
              additionalNotes: _additionalNotesCtrl.text,
            );

    if (!mounted) return;
    if (ok) {
      ref.read(authControllerProvider.notifier).markBusinessConfigured();
      final saved = ref.read(businessControllerProvider).profile;
      if (saved != null) _populateFromProfile(saved);
      setState(() => _isEditing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            (saved?.isPendingSync ?? false)
                ? 'Saved locally (offline mode). Sync when server is reachable.'
                : 'Business profile saved.',
          ),
        ),
      );
    }
  }

  void _cancelEditing() {
    final profile = ref.read(businessControllerProvider).profile;
    if (profile != null) {
      _populateFromProfile(profile);
      setState(() => _isEditing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final businessState = ref.watch(businessControllerProvider);
    final profile = businessState.profile;
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

    if (businessState.isLoading && profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Business Profile', style: textTheme.headlineSmall),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'Manage identity, GST registration, bank/UPI details, and invoice defaults.',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
              if (!_isEditing && profile != null)
                Wrap(
                  spacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (profile.isPendingSync)
                      const StatusBadge(
                        label: 'Saved Locally',
                        tone: StatusTone.warning,
                      ),
                    FilledButton.icon(
                      onPressed: () {
                        _populateFromProfile(profile);
                        setState(() => _isEditing = true);
                      },
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      label: const Text('Edit Profile'),
                    ),
                  ],
                )
              else if (_isEditing && profile != null)
                Wrap(
                  spacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    OutlinedButton(
                      onPressed: businessState.isSaving ? null : _cancelEditing,
                      child: const Text('Cancel'),
                    ),
                    FilledButton.icon(
                      onPressed: businessState.isSaving ? null : _save,
                      icon: const Icon(Icons.save_outlined, size: 18),
                      label: const Text('Save'),
                    ),
                  ],
                ),
            ],
          ),
          if (businessState.errorMessage != null) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: colors.errorContainer,
                borderRadius: BorderRadius.circular(AppRadii.sm),
              ),
              child: Text(
                businessState.errorMessage!,
                style: textTheme.bodySmall?.copyWith(color: colors.error),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          if (_isEditing || profile == null)
            _buildEditForm(businessState)
          else
            _buildReadOnlyView(profile),
        ],
      ),
    );
  }

  Widget _buildReadOnlyView(BusinessProfile profile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionCard(
          title: '1. Basic Information',
          icon: Icons.storefront_outlined,
          children: [
            if (profile.logoPath != null) ...[
              _LocalImagePreview(
                path: profile.logoPath!,
                label: 'Business Logo',
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            _DetailRow('Business Name', profile.businessName),
            _DetailRow('Legal Name', profile.legalName),
            _DetailRow('Owner Name', profile.ownerName),
            _DetailRow('Business Type', profile.businessType),
            _DetailRow('Primary Phone', profile.phone),
            _DetailRow('Alternate Phone', profile.alternatePhone),
            _DetailRow('Business Email', profile.email),
            _DetailRow('Description', profile.description),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _SectionCard(
          title: '2. Business Address',
          icon: Icons.location_on_outlined,
          children: [
            _DetailRow('Address Line 1', profile.addressLine1 ?? profile.address),
            _DetailRow('Address Line 2', profile.addressLine2),
            _DetailRow('City', profile.city),
            _DetailRow('State', profile.state),
            _DetailRow('PIN Code', profile.pinCode),
            _DetailRow('Country', profile.country),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _SectionCard(
          title: '3. GST Information',
          icon: Icons.account_balance_wallet_outlined,
          trailing: StatusBadge(
            label: profile.isGstRegistered ? 'GST Registered' : 'Non-GST',
            tone: profile.isGstRegistered ? StatusTone.success : StatusTone.info,
          ),
          children: [
            _DetailRow(
              'Registration Status',
              profile.isGstRegistered ? 'Registered' : 'Not Registered',
            ),
            _DetailRow('GSTIN', profile.gstin),
            _DetailRow('Registration Type', profile.gstRegistrationType),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _SectionCard(
          title: '4. Bank Details',
          icon: Icons.account_balance_outlined,
          children: [
            _DetailRow('Bank Name', profile.bankName),
            _DetailRow('Account Holder', profile.bankAccountHolder),
            _DetailRow('Account Number', profile.maskedBankAccountNumber),
            _DetailRow('IFSC Code', profile.bankIfscCode),
            _DetailRow('Branch Name', profile.bankBranchName),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _SectionCard(
          title: '5. UPI Details',
          icon: Icons.qr_code_2_rounded,
          children: [
            _DetailRow('UPI ID', profile.upiId),
            _DetailRow('UPI Display Name', profile.upiDisplayName),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _SectionCard(
          title: '6. Invoice Information',
          icon: Icons.receipt_long_outlined,
          children: [
            _DetailRow('Default Footer Text', profile.invoiceFooterText),
            _DetailRow('Signature File', profile.signaturePath),
            if (profile.signaturePath != null) ...[
              const SizedBox(height: AppSpacing.xs),
              _LocalImagePreview(
                path: profile.signaturePath!,
                label: 'Signature Preview',
              ),
            ],
            _DetailRow('Additional Notes', profile.additionalNotes),
          ],
        ),
      ],
    );
  }

  Widget _buildEditForm(BusinessState businessState) {
    final hasExisting = businessState.profile != null;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionCard(
            title: '1. Basic Information',
            icon: Icons.storefront_outlined,
            children: [
              ResponsiveFormRow(
                first: TextFormField(
                  controller: _businessNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Business Name *',
                  ),
                  validator: (v) => SmartBillValidators.validateRequiredText(
                    v,
                    label: 'Business name',
                    minLength: 2,
                    maxLength: 200,
                  ),
                ),
                second: TextFormField(
                  controller: _legalNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Business Legal Name',
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ResponsiveFormRow(
                first: TextFormField(
                  controller: _ownerNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Owner Name *',
                  ),
                  validator: (v) => SmartBillValidators.validateRequiredText(
                    v,
                    label: 'Owner name',
                    minLength: 2,
                    maxLength: 150,
                  ),
                ),
                second: TextFormField(
                  controller: _businessTypeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Business Type',
                    hintText: 'e.g. Retail, Wholesale, Services',
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ResponsiveFormRow(
                first: TextFormField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Primary Phone *',
                  ),
                  validator: (v) => SmartBillValidators.validateOptionalPhone(
                    v,
                    required: true,
                  ),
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
                    labelText: 'Business Email *',
                  ),
                  validator: (v) => SmartBillValidators.validateOptionalEmail(
                    v,
                    required: true,
                  ),
                ),
                second: TextFormField(
                  controller: _logoPathCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Business Logo File Path (PNG/JPG/WEBP)',
                    hintText: 'Optional local image path',
                  ),
                  validator: SmartBillValidators.validateOptionalImagePath,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _descriptionCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Business Description',
                  alignLabelWithHint: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _SectionCard(
            title: '2. Business Address',
            icon: Icons.location_on_outlined,
            children: [
              ResponsiveFormRow(
                first: TextFormField(
                  controller: _addressLine1Ctrl,
                  decoration: const InputDecoration(
                    labelText: 'Address Line 1 *',
                  ),
                  validator: (v) => SmartBillValidators.validateRequiredText(
                    v,
                    label: 'Address line 1',
                    minLength: 4,
                    maxLength: 255,
                  ),
                ),
                second: TextFormField(
                  controller: _addressLine2Ctrl,
                  decoration: const InputDecoration(
                    labelText: 'Address Line 2',
                  ),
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
                  controller: _pinCodeCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'PIN Code'),
                  validator: (v) => SmartBillValidators.validateOptionalPinCode(
                    v,
                    country: _countryCtrl.text,
                  ),
                ),
                second: TextFormField(
                  controller: _countryCtrl,
                  decoration: const InputDecoration(labelText: 'Country *'),
                  validator: (v) => SmartBillValidators.validateRequiredText(
                    v,
                    label: 'Country',
                    minLength: 2,
                    maxLength: 100,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _SectionCard(
            title: '3. GST Information',
            icon: Icons.account_balance_wallet_outlined,
            children: [
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('GST Registered Business'),
                subtitle: const Text(
                  'Leave off if your business is unregistered under GST.',
                ),
                value: _isGstRegistered,
                onChanged: (value) {
                  setState(() => _isGstRegistered = value);
                },
              ),
              if (_isGstRegistered) ...[
                const SizedBox(height: AppSpacing.sm),
                ResponsiveFormRow(
                  first: TextFormField(
                    controller: _gstinCtrl,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      labelText: 'GSTIN *',
                      hintText: '15-character GSTIN',
                    ),
                    validator: (v) => SmartBillValidators.validateOptionalGstin(
                      v,
                      required: _isGstRegistered,
                    ),
                  ),
                  second: DropdownButtonFormField<String>(
                    initialValue: _gstRegTypes.contains(_gstRegTypeCtrl.text)
                        ? _gstRegTypeCtrl.text
                        : null,
                    decoration: const InputDecoration(
                      labelText: 'Registration Type',
                    ),
                    items: _gstRegTypes
                        .map(
                          (type) => DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      _gstRegTypeCtrl.text = value ?? '';
                    },
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _SectionCard(
            title: '4. Bank Details',
            icon: Icons.account_balance_outlined,
            children: [
              ResponsiveFormRow(
                first: TextFormField(
                  controller: _bankNameCtrl,
                  decoration: const InputDecoration(labelText: 'Bank Name'),
                ),
                second: TextFormField(
                  controller: _bankHolderCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Account Holder Name',
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ResponsiveFormRow(
                first: TextFormField(
                  controller: _bankAccountCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Account Number',
                  ),
                  validator: SmartBillValidators.validateOptionalBankAccount,
                ),
                second: TextFormField(
                  controller: _bankIfscCtrl,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'IFSC Code',
                    hintText: 'e.g. SBIN0001234',
                  ),
                  validator: SmartBillValidators.validateOptionalIfsc,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _bankBranchCtrl,
                decoration: const InputDecoration(labelText: 'Branch Name'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _SectionCard(
            title: '5. UPI Details',
            icon: Icons.qr_code_2_rounded,
            children: [
              ResponsiveFormRow(
                first: TextFormField(
                  controller: _upiIdCtrl,
                  decoration: const InputDecoration(
                    labelText: 'UPI ID',
                    hintText: 'e.g. business@upi',
                  ),
                  validator: SmartBillValidators.validateOptionalUpiId,
                ),
                second: TextFormField(
                  controller: _upiNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'UPI Display Name',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _SectionCard(
            title: '6. Invoice Information',
            icon: Icons.receipt_long_outlined,
            children: [
              TextFormField(
                controller: _invoiceFooterCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Default Invoice Footer Text',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _signaturePathCtrl,
                decoration: const InputDecoration(
                  labelText: 'Business Signature Image Path (Optional)',
                ),
                validator: SmartBillValidators.validateOptionalImagePath,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _additionalNotesCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Additional Business Notes',
                  alignLabelWithHint: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              if (hasExisting)
                OutlinedButton(
                  onPressed: businessState.isSaving ? null : _cancelEditing,
                  child: const Text('Cancel'),
                ),
              FilledButton.icon(
                onPressed: businessState.isSaving ? null : _save,
                icon: businessState.isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_outlined),
                label: Text(
                  businessState.isSaving ? 'Saving...' : 'Save Business Profile',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
    this.trailing,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      size: 20,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(title, style: textTheme.titleLarge),
                  ],
                ),
                if (trailing != null) trailing!,
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow(this.label, this.value);

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final display =
        (value == null || value!.trim().isEmpty) ? 'Not provided' : value!;
    final isMuted = display == 'Not provided';
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(label, style: textTheme.bodyMedium),
          ),
          Expanded(
            child: Text(
              display,
              style: isMuted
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

class _LocalImagePreview extends StatelessWidget {
  const _LocalImagePreview({
    required this.path,
    required this.label,
  });

  final String path;
  final String label;

  @override
  Widget build(BuildContext context) {
    final file = File(path);
    final exists = file.existsSync();
    final sizeOk = exists && file.lengthSync() <= 2 * 1024 * 1024;
    final colors = context.sbColors;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: colors.elevatedSurface,
        borderRadius: BorderRadius.circular(AppRadii.sm),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        children: [
          if (sizeOk)
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadii.sm),
              child: Image.file(
                file,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
              ),
            )
          else
            const Icon(Icons.image_outlined, size: 40),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.titleMedium),
                Text(
                  exists
                      ? (sizeOk ? path : 'File exceeds 2 MB preview limit')
                      : 'Local file not found on this device ($path)',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
