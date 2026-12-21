import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:takas_uygulamasi/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:takas_uygulamasi/demo/demo_data.dart';
import 'package:takas_uygulamasi/providers/providers.dart';

void main() {
  test('demo verileri Firebase servislerine erişmeden yüklenir', () async {
    final container = ProviderContainer(overrides: [
      authServiceProvider.overrideWith((ref) => throw StateError('Firebase kullanılmamalı')),
      itemRepositoryProvider.overrideWith((ref) => throw StateError('Firebase kullanılmamalı')),
      userRepositoryProvider.overrideWith((ref) => throw StateError('Firebase kullanılmamalı')),
      offerRepositoryProvider.overrideWith((ref) => throw StateError('Firebase kullanılmamalı')),
      notificationRepositoryProvider.overrideWith((ref) => throw StateError('Firebase kullanılmamalı')),
    ]);
    addTearDown(container.dispose);
    container.read(demoModeProvider.notifier).state = true;

    expect(await container.read(authStateProvider.future), isNull);
    expect(container.read(currentUserIdProvider), DemoData.userId);
    expect((await container.read(currentUserDocProvider.future))?.displayName, 'Demo Kullanıcı');
    expect((await container.read(feedItemsProvider.future)).length, 3);
    expect((await container.read(myItemsProvider.future)).single.id, 'demo-book');
    expect((await container.read(itemByIdProvider('demo-phone').future))?.title, 'iPhone 13');
    expect((await container.read(userByIdProvider('demo-ayse').future))?.displayName, 'Ayşe Yılmaz');
    expect((await container.read(userItemsProvider('demo-ayse').future)).length, 2);
    expect((await container.read(incomingOffersProvider.future)).single.id, 'demo-offer');
    expect((await container.read(outgoingOffersProvider.future)), isEmpty);
    expect((await container.read(offerByIdProvider('demo-offer').future))?.ownerId, DemoData.userId);
    expect((await container.read(notificationsProvider.future)).single.relatedOfferId, 'demo-offer');
    expect(await container.read(unreadNotificationCountProvider.future), 1);
    expect((await container.read(userReviewsProvider(DemoData.userId).future)).single.rating, 5);
  });

  testWidgets('demo giriş, ürün detayı ve çıkış', (tester) async {
    await initializeDateFormatting('tr_TR', null);
    tester.view.physicalSize = const Size(500, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(ProviderScope(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        itemRepositoryProvider.overrideWith((ref) => throw StateError('Firebase kullanılmamalı')),
        userRepositoryProvider.overrideWith((ref) => throw StateError('Firebase kullanılmamalı')),
      ],
      child: const TakasApp(),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Demo olarak incele'), findsOneWidget);
    await tester.tap(find.text('Demo olarak incele'));
    await tester.pumpAndSettle();
    expect(find.text('Demo modu · Örnek veriler'), findsOneWidget);
    expect(find.text('iPhone 13'), findsOneWidget);

    await tester.tap(find.text('iPhone 13'));
    await tester.pumpAndSettle();
    expect(find.text('Takas Teklifi Gönder'), findsOneWidget);
    await tester.tap(find.text('Takas Teklifi Gönder'));
    await tester.pumpAndSettle();
    expect(find.text('Demo modu'), findsOneWidget);
    await tester.tap(find.text('Tamam'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(CupertinoIcons.back));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Demo Kullanıcı'), findsOneWidget);
    await tester.tap(find.byIcon(CupertinoIcons.square_arrow_right));
    await tester.pumpAndSettle();
    expect(find.text('Demo olarak incele'), findsOneWidget);
  });

}
