import '../models/app_notification.dart';
import '../models/app_user.dart';
import '../models/item.dart';
import '../models/review.dart';
import '../models/swap_offer.dart';

/// Tamamen yerel, örnek veriler. Firebase'e yazılmaz.
class DemoData {
  static const userId = 'demo-user';
  static final date = DateTime(2025, 5, 12, 14, 30);

  static final users = <AppUser>[
    AppUser(uid: userId, email: '', displayName: 'Demo Kullanıcı', photoUrl: null,
        bio: 'Takas dünyasını keşfediyorum.', city: 'İstanbul', createdAt: date,
        ratingAverage: 5, ratingCount: 1),
    AppUser(uid: 'demo-ayse', email: '', displayName: 'Ayşe Yılmaz', photoUrl: null,
        bio: 'Kullanmadığım güzel eşyaları takas etmeyi seviyorum.', city: 'İstanbul',
        createdAt: date, ratingAverage: 5, ratingCount: 1),
    AppUser(uid: 'demo-mert', email: '', displayName: 'Mert Kaya', photoUrl: null,
        bio: 'Elektronik ve koleksiyon meraklısı.', city: 'İzmir', createdAt: date),
  ];

  static final items = <Item>[
    Item(id: 'demo-phone', ownerId: 'demo-ayse', ownerName: 'Ayşe Yılmaz', ownerPhotoUrl: null,
        title: 'iPhone 13', description: 'Temiz kullanılmış, kutusu ve şarj kablosu mevcut.',
        categoryId: 'telefon', attributes: {'marka': 'Apple', 'depolama': '128 GB', 'durum': 'İyi'},
        imageUrls: const [], createdAt: date),
    Item(id: 'demo-headphones', ownerId: 'demo-mert', ownerName: 'Mert Kaya', ownerPhotoUrl: null,
        title: 'Kablosuz kulaklık', description: 'Az kullanılmış, çalışır durumda kulaklık.',
        categoryId: 'elektronik', attributes: {'durum': 'Çok İyi'}, imageUrls: const [], createdAt: date),
    Item(id: 'demo-camera', ownerId: 'demo-ayse', ownerName: 'Ayşe Yılmaz', ownerPhotoUrl: null,
        title: 'Fotoğraf makinesi', description: 'Yeni maceralar için bir fotoğraf makinesi.',
        categoryId: 'elektronik', attributes: {'durum': 'İyi'}, imageUrls: const [], createdAt: date),
    Item(id: 'demo-book', ownerId: userId, ownerName: 'Demo Kullanıcı', ownerPhotoUrl: null,
        title: 'Kitap koleksiyonu', description: 'Keyifle okunmuş kitaplardan oluşan bir koleksiyon.',
        categoryId: 'diger', attributes: const {}, imageUrls: const [], createdAt: date),
  ];

  static final offers = <SwapOffer>[
    SwapOffer(id: 'demo-offer', requesterId: 'demo-ayse', requesterName: 'Ayşe Yılmaz',
        ownerId: userId, ownerName: 'Demo Kullanıcı', requestedItemId: 'demo-book',
        requestedItemTitle: 'Kitap koleksiyonu', requestedItemImage: null,
        offeredItemId: 'demo-camera', offeredItemTitle: 'Fotoğraf makinesi', offeredItemImage: null,
        status: SwapOfferStatus.pending, createdAt: date, message: 'Merhaba, takas etmek ister misin?'),
  ];

  static final notifications = <AppNotification>[
    AppNotification(id: 'demo-notification', userId: userId, type: NotificationType.offerReceived,
        title: 'Yeni takas teklifi', body: 'Ayşe, kitap koleksiyonuna teklif gönderdi.',
        createdAt: date, relatedOfferId: 'demo-offer'),
  ];

  static final reviews = <Review>[
    Review(id: 'demo-review', offerId: 'demo-old-offer', reviewerId: 'demo-mert',
        reviewerName: 'Mert Kaya', reviewedUserId: userId, rating: 5,
        comment: 'Çok keyifli bir takastı, teşekkürler!', createdAt: date),
    Review(id: 'demo-review-ayse', offerId: 'demo-old-offer-2', reviewerId: 'demo-mert',
        reviewerName: 'Mert Kaya', reviewedUserId: 'demo-ayse', rating: 5,
        comment: 'Sorunsuz bir takas oldu.', createdAt: date),
  ];

  static AppUser? user(String id) {
    for (final user in users) {
      if (user.uid == id) return user;
    }
    return null;
  }

  static Item? item(String id) {
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }

  static SwapOffer? offer(String id) {
    for (final offer in offers) {
      if (offer.id == id) return offer;
    }
    return null;
  }
}
