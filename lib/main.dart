import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

const Color brand = Color(0xFF087F73);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const KaamWalaApp());
}

class KaamWalaApp extends StatelessWidget {
  const KaamWalaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kaam Wala',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: brand,
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ---------------- HOME SCREEN ----------------

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;

  final List<String> categories = [
    'Painter',
    'Electrician',
    'Plumber',
    'Carpenter',
    'Rajmistri',
    'Mechanic',
    'Cleaner',
    'Labour',
    'AC Repair',
    'Glass Work',
    'Welder',
    'All Workers',
  ];

  final List<IconData> icons = [
    Icons.format_paint,
    Icons.electrical_services,
    Icons.plumbing,
    Icons.handyman,
    Icons.construction,
    Icons.build,
    Icons.cleaning_services,
    Icons.engineering,
    Icons.ac_unit,
    Icons.window,
    Icons.hardware,
    Icons.people,
  ];

  final List<Map<String, String>> workers = [
    {'name': 'Raju Das', 'job': 'Electrician'},
    {'name': 'Amit Ali', 'job': 'Plumber'},
    {'name': 'Bikash Das', 'job': 'Painter'},
    {'name': 'Sanjay Nath', 'job': 'Carpenter'},
    {'name': 'Rahul Sharma', 'job': 'AC Repair'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kaam Wala',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Admin Login',
            icon: const Icon(Icons.admin_panel_settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AdminLoginScreen(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Login',
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const UserLoginScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: selectedTab == 0
          ? HomeContent(
              categories: categories,
              icons: icons,
              workers: workers,
            )
          : selectedTab == 1
              ? const MyBookingsScreen()
              : const ProfileScreen(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          setState(() => selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.book_online),
            label: 'My Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ---------------- HOME CONTENT ----------------

class HomeContent extends StatelessWidget {
  final List<String> categories;
  final List<IconData> icons;
  final List<Map<String, String>> workers;

  const HomeContent({
    super.key,
    required this.categories,
    required this.icons,
    required this.workers,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [brand, Color(0xFF16A085)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Find Trusted Workers',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Ghar ke har kaam ke liye worker yahan paayein.',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Worker Categories',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.95,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CategoryScreen(
                      category: categories[index],
                      workers: workers,
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.teal.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icons[index], size: 32, color: brand),
                    const SizedBox(height: 8),
                    Text(
                      categories[index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 24),
        const Text(
          'Nearby Workers',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...workers.map(
          (worker) => WorkerCard(worker: worker),
        ),
      ],
    );
  }
}

// ---------------- CATEGORY SCREEN ----------------

class CategoryScreen extends StatelessWidget {
  final String category;
  final List<Map<String, String>> workers;

  const CategoryScreen({
    super.key,
    required this.category,
    required this.workers,
  });

  @override
  Widget build(BuildContext context) {
    final filtered = category == 'All Workers'
        ? workers
        : workers.where((w) => w['job'] == category).toList();

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: filtered.isEmpty
          ? const Center(child: Text('Abhi koi worker available nahi hai.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: filtered
                  .map((worker) => WorkerCard(worker: worker))
                  .toList(),
            ),
    );
  }
}

// ---------------- WORKER CARD ----------------

class WorkerCard extends StatelessWidget {
  final Map<String, String> worker;

  const WorkerCard({super.key, required this.worker});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: brand,
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: Text(
          worker['name'] ?? '',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(worker['job'] ?? ''),
        trailing: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: brand),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookingFormScreen(
                  workerName: worker['name'] ?? '',
                  job: worker['job'] ?? '',
                ),
              ),
            );
          },
          child: const Text('Book'),
        ),
      ),
    );
  }
}

// ---------------- BOOKING FORM ----------------

class BookingFormScreen extends StatefulWidget {
  final String workerName;
  final String job;

  const BookingFormScreen({
    super.key,
    required this.workerName,
    required this.job,
  });

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  void submitBooking() {
    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Saari details bhariye.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Booking request submit ho gayi.'),
      ),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Worker')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Worker: ${widget.workerName}'),
          Text('Work: ${widget.job}'),
          const SizedBox(height: 20),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Your Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Mobile Number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: addressController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Your Address',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: brand),
            onPressed: submitBooking,
            child: const Text('Submit Booking'),
          ),
        ],
      ),
    );
  }
}

// ---------------- MY BOOKINGS ----------------

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Your bookings will appear here.',
        style: TextStyle(fontSize: 17),
      ),
    );
  }
}

