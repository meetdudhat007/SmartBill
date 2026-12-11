import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/features/authentication/presentation/auth_controller.dart';
import 'package:smartbill_app/features/business_profile/domain/business_profile.dart';
import 'package:smartbill_app/features/business_profile/presentation/business_controller.dart';

class BusinessSetupScreen extends ConsumerStatefulWidget {
  const BusinessSetupScreen({super.key, this.isEditing = false});

  final bool isEditing;

  @override
  ConsumerState<BusinessSetupScreen> createState() =>
      _BusinessSetupScreenState();
}

class _BusinessSetupScreenState extends ConsumerState<BusinessSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _gstinController = TextEditingController();
  final _businessTypeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final existing = ref.read(businessControllerProvider).profile;
    final authUser = ref.read(authControllerProvider).user;

    if (existing != null) {
      _businessNameController.text = existing.businessName;
      _ownerNameController.text = existing.ownerName;
      _phoneController.text = existing.phone;
      _emailController.text = existing.email;
      _addressController.text = existing.address;
      _gstinController.text = existing.gstin ?? '';
      _businessTypeController.text = existing.businessType ?? '';
    } else if (authUser != null) {
      _ownerNameController.text = authUser.fullName;
      _emailController.text = authUser.email;
      _phoneController.text = authUser.phone ?? '';
    }
  }

  @override
  void dispose() {
    _businessNameController.dispose();
    _ownerNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _gstinController.dispose();
    _businessTypeController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final ownerId = ref.read(authControllerProvider).user?.id;
    if (ownerId == null) return;

    final ok =
        await ref.read(businessControllerProvider.notifier).saveBusinessProfile(
              ownerId: ownerId,
              businessName: _businessNameController.text,
              ownerName: _ownerNameController.text,
              phone: _phoneController.text,
              email: _emailController.text,
              address: _addressController.text,
              gstin: _gstinController.text,
              businessType: _businessTypeController.text,
            );
    if (!ok || !mounted) return;

    ref.read(authControllerProvider.notifier).markBusinessConfigured();
    if (widget.isEditing) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Business profile saved.')),
      );
      context.go('/settings');
    } else {
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final businessState = ref.watch(businessControllerProvider);
    final colors = context.sbColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEditing ? 'Business Profile' : 'Initial Business Setup',
        ),
        leading: widget.isEditing
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => context.go('/settings'),
              )
            : null,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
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
                        Text(
                          'Configure Your Business Identity',
                          style: textTheme.headlineSmall,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'This details your business across local storage and cloud sync. GSTIN and business type are optional in Phase 1.',
                          style: textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        if (businessState.errorMessage != null) ...[
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            decoration: BoxDecoration(
                              color: colors.errorContainer,
                              borderRadius: BorderRadius.circular(AppRadii.sm),
                            ),
                            child: Text(
                              businessState.errorMessage!,
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.error,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                        ],
                        TextFormField(
                          controller: _businessNameController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Business Name *',
                            hintText: 'e.g. Patel Electronics',
                          ),
                          validator: (value) {
                            if ((value?.trim().length ?? 0) < 2) {
                              return 'Business name is required (min 2 characters)';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          controller: _ownerNameController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Owner Name *',
                          ),
                          validator: (value) {
                            if ((value?.trim().length ?? 0) < 2) {
                              return 'Owner name is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final phoneField = TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Phone Number *',
                              ),
                              validator: (value) {
                                if ((value?.trim().length ?? 0) < 7) {
                                  return 'Enter a valid phone number';
                                }
                                return null;
                              },
                            );
                            final emailField = TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Business Email *',
                              ),
                              validator: (value) {
                                final text = value?.trim() ?? '';
                                if (text.isEmpty || !text.contains('@')) {
                                  return 'Enter a valid email address';
                                }
                                return null;
                              },
                            );

                            if (constraints.maxWidth >= 520) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: phoneField),
                                  const SizedBox(width: AppSpacing.md),
                                  Expanded(child: emailField),
                                ],
                              );
                            }
                            return Column(
                              children: [
                                phoneField,
                                const SizedBox(height: AppSpacing.md),
                                emailField,
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          controller: _addressController,
                          maxLines: 3,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Business Address *',
                            alignLabelWithHint: true,
                          ),
                          validator: (value) {
                            if ((value?.trim().length ?? 0) < 4) {
                              return 'Business address is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final gstinField = TextFormField(
                              controller: _gstinController,
                              textCapitalization: TextCapitalization.characters,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'GSTIN (Optional)',
                                hintText: '15-character GSTIN',
                              ),
                              validator: BusinessProfile.validateGstin,
                            );
                            final typeField = TextFormField(
                              controller: _businessTypeController,
                              textInputAction: TextInputAction.done,
                              decoration: const InputDecoration(
                                labelText: 'Business Type (Optional)',
                                hintText: 'e.g. Retail, Wholesale, Services',
                              ),
                            );

                            if (constraints.maxWidth >= 520) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: gstinField),
                                  const SizedBox(width: AppSpacing.md),
                                  Expanded(child: typeField),
                                ],
                              );
                            }
                            return Column(
                              children: [
                                gstinField,
                                const SizedBox(height: AppSpacing.md),
                                typeField,
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        FilledButton(
                          onPressed: businessState.isSaving ? null : _save,
                          child: businessState.isSaving
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  widget.isEditing
                                      ? 'Save Changes'
                                      : 'Save & Continue to Dashboard',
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
