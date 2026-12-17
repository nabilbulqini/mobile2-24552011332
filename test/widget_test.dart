import 'package:flutter_test/flutter_test.dart';
import 'package:kampusku/main.dart';

void main() {
  testWidgets('Beranda KampusKu menampilkan judul dan mata kuliah', (tester) async {
    await tester.pumpWidget(const KampusKuApp());

    expect(find.text('KampusKu'), findsOneWidget);
    expect(find.text('Pemrograman Mobile II'), findsOneWidget);
  });
}
