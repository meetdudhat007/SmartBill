import 'package:equatable/equatable.dart';
import 'package:smartbill_app/core/utils/money_amount.dart';

enum CatalogItemType {
  product('product', 'Product'),
  service('service', 'Service');

  const CatalogItemType(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static CatalogItemType fromApi(String value) {
    return value == 'service'
        ? CatalogItemType.service
        : CatalogItemType.product;
  }
}

abstract final class CatalogUnits {
  static const List<({String code, String label})> standard = [
    (code: 'piece', label: 'Piece'),
    (code: 'kg', label: 'Kg'),
    (code: 'gram', label: 'Gram'),
    (code: 'litre', label: 'Litre'),
    (code: 'millilitre', label: 'Millilitre'),
    (code: 'metre', label: 'Metre'),
    (code: 'box', label: 'Box'),
    (code: 'packet', label: 'Packet'),
    (code: 'hour', label: 'Hour'),
    (code: 'day', label: 'Day'),
    (code: 'service', label: 'Service'),
    (code: 'other', label: 'Other'),
  ];

  static String displayLabel(String unitCode) {
    final normalized = unitCode.trim().toLowerCase();
    for (final entry in standard) {
      if (entry.code == normalized) return entry.label;
    }
    return unitCode;
  }
}

class CatalogItem extends Equatable {
  const CatalogItem({
    required this.id,
    required this.businessId,
    required this.itemType,
    required this.name,
    this.description,
    this.sku,
    this.category,
    required this.unit,
    required this.sellingPrice,
    this.hsnCode,
    this.sacCode,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String businessId;
  final CatalogItemType itemType;
  final String name;
  final String? description;
  final String? sku;
  final String? category;
  final String unit;
  final MoneyAmount sellingPrice;
  final String? hsnCode;
  final String? sacCode;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory CatalogItem.fromJson(Map<String, dynamic> json) {
    final rawPrice = json['selling_price']?.toString() ?? '0.00';
    final parsedPrice =
        MoneyAmount.tryParse(rawPrice) ?? MoneyAmount.fromMinorUnits(0);
    return CatalogItem(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      itemType: CatalogItemType.fromApi(json['item_type'] as String),
      name: json['name'] as String,
      description: json['description'] as String?,
      sku: json['sku'] as String?,
      category: json['category'] as String?,
      unit: (json['unit'] as String?) ?? 'piece',
      sellingPrice: parsedPrice,
      hsnCode: json['hsn_code'] as String?,
      sacCode: json['sac_code'] as String?,
      isActive: (json['is_active'] as bool?) ?? true,
      createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
      updatedAt: DateTime.parse(json['updated_at'] as String).toUtc(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        businessId,
        itemType,
        name,
        description,
        sku,
        category,
        unit,
        sellingPrice,
        hsnCode,
        sacCode,
        isActive,
        createdAt,
        updatedAt,
      ];
}

class CatalogItemInput {
  const CatalogItemInput({
    required this.itemType,
    required this.name,
    this.description,
    this.sku,
    this.category,
    required this.unit,
    required this.sellingPrice,
    this.hsnCode,
    this.sacCode,
  });

  final CatalogItemType itemType;
  final String name;
  final String? description;
  final String? sku;
  final String? category;
  final String unit;
  final MoneyAmount sellingPrice;
  final String? hsnCode;
  final String? sacCode;

  static String? _clean(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  Map<String, dynamic> toJson() {
    return {
      'item_type': itemType.apiValue,
      'name': name.trim(),
      'description': _clean(description),
      'sku': _clean(sku)?.toUpperCase(),
      'category': _clean(category),
      'unit': unit.trim().toLowerCase(),
      'selling_price': sellingPrice.toDecimalString(),
      'hsn_code': _clean(hsnCode),
      'sac_code': _clean(sacCode),
    };
  }
}

class CatalogPageResult {
  const CatalogPageResult({
    required this.items,
    required this.categories,
    required this.total,
    required this.page,
    required this.pageSize,
    required this.totalPages,
    this.fromCache = false,
  });

  final List<CatalogItem> items;
  final List<String> categories;
  final int total;
  final int page;
  final int pageSize;
  final int totalPages;
  final bool fromCache;
}
