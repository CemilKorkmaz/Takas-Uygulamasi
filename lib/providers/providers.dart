import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../demo/demo_data.dart';
import '../models/app_notification.dart';
import '../models/app_user.dart';
import '../models/item.dart';
import '../models/review.dart';
import '../models/swap_offer.dart';
import '../repositories/item_repository.dart';
import '../repositories/notification_repository.dart';
import '../repositories/offer_repository.dart';
import '../repositories/user_repository.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';

final demoModeProvider = StateProvider<bool>((ref) => false);

final authServiceProvider = Provider<AuthService>((ref) => AuthService());
final storageServiceProvider = Provider<StorageService>((ref) => StorageService());
final userRepositoryProvider = Provider<UserRepository>((ref) => UserRepository());
final itemRepositoryProvider = Provider<ItemRepository>((ref) => ItemRepository());
final offerRepositoryProvider = Provider<OfferRepository>((ref) => OfferRepository());
final notificationRepositoryProvider =
    Provider<NotificationRepository>((ref) => NotificationRepository());

final authStateProvider = StreamProvider<User?>((ref) {
  if (ref.watch(demoModeProvider)) return Stream.value(null);
  return ref.watch(authServiceProvider).authStateChanges;
});

final currentUserDocProvider = StreamProvider<AppUser?>((ref) {
  if (ref.watch(demoModeProvider)) return Stream.value(DemoData.user(DemoData.userId));
  final auth = ref.watch(authStateProvider).valueOrNull;
  if (auth == null) return const Stream.empty();
  return ref.watch(userRepositoryProvider).watchUser(auth.uid);
});

final feedItemsProvider = StreamProvider<List<Item>>((ref) {
  if (ref.watch(demoModeProvider)) {
    return Stream.value(DemoData.items.where((i) => i.ownerId != DemoData.userId).toList());
  }
  final uid = ref.watch(authStateProvider).valueOrNull?.uid;
  return ref.watch(itemRepositoryProvider).watchFeed(excludeOwnerId: uid);
});

final myItemsProvider = StreamProvider<List<Item>>((ref) {
  if (ref.watch(demoModeProvider)) {
    return Stream.value(DemoData.items.where((i) => i.ownerId == DemoData.userId).toList());
  }
  final uid = ref.watch(authStateProvider).valueOrNull?.uid;
  if (uid == null) return const Stream.empty();
  return ref.watch(itemRepositoryProvider).watchUserItems(uid);
});

final incomingOffersProvider = StreamProvider<List<SwapOffer>>((ref) {
  if (ref.watch(demoModeProvider)) return Stream.value(DemoData.offers);
  final uid = ref.watch(authStateProvider).valueOrNull?.uid;
  if (uid == null) return const Stream.empty();
  return ref.watch(offerRepositoryProvider).watchIncomingOffers(uid);
});

final outgoingOffersProvider = StreamProvider<List<SwapOffer>>((ref) {
  if (ref.watch(demoModeProvider)) return Stream.value([]);
  final uid = ref.watch(authStateProvider).valueOrNull?.uid;
  if (uid == null) return const Stream.empty();
  return ref.watch(offerRepositoryProvider).watchOutgoingOffers(uid);
});

final notificationsProvider = StreamProvider<List<AppNotification>>((ref) {
  if (ref.watch(demoModeProvider)) return Stream.value(DemoData.notifications);
  final uid = ref.watch(authStateProvider).valueOrNull?.uid;
  if (uid == null) return const Stream.empty();
  return ref.watch(notificationRepositoryProvider).watchNotifications(uid);
});

final unreadNotificationCountProvider = StreamProvider<int>((ref) {
  if (ref.watch(demoModeProvider)) return Stream.value(DemoData.notifications.where((n) => !n.isRead).length);
  final uid = ref.watch(authStateProvider).valueOrNull?.uid;
  if (uid == null) return const Stream.empty();
  return ref.watch(notificationRepositoryProvider).watchUnreadCount(uid);
});

final userReviewsProvider =
    StreamProvider.family<List<Review>, String>((ref, uid) {
  if (ref.watch(demoModeProvider)) return Stream.value(DemoData.reviews.where((r) => r.reviewedUserId == uid).toList());
  return ref.watch(userRepositoryProvider).watchReviewsForUser(uid);
});

final offerByIdProvider =
    StreamProvider.family<SwapOffer?, String>((ref, offerId) {
  if (ref.watch(demoModeProvider)) return Stream.value(DemoData.offer(offerId));
  return ref.watch(offerRepositoryProvider).watchOffer(offerId);
});

final itemByIdProvider = StreamProvider.family<Item?, String>((ref, id) {
  if (ref.watch(demoModeProvider)) return Stream.value(DemoData.item(id));
  return ref.watch(itemRepositoryProvider).watchItem(id);
});

final userByIdProvider = StreamProvider.family<AppUser?, String>((ref, id) {
  if (ref.watch(demoModeProvider)) return Stream.value(DemoData.user(id));
  return ref.watch(userRepositoryProvider).watchUser(id);
});

final userItemsProvider = StreamProvider.family<List<Item>, String>((ref, id) {
  if (ref.watch(demoModeProvider)) {
    return Stream.value(DemoData.items.where((i) => i.ownerId == id).toList());
  }
  return ref.watch(itemRepositoryProvider).watchUserItems(id);
});

final currentUserIdProvider = Provider<String?>((ref) {
  if (ref.watch(demoModeProvider)) return DemoData.userId;
  return ref.watch(authStateProvider).valueOrNull?.uid;
});
