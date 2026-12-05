import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const Color brand = Color(0xFF087F73);

const List<String> categories = [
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
];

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
          ? HomeContent(icons: icons)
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
  final List<IconData> icons;

  const HomeContent({super.key, required this.icons});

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
        const SizedBox(height: 18),
        SizedBox(
          height: 50,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: brand),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WorkerRegistrationScreen(),
                ),
              );
            },
            icon: const Icon(Icons.engineering),
            label: const Text('Register as Worker'),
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
          itemCount: categories.length + 1,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.95,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final isAll = index == categories.length;
            final title = isAll ? 'All Workers' : categories[index];

            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CategoryScreen(category: title),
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
                    Icon(
                      isAll ? Icons.people : icons[index],
                      size: 32,
                      color: brand,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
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
          'Approved Workers',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const ApprovedWorkersList(),
      ],
    );
  }
}

// ---------------- APPROVED WORKERS ----------------

class ApprovedWorkersList extends StatelessWidget {
  const ApprovedWorkersList({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('workers')
          .where('approvalStatus', isEqualTo: 'Approved')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Text('Workers load nahi ho paaye.');
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = snapshot.data?.docs ?? [];

        if (docs.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Abhi koi approved worker available nahi hai.'),
          );
        }

        return Column(
          children: docs.map((doc) {
            final worker = doc.data();

            return WorkerCard(
              worker: worker,
              workerId: doc.id,
            );
          }).toList(),
        );
      },
    );
  }
}

// ---------------- CATEGORY SCREEN ----------------

class CategoryScreen extends StatelessWidget {
  final String category;

  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    Query<Map<String, dynamic>> query =
        FirebaseFirestore.instance.collection('workers').where(
              'approvalStatus',
              isEqualTo: 'Approved',
            );

    if (category != 'All Workers') {
      query = query.where('work', isEqualTo: category);
    }

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: query.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Data load nahi hua.'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return const Center(
              child: Text('Abhi koi approved worker available nahi hai.'),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: docs.map((doc) {
              return WorkerCard(
                worker: doc.data(),
                workerId: doc.id,
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

// ---------------- WORKER CARD ----------------

class WorkerCard extends StatelessWidget {
  final Map<String, dynamic> worker;
  final String workerId;

  const WorkerCard({
    super.key,
    required this.worker,
    required this.workerId,
  });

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
        subtitle: Text(
          '${worker['work'] ?? ''} • ${worker['city'] ?? ''}',
        ),
        trailing: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: brand),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookingFormScreen(
                  workerId: workerId,
                  workerName: worker['name'] ?? '',
                  job: worker['work'] ?? '',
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

// ---------------- WORKER REGISTRATION ----------------

class WorkerRegistrationScreen extends StatefulWidget {
  const WorkerRegistrationScreen({super.key});

  @override
  State<WorkerRegistrationScreen> createState() =>
      _WorkerRegistrationScreenState();
}

class _WorkerRegistrationScreenState
    extends State<WorkerRegistrationScreen> {
  final nameController = TextEditingController();
  final experienceController = TextEditingController();
  final wageController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();

  String? selectedCategory;
  bool isLoading = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> submitProfile() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      showMessage('Pehle mobile OTP se login karein.');
      return;
    }

    if (nameController.text.trim().isEmpty ||
        selectedCategory == null ||
        experienceController.text.trim().isEmpty ||
        wageController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty ||
        cityController.text.trim().isEmpty) {
      showMessage('Saari details bhariye.');
      return;
    }

    final wage = int.tryParse(wageController.text.trim());

    if (wage == null || wage <= 0) {
      showMessage('Valid wage enter karein.');
      return;
    }

    setState(() => isLoading = true);

    try {
      final workerRef =
          FirebaseFirestore.instance.collection('workers').doc(user.uid);

      final existing = await workerRef.get();

      if (existing.exists) {
        showMessage('Aapki worker profile pehle se submit hai.');
      } else {
        await workerRef.set({
          'uid': user.uid,
          'name': nameController.text.trim(),
          'phone': user.phoneNumber ?? '',
          'work': selectedCategory,
          'experience': experienceController.text.trim(),
          'wage': wage,
          'address': addressController.text.trim(),
          'city': cityController.text.trim(),
          'approvalStatus': 'Pending',
          'createdAt': FieldValue.serverTimestamp(),
        });

        showMessage('Profile submit ho gayi. Admin approval ka wait karein.');

        if (mounted) Navigator.pop(context);
      }
    } on FirebaseException catch (e) {
      showMessage('Firestore error: ${e.message}');
    } catch (e) {
      showMessage('Error: $e');
    }

    if (mounted) setState(() => isLoading = false);
  }

  @override
  void dispose() {
    nameController.dispose();
    experienceController.dispose();
    wageController.dispose();
    addressController.dispose();
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Worker Registration')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.engineering, size: 65, color: brand),
          const SizedBox(height: 15),
          const Text(
            'Register Your Worker Profile',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 22),
          if (user == null)
            Card(
              color: Colors.orange.shade50,
              child: const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Worker registration ke liye pehle Mobile OTP se Login karein.',
                ),
              ),
            )
          else
            Text('Mobile: ${user.phoneNumber ?? ''}'),
          const SizedBox(height: 14),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Work Category',
              border: OutlineInputBorder(),
            ),
            items: categories.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(category),
              );
            }).toList(),
            onChanged: (value) {
              setState(() => selectedCategory = value);
            },
          ),
          const SizedBox(height: 14),
          TextField(
            controller: experienceController,
            decoration: const InputDecoration(
              labelText: 'Experience (Example: 2 Years)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: wageController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Daily Wage (₹)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: addressController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Full Address',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: cityController,
            decoration: const InputDecoration(
              labelText: 'City',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 50,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: brand),
              onPressed: isLoading ? null : submitProfile,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Submit for Approval'),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- BOOKING FORM ----------------

class BookingFormScreen extends StatefulWidget {
  final String workerId;
  final String workerName;
  final String job;

  const BookingFormScreen({
    super.key,
    required this.workerId,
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
        content: Text('Booking form ready hai. Booking saving abhi connect nahi hai.'),
      ),
    );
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

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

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
          if (!mounted) return;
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
    } on FirebaseAuthException catch (e) {
      showMessage(e.message ?? 'OTP verification failed.');
    }

    if (mounted) setState(() => isLoading = false);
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
        ],
      ),
    );
  }
}

