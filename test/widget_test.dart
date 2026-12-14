import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rimo/main.dart';
import 'package:rimo/models/user_model.dart';
import 'package:rimo/ui/pages/goal_selection_page.dart';
import 'package:rimo/ui/pages/home_page.dart';
import 'package:rimo/ui/pages/interest_selection_page.dart';
import 'package:rimo/ui/pages/login_page.dart';
import 'package:rimo/services/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await LocalStorageService.clearUser();
  });

  testWidgets('RiMO Register screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const RiMOApp());

    // Verify header title and subtitle
    expect(find.text('Daftar'), findsOneWidget);
    expect(find.text('Buat akun untuk memulai'), findsOneWidget);

    // Verify form fields
    expect(find.text('Nama Lengkap'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Nomor Handphone'), findsOneWidget);
    expect(find.text('Atur Kata Sandi'), findsOneWidget);

    // Verify buttons
    expect(find.text('Daftar Sekarang'), findsOneWidget);
    expect(find.text('Lanjutkan dengan Google'), findsOneWidget);
    expect(find.text('Lanjutkan dengan Facebook'), findsOneWidget);
  });

  testWidgets('RiMO InterestSelectionScreen UI and navigation to GoalSelectionScreen',
      (WidgetTester tester) async {
    final testUser = UserModel(
      name: 'Zayyan Raka',
      email: 'zayyanraka10@gmail.com',
      phone: '(+62) 857-1234-5678',
      password: 'password123',
    );

    await LocalStorageService.saveUser(testUser);

    tester.view.physicalSize = const Size(400, 950);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: InterestSelectionPage(user: testUser),
      ),
    );

    // Verify titles and progress
    expect(find.text('Bidang apa yang\ningin kamu minati?'), findsOneWidget);
    expect(find.text('1/2'), findsOneWidget);

    // Verify 6 interest cards
    expect(find.text('Programming'), findsOneWidget);
    expect(find.text('Desain'), findsOneWidget);
    expect(find.text('Bisnis & Keuangan'), findsOneWidget);
    expect(find.text('Bahasa'), findsOneWidget);
    expect(find.text('Artificial Intelligence'), findsOneWidget);
    expect(find.text('Public speaking'), findsOneWidget);

    // Verify "Selanjutnya" button
    expect(find.byKey(const ValueKey('btn_selanjutnya')), findsOneWidget);

    // Tap on Desain card to toggle it
    await tester.tap(find.byKey(const ValueKey('card_Desain')));
    await tester.pump();

    // Tap Selanjutnya button (navigates to GoalSelectionScreen)
    await tester.tap(find.byKey(const ValueKey('btn_selanjutnya')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Verify stored user has updated interests in Local Storage
    final retrievedUser = await LocalStorageService.getUser();
    expect(retrievedUser, isNotNull);
    expect(retrievedUser!.name, 'Zayyan Raka');
    expect(retrievedUser.selectedInterests.contains('Desain'), isTrue);

    // Verify GoalSelectionScreen was pushed
    expect(find.text('Apa tujuan anda\nbelajar di RIMO?'), findsOneWidget);
    expect(find.text('2/2'), findsOneWidget);
  });

  testWidgets('RiMO GoalSelectionScreen UI and Local Storage test',
      (WidgetTester tester) async {
    final testUser = UserModel(
      name: 'Zayyan Raka',
      email: 'zayyanraka10@gmail.com',
      phone: '(+62) 857-1234-5678',
      password: 'password123',
      selectedInterests: ['Programming', 'Desain'],
    );

    await LocalStorageService.saveUser(testUser);

    tester.view.physicalSize = const Size(400, 950);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: GoalSelectionPage(user: testUser),
      ),
    );

    // Verify titles and progress
    expect(find.text('Apa tujuan anda\nbelajar di RIMO?'), findsOneWidget);
    expect(find.text('2/2'), findsOneWidget);

    // Verify 5 goal cards
    expect(find.text('Mendapatkan Pekerjaan Baru'), findsOneWidget);
    expect(find.text('Berpindah Karir'), findsOneWidget);
    expect(find.text('Mengembangkan Karir'), findsOneWidget);
    expect(find.text('Hobi & Wawasan'), findsOneWidget);
    expect(find.text('Mendapatkan Sertifikat'), findsOneWidget);

    // Tap on 'Berpindah Karir'
    await tester.tap(find.byKey(const ValueKey('goal_Berpindah Karir')));
    await tester.pump();

    // Tap Selanjutnya button
    await tester.tap(find.byKey(const ValueKey('btn_goal_selanjutnya')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Verify stored user has updated goal in Local Storage
    final retrievedUser = await LocalStorageService.getUser();
    expect(retrievedUser, isNotNull);
    expect(retrievedUser!.selectedGoal, 'Berpindah Karir');
  });

  testWidgets('RiMO Login screen UI and validation test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginPage(),
      ),
    );

    // Verify titles
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Masuk ke akun Anda untuk melanjutkan'), findsOneWidget);

    // Verify form fields
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Kata Sandi'), findsOneWidget);
    expect(find.text('Lupa Kata Sandi?'), findsOneWidget);

    // Verify buttons and footer
    expect(find.text('Masuk Sekarang'), findsOneWidget);
    expect(find.text('Lanjutkan dengan Google'), findsOneWidget);
    expect(find.text('Lanjutkan dengan Facebook'), findsOneWidget);
    expect(find.text('Belum memiliki akun? '), findsOneWidget);
    expect(find.text('Daftar'), findsOneWidget);

    // Enter valid email and password
    await tester.enterText(find.widgetWithText(TextField, '').first, 'testuser@gmail.com');
    await tester.enterText(find.widgetWithText(TextField, '').last, 'secretpassword123');
    await tester.pump();

    // Tap Masuk Sekarang button
    await tester.tap(find.byKey(const ValueKey('btn_login_submit')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Verify user session saved
    final user = await LocalStorageService.getUser();
    expect(user, isNotNull);
    expect(user!.email, 'testuser@gmail.com');
  });

  testWidgets('RiMO navigation between RegisterPage and LoginPage', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 950);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const RiMOApp());

    // Initially on RegisterPage
    expect(find.text('Daftar Sekarang'), findsOneWidget);

    // Tap "Masuk" footer button using key
    await tester.tap(find.byKey(const ValueKey('btn_go_to_login')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Verify now on LoginPage
    expect(find.text('Masuk Sekarang'), findsOneWidget);
    expect(find.text('Lupa Kata Sandi?'), findsOneWidget);

    // Tap "Daftar" footer button using key
    await tester.tap(find.byKey(const ValueKey('btn_go_to_register')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Verify back on RegisterPage
    expect(find.text('Daftar Sekarang'), findsOneWidget);
  });

  testWidgets('RiMO HomePage displays logged-in user name, AI Skill Match card, categories, recommendations, and bottom bar',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 950);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final loggedInUser = UserModel(
      name: 'Mochammad Rayhan',
      email: 'rayhan@rimo.id',
      phone: '(+62) 812-3456-7890',
      password: 'securePassword123',
      selectedGoal: 'UI/UX Designer',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(user: loggedInUser),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Verify dynamic user name displayed according to logged-in user
    expect(find.text('Selamat Datang Kembali,'), findsOneWidget);
    expect(find.text('Mochammad Rayhan'), findsOneWidget);

    // 2. Verify dynamic AI Skill Match card (empty state tailored to user goal)
    expect(find.text('AI SKILL MATCH'), findsOneWidget);
    expect(find.text('Siap Jadi UI/UX Designer?'), findsOneWidget);
    expect(find.text('Analisis Lowongan Sekarang'), findsOneWidget);

    // 3. Verify learning categories
    expect(find.text('Kategori Pembelajaran'), findsOneWidget);
    expect(find.text('Coding'), findsOneWidget);
    expect(find.text('Design'), findsOneWidget);
    expect(find.text('Marketing'), findsOneWidget);
    expect(find.text('Lainnya'), findsOneWidget);

    // 4. Verify recommendations section and courses
    expect(find.text('Rekomendasi untukmu'), findsOneWidget);
    expect(find.text('Python for Data Analysis'), findsOneWidget);
    expect(find.text('Aris Setiawan'), findsOneWidget);
    expect(find.text('Rp150.000'), findsOneWidget);

    // 5. Verify custom bottom navigation bar
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('MyClass'), findsOneWidget);
    expect(find.text('Project'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.byIcon(Icons.auto_awesome), findsOneWidget);
  });

  testWidgets('RiMO CourseDetailPage displays complete details according to Figma design and course model',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 950);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final loggedInUser = UserModel(
      name: 'Mochammad Rayhan',
      email: 'rayhan@rimo.id',
      phone: '(+62) 812-3456-7890',
      password: 'securePassword123',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(user: loggedInUser),
      ),
    );
    await tester.pumpAndSettle();

    // Tap on the first recommendation card (Python for Data Analysis)
    final courseCardFinder = find.text('Python for Data Analysis');
    expect(courseCardFinder, findsOneWidget);
    await tester.tap(courseCardFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Verify CourseDetailPage elements:
    // 1. App Bar with Title & Bookmark
    expect(find.text('Python for Data Analysis'), findsAtLeastNWidgets(1));
    expect(find.byIcon(Icons.bookmark_rounded), findsOneWidget);

    // 2. Stats (Rating & Siswa)
    expect(find.text('RATING'), findsOneWidget);
    expect(find.text('4.8'), findsOneWidget);
    expect(find.text('/5.0'), findsOneWidget);
    expect(find.text('SISWA'), findsOneWidget);
    expect(find.text('750+'), findsWidgets);

    // 3. Instructor section
    expect(find.text('Aris Setiawan'), findsWidgets);
    expect(find.text('Senior Backend Developer'), findsOneWidget);

    // 4. Tentang Materi Section
    expect(find.text('Tentang Materi'), findsOneWidget);
    expect(
      find.textContaining('Python for Data Analysis adalah pembelajaran yang berfokus'),
      findsOneWidget,
    );

    // 5. Kenapa Belajar Ini? Section
    expect(find.text('Kenapa Belajar Ini?'), findsOneWidget);
    expect(find.text('Kurikulum Industri'), findsOneWidget);
    expect(find.text('Sertifikat Kelulusan'), findsOneWidget);
    expect(find.text('Asisten Belajar'), findsOneWidget);
    expect(find.text('Project Nyata'), findsOneWidget);

    // 6. Bottom Sticky Bar: Total Harga and Beli Sekarang
    expect(find.text('TOTAL HARGA'), findsOneWidget);
    expect(find.text('Rp150.000'), findsWidgets);
    expect(find.text('Beli Sekarang'), findsOneWidget);

    // 6. Tap "Beli Sekarang" and verify payment modal opens
    await tester.tap(find.text('Beli Sekarang'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Metode Pembayaran'), findsOneWidget);
    expect(find.text('Harga Pelatihan'), findsOneWidget);
    expect(find.text('E-Wallet'), findsOneWidget);
    expect(find.text('GoPay'), findsOneWidget);
    expect(find.text('ShopeePay'), findsOneWidget);
    expect(find.text('Bayar Sekarang'), findsOneWidget);
  });

  testWidgets('RiMO ProjectPage matches Figma node 2-4966 without Total Point and Project Aktif cards',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 950);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: HomePage(),
      ),
    );
    await tester.pumpAndSettle();

    // Tap on Project navigation tab (index 2)
    await tester.tap(find.text('Project'));
    await tester.pumpAndSettle();

    // 1. Verify Header
    expect(find.text('Project'), findsWidgets);
    expect(
      find.textContaining('Latih keterampilan Anda dengan mengerjakan'),
      findsOneWidget,
    );

    // 2. Requirement Check: TOTAL POIN and PROJECT AKTIF cards are REMOVED!
    expect(find.text('TOTAL POIN'), findsNothing);
    expect(find.text('PROJECT AKTIF'), findsNothing);

    // 3. Verify Tabs
    expect(find.text('Semua Project'), findsOneWidget);
    expect(find.text('Sedang Berjalan'), findsOneWidget);

    // 4. Verify Project Level Sections
    expect(find.text('Project Pemula'), findsOneWidget);
    expect(find.text('Keterampilan dasar untuk memulai'), findsOneWidget);
    expect(find.text('Project Menengah'), findsOneWidget);
    expect(find.text('Tingkatkan kompetensi inti Anda'), findsOneWidget);
    expect(find.text('Project Mahir'), findsOneWidget);

    // 5. Verify Project Card content from Figma
    expect(
      find.text('Membuat Kalkulator Sederhana dengan Python'),
      findsWidgets,
    );
    expect(find.text('2 Minggu'), findsWidgets);
    expect(find.text('1.000 Poin'), findsWidgets);
    expect(find.text('Lihat Detail'), findsWidgets);

    // 6. Tap "Lihat Detail" to navigate to ProjectDetailPage
    await tester.tap(find.text('Lihat Detail').first);
    await tester.pumpAndSettle();

    // 7. Verify Detail Page matches Figma
    expect(find.text('DURASI'), findsOneWidget);
    expect(find.text('POIN'), findsOneWidget);
    expect(find.text('Deskripsi Project'), findsOneWidget);
    expect(find.text('Deadline Pengerjaan'), findsOneWidget);
    expect(find.text('5 Mei 2026'), findsOneWidget);
    expect(find.text('Daftar Project +'), findsOneWidget);

    // 8. Test Enrolling in Project
    await tester.tap(find.text('Daftar Project +'));
    await tester.pumpAndSettle();

    expect(find.text('Pendaftaran Berhasil!'), findsOneWidget);
    await tester.tap(find.text('Mulai Kerjakan'));
    await tester.pumpAndSettle();

    // Go back to Project Page
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();

    // Switch to "Sedang Berjalan" tab and verify enrolled project appears
    await tester.tap(find.text('Sedang Berjalan'));
    await tester.pumpAndSettle();

    expect(find.text('Progress Pengerjaan'), findsOneWidget);
    expect(find.text('Lanjutkan Project'), findsOneWidget);
  });
}


