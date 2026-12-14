enum ProjectLevel {
  pemula,
  menengah,
  mahir;

  String get displayName {
    switch (this) {
      case ProjectLevel.pemula:
        return 'Project Pemula';
      case ProjectLevel.menengah:
        return 'Project Menengah';
      case ProjectLevel.mahir:
        return 'Project Mahir';
    }
  }

  String get subtitle {
    switch (this) {
      case ProjectLevel.pemula:
        return 'Keterampilan dasar untuk memulai';
      case ProjectLevel.menengah:
        return 'Tingkatkan kompetensi inti Anda';
      case ProjectLevel.mahir:
        return 'Bangun sistem kompleks skala industri';
    }
  }

  String get label {
    switch (this) {
      case ProjectLevel.pemula:
        return 'Pemula';
      case ProjectLevel.menengah:
        return 'Menengah';
      case ProjectLevel.mahir:
        return 'Mahir';
    }
  }
}

class ProjectChecklistItem {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;

  const ProjectChecklistItem({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
  });

  ProjectChecklistItem copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
  }) {
    return ProjectChecklistItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class ProjectModel {
  final String id;
  final String title;
  final ProjectLevel level;
  final String duration;
  final String studentCount;
  final String description;
  final String deadline;
  final String language;
  final List<String> tools;
  final List<String> skills;
  final List<String> tasks;
  final List<ProjectChecklistItem> checklist;
  final String? imageAsset;
  final bool isEnrolled;
  final double progress;
  final bool isBookmarked;
  final String? submissionUrl;
  final bool isSubmitted;
  final DateTime? submittedAt;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.level,
    required this.duration,
    required this.studentCount,
    required this.description,
    required this.deadline,
    required this.language,
    this.tools = const [],
    this.skills = const [],
    this.tasks = const [],
    this.checklist = const [],
    this.imageAsset,
    this.isEnrolled = false,
    this.progress = 0.0,
    this.isBookmarked = false,
    this.submissionUrl,
    this.isSubmitted = false,
    this.submittedAt,
  });

  List<ProjectChecklistItem> get effectiveChecklist {
    if (checklist.isNotEmpty) return checklist;
    return tasks.asMap().entries.map((entry) {
      return ProjectChecklistItem(
        id: '${id}_task_${entry.key}',
        title: entry.value,
        description: 'Langkah ${entry.key + 1} pengerjaan project',
        isCompleted: false,
      );
    }).toList();
  }

  bool get isAllChecklistCompleted {
    final list = effectiveChecklist;
    return list.isNotEmpty && list.every((item) => item.isCompleted);
  }

  int get completedChecklistCount =>
      effectiveChecklist.where((item) => item.isCompleted).length;

  double get calculatedProgress {
    final list = effectiveChecklist;
    if (list.isEmpty) return progress;
    return completedChecklistCount / list.length;
  }

  ProjectModel copyWith({
    String? id,
    String? title,
    ProjectLevel? level,
    String? duration,
    String? studentCount,
    String? description,
    String? deadline,
    String? language,
    List<String>? tools,
    List<String>? skills,
    List<String>? tasks,
    List<ProjectChecklistItem>? checklist,
    String? imageAsset,
    bool? isEnrolled,
    double? progress,
    bool? isBookmarked,
    String? submissionUrl,
    bool? isSubmitted,
    DateTime? submittedAt,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      title: title ?? this.title,
      level: level ?? this.level,
      duration: duration ?? this.duration,
      studentCount: studentCount ?? this.studentCount,
      description: description ?? this.description,
      deadline: deadline ?? this.deadline,
      language: language ?? this.language,
      tools: tools ?? this.tools,
      skills: skills ?? this.skills,
      tasks: tasks ?? this.tasks,
      checklist: checklist ?? this.checklist,
      imageAsset: imageAsset ?? this.imageAsset,
      isEnrolled: isEnrolled ?? this.isEnrolled,
      progress: progress ?? this.progress,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      submissionUrl: submissionUrl ?? this.submissionUrl,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }

  static List<ProjectModel> get defaultProjects => [
    // Pemula
    const ProjectModel(
      id: 'proj_1',
      title: 'Membuat Kalkulator Sederhana dengan Python',
      level: ProjectLevel.pemula,
      duration: '2 Minggu',
      studentCount: '+750 students',
      deadline: '5 Mei 2026',
      language: 'Python',
      imageAsset: 'assets/images/jomok.jpg',
      isEnrolled: true,
      progress: 0.6,
      checklist: [
        ProjectChecklistItem(
          id: 'c1_1',
          title: 'Buat file program Python',
          description: 'Membuka code editor dan membuat file project.py',
          isCompleted: true,
        ),
        ProjectChecklistItem(
          id: 'c1_2',
          title: 'Tulis kode untuk input angka',
          description: 'Tuliskan code untuk input angka dan simpan di variabel',
          isCompleted: true,
        ),
        ProjectChecklistItem(
          id: 'c1_3',
          title: 'Tambahkan pilihan operasi',
          description:
              'Buat pilihan operasi seperti penjumlahan, pengurangan, pembagian dan perkalian',
          isCompleted: true,
        ),
        ProjectChecklistItem(
          id: 'c1_4',
          title: 'Tulis logika perhitungan',
          description: 'Gunakan If-else untuk membuat logika perhitungan',
          isCompleted: false,
        ),
        ProjectChecklistItem(
          id: 'c1_5',
          title: 'Jalankan dan cek hasil program',
          description: 'Run file project.py dan perbaiki jika ada error',
          isCompleted: false,
        ),
      ],
      description:
          'Membangun kalkulator sederhana dengan python merupakan project dengan level pemula. Project ini menggunakan bahasa pemrograman python dengan menerapkan konsep dasar seperti variabel, input/output, dan logika percabangan. Project ini membantu memahami alur program sekaligus melatih kemampuan problem solving dalam pemrograman.',
      tools: ['Python 3.11', 'VS Code', 'Terminal / CLI'],
      skills: [
        'Variabel & Tipe Data',
        'Input / Output Handling',
        'Logika Percabangan (if-elif-else)',
        'Error Handling & Exception',
      ],
      tasks: [
        'Instalasi Python & Setup Environment',
        'Membuat Struktur Menu Operasi Matematika',
        'Mengimplementasikan Fungsi Aritmatika (+, -, *, /)',
        'Menambahkan Validasi Input & Pencegahan Division by Zero',
        'Testing & Dokumentasi Kode',
      ],
    ),
    const ProjectModel(
      id: 'proj_2',
      title: 'Menyusun Portofolio Sederhana dengan HTML & CSS',
      level: ProjectLevel.pemula,
      duration: '1 Minggu',
      studentCount: '+520 students',
      deadline: '12 Mei 2026',
      language: 'HTML & CSS',
      imageAsset: 'assets/images/api.jpg',
      isEnrolled: false,
      progress: 0.0,
      description:
          'Buat halaman portofolio personal modern yang responsif dan interaktif untuk memamerkan keahlian serta showcase karya Anda. Pelajari semantik HTML5, CSS Flexbox, Grid, dan penataan tema.',
      tools: ['HTML5', 'CSS3', 'Git & GitHub Pages'],
      skills: [
        'Semantic HTML',
        'Responsive Design (Media Queries)',
        'CSS Flexbox & Grid System',
        'Hosting Gratis di GitHub Pages',
      ],
      tasks: [
        'Perancangan Wireframe & Layout Portofolio',
        'Pembuatan Section Hero, About, Projects, & Contact',
        'Styling Modern & Penambahan Micro-Animations',
        'Uji Responsivitas di Mobile & Desktop',
      ],
    ),
    const ProjectModel(
      id: 'proj_3',
      title: 'Aplikasi To-Do List Interaktif Berbasis JavaScript',
      level: ProjectLevel.pemula,
      duration: '2 Minggu',
      studentCount: '+640 students',
      deadline: '18 Mei 2026',
      language: 'JavaScript',
      imageAsset: null,
      isEnrolled: false,
      progress: 0.0,
      description:
          'Membangun aplikasi manajemen catatan dan tugas harian dengan fitur create, read, update, dan delete (CRUD) serta penyimpanan data browser menggunakan LocalStorage.',
      tools: ['JavaScript ES6+', 'HTML5', 'LocalStorage API'],
      skills: [
        'DOM Manipulation',
        'Event Handling',
        'Browser LocalStorage',
        'Filtering & State Management Dasar',
      ],
      tasks: [
        'Membuat UI Form Input & List Container',
        'Mengimplementasikan Logika Tambah & Hapus Tugas',
        'Fitur Tandai Selesai (Toggle Checkmark)',
        'Menyimpan Data Tugas ke LocalStorage',
      ],
    ),

    // Menengah
    const ProjectModel(
      id: 'proj_4',
      title: 'Sistem Manajemen Inventaris dengan Flutter & SQLite',
      level: ProjectLevel.menengah,
      duration: '3 Minggu',
      studentCount: '+430 students',
      deadline: '25 Mei 2026',
      language: 'Flutter',
      imageAsset: 'assets/images/api.jpg',
      isEnrolled: false,
      progress: 0.0,
      description:
          'Membangun aplikasi mobile pencatatan stok barang toko ritel dengan integrasi database SQLite offline-first, pelacakan barcode, dan laporan ekspor terstruktur.',
      tools: ['Flutter', 'Dart', 'SQLite (sqflite)', 'Provider'],
      skills: [
        'State Management Provider',
        'Local SQLite Database Integration',
        'CRUD Operations & Filtering',
        'Data Exporting & Form Validations',
      ],
      tasks: [
        'Perancangan Schema Database Barang & Kategori',
        'Integrasi sqflite Repository Pattern',
        'Halaman Form Tambah & Edit Produk',
        'Laporan Stok Rendah & Ringkasan Nilai Barang',
      ],
    ),
    const ProjectModel(
      id: 'proj_5',
      title: 'RESTful API E-Commerce dengan Node.js & Express',
      level: ProjectLevel.menengah,
      duration: '3 Minggu',
      studentCount: '+390 students',
      deadline: '30 Mei 2026',
      language: 'Node.js',
      imageAsset: null,
      isEnrolled: false,
      progress: 0.0,
      description:
          'Mengembangkan arsitektur backend REST API komprehensif lengkap dengan autentikasi JWT, validasi skema request, simulator pembayaran, dan relasi database.',
      tools: ['Node.js', 'Express.js', 'JWT', 'PostgreSQL / Prisma'],
      skills: [
        'RESTful API Architecture',
        'JWT Authentication & Middleware',
        'Database Relational Modelling',
        'Unit Testing dengan Jest & Supertest',
      ],
      tasks: [
        'Setup Express Server & Database ORM',
        'Endpoint Autentikasi Pengguna & Role Based Access',
        'Endpoint Katalog Produk & Pencarian',
        'Fitur Keranjang Belanja & Checkout Order',
      ],
    ),
    const ProjectModel(
      id: 'proj_6',
      title: 'Dashboard Analytics Realtime dengan React & Chart.js',
      level: ProjectLevel.menengah,
      duration: '2 Minggu',
      studentCount: '+310 students',
      deadline: '2 Juni 2026',
      language: 'React',
      imageAsset: null,
      isEnrolled: false,
      progress: 0.0,
      description:
          'Membuat dashboard visualisasi analitik bisnis interaktif dengan grafik real-time, filter rentang tanggal dinamis, dan kartu KPI performa yang responsif.',
      tools: ['React.js', 'Chart.js', 'Tailwind CSS', 'Axios'],
      skills: [
        'React Hooks & State Management',
        'Data Visualization dengan Chart.js',
        'API Data Fetching & Caching',
        'Responsive Data Grid & Metric Cards',
      ],
      tasks: [
        'Layout Grid Sidebar & Header Dashboard',
        'Integrasi Komponen Grafik Garis & Batang',
        'Fitur Filter Rentang Waktu (Harian, Mingguan, Bulanan)',
        'Ringkasan KPI Card & Loading Skeleton',
      ],
    ),

    // Mahir
    const ProjectModel(
      id: 'proj_7',
      title: 'Aplikasi Realtime Chat dengan WebSocket & Flutter',
      level: ProjectLevel.mahir,
      duration: '4 Minggu',
      studentCount: '+280 students',
      deadline: '15 Juni 2026',
      language: 'Flutter',
      imageAsset: 'assets/images/jomok.jpg',
      isEnrolled: false,
      progress: 0.0,
      description:
          'Mengimplementasikan fitur chatting end-to-end dengan status online realtime, push notification, enkripsi pesan, dan sharing berkas media skala produksi.',
      tools: ['Flutter', 'WebSocket', 'Node.js Socket.io', 'Firebase FCM'],
      skills: [
        'Bi-directional WebSocket Communication',
        'Background Message Handling',
        'Local Cache & Offline Persistence',
        'Media Attachment Compression',
      ],
      tasks: [
        'Setup WebSocket Server & Room Management',
        'Stream Message Listener di Sisi Klien Flutter',
        'Status Pesan (Terkirim, Terbaca, Mengetik...)',
        'Integrasi Notifikasi Latar Belakang FCM',
      ],
    ),
    const ProjectModel(
      id: 'proj_8',
      title: 'AI Voice Assistant Integrasi Gemini API',
      level: ProjectLevel.mahir,
      duration: '4 Minggu',
      studentCount: '+190 students',
      deadline: '22 Juni 2026',
      language: 'Python',
      imageAsset: null,
      isEnrolled: false,
      progress: 0.0,
      description:
          'Membangun asisten pintar pemroses suara dengan Speech-to-Text dan Text-to-Speech yang terhubung ke Gemini API untuk percakapan kontekstual interaktif.',
      tools: ['Python', 'Google Gemini API', 'Whisper STT', 'FastAPI'],
      skills: [
        'Generative AI Prompt Engineering',
        'Speech Recognition & Audio Synthesis',
        'Asynchronous Task Processing',
        'REST & WebSocket Streaming Response',
      ],
      tasks: [
        'Integrasi SDK Gemini 1.5 Pro / Flash',
        'Setup Audio Recording & Noise Reduction',
        'Transkripsi Suara ke Teks (STT)',
        'Sintesis Jawaban AI Menjadi Suara Manusia (TTS)',
      ],
    ),
  ];
}