// ---------------- ADMIN LOGIN ----------------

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

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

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
      } else if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const AdminDashboardScreen(),
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      showMessage(e.message ?? 'Admin login failed.');
    } catch (e) {
      showMessage('Login error: $e');
    }

    if (mounted) setState(() => isLoading = false);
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
              if (context.mounted) Navigator.pop(context);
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
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                if (index == 3) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WorkerApprovalScreen(),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${items[index][0]} feature coming soon.'),
                    ),
                  );
                }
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

// ---------------- WORKER APPROVAL SCREEN ----------------

class WorkerApprovalScreen extends StatelessWidget {
  const WorkerApprovalScreen({super.key});

  Future<void> updateStatus(
    BuildContext context,
    String workerId,
    String status,
  ) async {
    try {
      await FirebaseFirestore.instance
          .collection('workers')
          .doc(workerId)
          .update({'approvalStatus': status});

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Worker status: $status')),
      );
    } on FirebaseException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.message}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Worker Approval')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('workers')
            .where('approvalStatus', isEqualTo: 'Pending')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Requests load nahi hui.'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return const Center(child: Text('Koi Pending Worker nahi hai.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final worker = doc.data();

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        worker['name'] ?? '',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Work: ${worker['work'] ?? ''}'),
                      Text('Phone: ${worker['phone'] ?? ''}'),
                      Text('City: ${worker['city'] ?? ''}'),
                      Text('Experience: ${worker['experience'] ?? ''}'),
                      Text('Daily Wage: ₹${worker['wage'] ?? ''}'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: brand,
                              ),
                              onPressed: () => updateStatus(
                                context,
                                doc.id,
                                'Approved',
                              ),
                              child: const Text('Approve'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => updateStatus(
                                context,
                                doc.id,
                                'Rejected',
                              ),
                              child: const Text('Reject'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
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
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
