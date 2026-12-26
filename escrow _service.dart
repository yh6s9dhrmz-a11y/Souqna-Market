import 'package:supabase_flutter/supabase_flutter.dart';

class EscrowService {
  EscrowService(this._client);
  final SupabaseClient _client;

  Future> createOrder({
    required String listingId,
    required String buyerId,
    required double deliveryLat,
    required double deliveryLng,
  }) async {
    final res = await _client.rpc('create_escrow_order', params: {
      'p_listing_id': listingId,
      'p_buyer_id': buyerId,
      'p_delivery_lat': deliveryLat,
      'p_delivery_lng': deliveryLng,
    });
    return Map<String, dynamic>.from(res as Map);
  }

  Future<void> completeOrder(String orderId) async {
    await _client.rpc('complete_order', params: {
      'p_order_id': orderId,
    });
  }

  Future<void> cancelOrder(String orderId, String reason) async {
    await _client.rpc('cancel_escrow_order', params: {
      'p_order_id': orderId,
      'p_reason': reason,
    });
  }
}