// ---------------- PROFILE ----------------

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.account_circle, size: 80, color: brand),
          const SizedBox(height: 12),
          Text(user?.phoneNumber ?? 'Guest User'),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logged out.')),
                );
              }
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

// ---------------- CUSTOMER / WORKER LOGIN ----------------

class UserLoginScreen extends StatefulWidget {
  const UserLoginScreen({super.key});

  @override
  State<UserLoginScreen> createState() => _UserLoginScreenState();
}

class _UserLoginScreenState extends State<UserLoginScreen> {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();

  bool isLoading = false;
  bool otpSent = false;
  String verificationId = '';

  Future<void> sendOTP() async {
    final phone = phoneController.text.trim();

    if (phone.length != 10) {
      showMessage('10 digit mobile number enter karein.');
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: '+91$phone',
        verificationCompleted: (credential) async {
          await FirebaseAuth.instance.signInWithCredential(credential);
          if (mounted) Navigator.pop(context);
        },
        verificationFailed: (error) {
          showMessage(error.message ?? 'OTP send nahi hua.');
        },
        codeSent: (id, resendToken) {
          setState(() {
            verificationId = id;
            otpSent = true;
          });
          showMessage('OTP send ho gaya.');
        },
        codeAutoRetrievalTimeout: (id) {
          verificationId = id;
        },
      );
    } catch (e) {
      showMessage('Error: $e');
    }

    if (mounted) setState(() => isLoading = false);
  }

  Future<void> verifyOTP() async {
    if (otpController.text.trim().length != 6) {
      showMessage('6 digit OTP enter karein.');
      return;
    }

    setState(() => isLoading = true);

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otpController.text.trim(),
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      if (mounted) Navigator.pop(context);
    } catch (e) {
      showMessage('OTP verification failed.');
    }

    if (mounted) setState(() => isLoading = false);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer / Worker Login')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.people_alt, size: 70, color: brand),
          const SizedBox(height: 20),
          const Text(
            'Login with Mobile OTP',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 25),
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            decoration: const InputDecoration(
              labelText: 'Mobile Number',
              prefixText: '+91 ',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          if (!otpSent)
            FilledButton(
              onPressed: isLoading ? null : sendOTP,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Send OTP'),
            ),
          if (otpSent) ...[
            TextField(
              controller: otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'Enter OTP',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: isLoading ? null : verifyOTP,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Verify OTP'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  otpSent = false;
                  otpController.clear();
                });
              },
              child: const Text('Change Mobile Number'),
            ),
          ],
          const SizedBox(height: 20),
          const Text(
            'Admin Login alag hai. Admin ke liye Home screen par Admin icon use karein.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ---------------- SEPARATE ADMIN LOGIN ----------------

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;

  Future<void> adminLogin() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showMessage('Email aur password enter karein.');
      return;
    }

    setState(() => isLoading = true);

    try {
      final result = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final tokenResult = await result.user!.getIdTokenResult(true);
      final isAdmin = tokenResult.claims?['admin'] == true;

      if (!isAdmin) {
        await FirebaseAuth.instance.signOut();
        showMessage('Is account ko Admin access nahi mila hai.');
      } else {
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const AdminDashboardScreen(),
            ),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      showMessage(e.message ?? 'Admin login failed.');
    } catch (e) {
      showMessage('Login error: $e');
    }

    if (mounted) setState(() => isLoading = false);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Login')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const SizedBox(height: 25),
          const Icon(
            Icons.admin_panel_settings,
            size: 85,
            color: brand,
          ),
          const SizedBox(height: 15),
          const Text(
            'Kaam Wala Admin Panel',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Admin Email',
              prefixIcon: Icon(Icons.email_outlined),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: passwordController,
            obscureText: obscurePassword,
            decoration: InputDecoration(
              labelText: 'Admin Password',
              prefixIcon: const Icon(Icons.lock_outline),
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() => obscurePassword = !obscurePassword);
                },
              ),
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 50,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: brand),
              onPressed: isLoading ? null : adminLogin,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Admin Login'),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Only authorized administrators can access this panel.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// ---------------- ADMIN DASHBOARD ----------------

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ['Total Customers', Icons.people],
      ['Total Workers', Icons.engineering],
      ['All Bookings', Icons.book_online],
      ['Approve / Reject Workers', Icons.verified_user],
      ['Manage Categories', Icons.category],
      ['Manage Customers', Icons.person],
      ['Manage Workers', Icons.groups],
      ['Payment Details', Icons.payment],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.15,
        ),
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${items[index][0]} feature coming soon.'),
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    items[index][1] as IconData,
                    size: 36,
                    color: brand,
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      items[index][0] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
