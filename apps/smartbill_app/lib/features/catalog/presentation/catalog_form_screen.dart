import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smartbill_app/core/theme/app_theme.dart';
import 'package:smartbill_app/core/theme/app_tokens.dart';
import 'package:smartbill_app/core/utils/form_validators.dart';
import 'package:smartbill_app/core/utils/money_amount.dart';
import 'package:smartbill_app/core/widgets/responsive_form_row.dart';
import 'package:smartbill_app/features/catalog/data/catalog_repository.dart';
import 'package:smartbill_app/features/catalog/domain/catalog_item.dart';
import 'package:smartbill_app/features/catalog/presentation/catalog_controller.dart';

class CatalogFormScreen extends ConsumerStatefulWidget {
  const CatalogFormScreen({super.key, this.itemId});

  final String? itemId;

  bool get isEditing => itemId != null;

  @override
  ConsumerState<CatalogFormScreen> createState() => _CatalogFormScreenState();
}

class _CatalogFormScreenState extends ConsumerState<CatalogFormScreen> {
  final _formKey = GlobalKey<FormState>();

  CatalogItemType _itemType = CatalogItemType.product;
  final _nameCtrl = TextEditingController();
  final _skuCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  String _selectedUnit = 'piece';
  final _customUnitCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _hsnCtrl = TextEditingController();
  final _sacCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();

  bool _loadingExisting = false;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      _loadItem();
    }
  }

  Future<void> _loadItem() async {
    setState(() => _loadingExisting = true);
    try {
      final item =
          await ref.read(catalogRepositoryProvider).getItem(widget.itemId!);
      if (!mounted) return;
      _itemType = item.itemType;
      _nameCtrl.text = item.name;
      _skuCtrl.text = item.sku ?? '';
      _categoryCtrl.text = item.category ?? '';
      _priceCtrl.text = item.sellingPrice.toDecimalString();
      _hsnCtrl.text = item.hsnCode ?? '';
      _sacCtrl.text = item.sacCode ?? '';
      _descriptionCtrl.text = item.description ?? '';

      final knownCodes = CatalogUnits.standard.map((e) => e.code).toSet();
      if (knownCodes.contains(item.unit.toLowerCase())) {
        _selectedUnit = item.unit.toLowerCase();
      } else {
        _selectedUnit = 'other';
        _customUnitCtrl.text = item.unit;
      }
    } finally {
      if (mounted) {
        setState(() => _loadingExisting = false);
      }
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _skuCtrl.dispose();
    _categoryCtrl.dispose();
    _customUnitCtrl.dispose();
    _priceCtrl.dispose();
    _hsnCtrl.dispose();
    _sacCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final parsedPrice = MoneyAmount.tryParse(_priceCtrl.text);
    if (parsedPrice == null) return;

    final effectiveUnit = _selectedUnit == 'other' &&
            _customUnitCtrl.text.trim().isNotEmpty
        ? _customUnitCtrl.text.trim().toLowerCase()
        : _selectedUnit;

    final input = CatalogItemInput(
      itemType: _itemType,
      name: _nameCtrl.text,
      description: _descriptionCtrl.text,
      sku: _skuCtrl.text,
      category: _categoryCtrl.text,
      unit: effectiveUnit,
      sellingPrice: parsedPrice,
      hsnCode: _hsnCtrl.text,
      sacCode: _sacCtrl.text,
    );

    final notifier = ref.read(catalogControllerProvider.notifier);
    final saved = widget.isEditing
        ? await notifier.updateItem(widget.itemId!, input)
        : await notifier.createItem(input);

    if (!mounted) return;
    if (saved != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.isEditing ? 'Catalog item updated.' : 'Catalog item added.',
          ),
        ),
      );
      context.go('/catalog/${saved.id}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(catalogControllerProvider);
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
                                ? '/catalog/${widget.itemId}'
                                : '/catalog',
                          ),
                          icon: const Icon(Icons.arrow_back),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          widget.isEditing
                              ? 'Edit Catalog Item'
                              : 'Add Catalog Item',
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
                    SegmentedButton<CatalogItemType>(
                      segments: const [
                        ButtonSegment(
                          value: CatalogItemType.product,
                          label: Text('Product'),
                          icon: Icon(Icons.inventory_2_outlined),
                        ),
                        ButtonSegment(
                          value: CatalogItemType.service,
                          label: Text('Service'),
                          icon: Icon(Icons.design_services_outlined),
                        ),
                      ],
                      selected: {_itemType},
                      onSelectionChanged: (selected) {
                        setState(() {
                          _itemType = selected.first;
                          if (!widget.isEditing &&
                              _itemType == CatalogItemType.service &&
                              _selectedUnit == 'piece') {
                            _selectedUnit = 'service';
                          } else if (!widget.isEditing &&
                              _itemType == CatalogItemType.product &&
                              _selectedUnit == 'service') {
                            _selectedUnit = 'piece';
                          }
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveFormRow(
                      first: TextFormField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Item Name *',
                        ),
                        validator: (v) =>
                            SmartBillValidators.validateRequiredText(
                          v,
                          label: 'Item name',
                          minLength: 2,
                          maxLength: 200,
                        ),
                      ),
                      second: TextFormField(
                        controller: _skuCtrl,
                        textCapitalization: TextCapitalization.characters,
                        decoration: const InputDecoration(
                          labelText: 'SKU / Item Code',
                        ),
                        validator: (v) {
                          final trimmed = v?.trim() ?? '';
                          if (trimmed.isNotEmpty && trimmed.length < 2) {
                            return 'SKU must be at least 2 characters';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveFormRow(
                      first: TextFormField(
                        controller: _categoryCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Category',
                          hintText: 'e.g. Electronics, Consulting',
                        ),
                      ),
                      second: DropdownButtonFormField<String>(
                        initialValue: _selectedUnit,
                        decoration: const InputDecoration(
                          labelText: 'Unit of Measurement *',
                        ),
                        items: CatalogUnits.standard
                            .map(
                              (u) => DropdownMenuItem(
                                value: u.code,
                                child: Text(u.label),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => _selectedUnit = value);
                        },
                      ),
                    ),
                    if (_selectedUnit == 'other') ...[
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _customUnitCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Custom Unit Name (Optional)',
                          hintText: 'e.g. carton, sheet',
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    ResponsiveFormRow(
                      first: TextFormField(
                        controller: _priceCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Selling Price (₹) *',
                          hintText: '0.00',
                        ),
                        validator: MoneyAmount.validateNonNegativePrice,
                      ),
                      second: _itemType == CatalogItemType.product
                          ? TextFormField(
                              controller: _hsnCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'HSN Code (Optional)',
                                hintText: '4-8 digits',
                              ),
                              validator:
                                  SmartBillValidators.validateOptionalHsn,
                            )
                          : TextFormField(
                              controller: _sacCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'SAC Code (Optional)',
                                hintText: '4-6 digits',
                              ),
                              validator:
                                  SmartBillValidators.validateOptionalSac,
                            ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    if (_itemType == CatalogItemType.product)
                      TextFormField(
                        controller: _sacCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'SAC Code (Optional)',
                        ),
                        validator: SmartBillValidators.validateOptionalSac,
                      )
                    else
                      TextFormField(
                        controller: _hsnCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'HSN Code (Optional)',
                        ),
                        validator: SmartBillValidators.validateOptionalHsn,
                      ),
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      controller: _descriptionCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Description',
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
                                        ? '/catalog/${widget.itemId}'
                                        : '/catalog',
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
                                      ? 'Update Item'
                                      : 'Save Item',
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
