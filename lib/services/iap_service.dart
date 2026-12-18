import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// Google Play Billing IAP service for Remove Ads (USD 4.99).
class IapService {
  static const String removeAdsProductId = 'remove_ads_499';
  static const String fallbackPriceDisplay = 'USD 4.99';

  InAppPurchase? _iap;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  ProductDetails? _removeAdsProduct;
  bool _storeAvailable = false;

  VoidCallback? onRemoveAdsUnlocked;
  void Function(String message)? onStatusMessage;

  String get priceLabel => _removeAdsProduct?.price ?? fallbackPriceDisplay;
  bool get isStoreProductLoaded => _storeAvailable && _removeAdsProduct != null;

  Future<void> init({
    required VoidCallback onUnlocked,
    void Function(String message)? onMessage,
  }) async {
    onRemoveAdsUnlocked = onUnlocked;
    onStatusMessage = onMessage;

    try {
      final iap = InAppPurchase.instance;
      _iap = iap;
      _storeAvailable = await iap.isAvailable();
      if (!_storeAvailable) return;

      _subscription?.cancel();
      _subscription = iap.purchaseStream.listen(
        _onPurchaseUpdate,
        onError: (_) {},
      );

      final response = await iap.queryProductDetails({removeAdsProductId});
      if (response.productDetails.isNotEmpty) {
        _removeAdsProduct = response.productDetails.first;
      }
    } catch (_) {
      _storeAvailable = false;
    }
  }

  Future<bool> purchaseRemoveAds() async {
    if (_storeAvailable && _removeAdsProduct != null && _iap != null) {
      final param = PurchaseParam(productDetails: _removeAdsProduct!);
      return _iap!.buyNonConsumable(purchaseParam: param);
    }
    return false;
  }

  Future<void> restorePurchases() async {
    if (!_storeAvailable || _iap == null) {
      onStatusMessage?.call('Google Play Billing is unavailable on this device right now.');
      return;
    }
    try {
      await _iap!.restorePurchases();
      onStatusMessage?.call('Purchase restoration requested from Google Play.');
    } catch (_) {
      onStatusMessage?.call('Could not reach Google Play to restore purchases.');
    }
  }

  Future<void> _onPurchaseUpdate(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      if (purchase.productID == removeAdsProductId) {
        if (purchase.status == PurchaseStatus.purchased ||
            purchase.status == PurchaseStatus.restored) {
          onRemoveAdsUnlocked?.call();
          onStatusMessage?.call('Remove Ads activated! Enjoy Tidy Office ad-free.');
        } else if (purchase.status == PurchaseStatus.error) {
          onStatusMessage?.call(purchase.error?.message ?? 'Purchase could not be completed.');
        }
      }
      if (purchase.pendingCompletePurchase && _iap != null) {
        await _iap!.completePurchase(purchase);
      }
    }
  }

  void dispose() {
    _subscription?.cancel();
  }
}
