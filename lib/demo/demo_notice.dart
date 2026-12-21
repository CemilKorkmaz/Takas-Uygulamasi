import 'package:flutter/cupertino.dart';

Future<void> showDemoNotice(BuildContext context) {
  return showCupertinoDialog<void>(
    context: context,
    builder: (context) => CupertinoAlertDialog(
      title: const Text('Demo modu'),
      content: const Text('Bu ekranları örnek verilerle inceleyebilirsiniz. Demo modunda değişiklikler kaydedilmez ve gerçek işlem yapılmaz.'),
      actions: [
        CupertinoDialogAction(
          onPressed: () => Navigator.pop(context),
          child: const Text('Tamam'),
        ),
      ],
    ),
  );
}
