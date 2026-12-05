import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const KaamWalaApp());
}

const brand = Color(0xFF087F73);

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
        scaffoldBackgroundColor: const Color(0xFFF6F8F8),
      ),
      home: const HomeScreen(),
    );
  }
}

// ---------------- CATEGORIES ----------------

class WorkCategory {
  final String icon;
  final String name;

  const WorkCategory(this.icon, this.name);
}

const categories = [
  WorkCategory('🎨', 'Painter'),
  WorkCategory('⚡', 'Electrician'),
  WorkCategory('🚰', 'Plumber'),
  WorkCategory('🪚', 'Carpenter'),
  WorkCategory('🧱', 'Rajmistri'),
  WorkCategory('🛠️', 'Mechanic'),
  WorkCategory('🧹', 'Cleaner'),
  WorkCategory('🏗️', 'Labour'),
  WorkCategory('❄️', 'AC Repair'),
  WorkCategory('🪟', 'Glass Work'),
  WorkCategory('🧑‍🏭', 'Welder'),
  WorkCategory('📋', 'All Workers'),
];

// ---------------- WORKERS ----------------

class Worker {
  final String name;
  final String work;
  final String city;
  final String experience;
  final String rate;

  const Worker(
    this.name,
    this.work,
    this.city,
    this.experience,
    this.rate,
  );
}

const workers = [
  Worker('Raju Das', 'Electrician', 'Guwahati', '5 years', '₹199'),
  Worker('Amit Ali', 'Plumber', 'Dispur', '4 years', '₹199'),
  Worker('Bikash Das', 'Painter', 'Six Mile', '7 years', '₹299'),
  Worker('Sanjay Nath', 'Carpenter', 'Beltola', '6 years', '₹249'),
  Worker('Rahul Sharma', 'AC Repair', 'Guwahati', '3 years', '₹249'),
];

// ---------------- BOOKINGS ----------------

class Booking {
  final String worker;
  final String work;
  final String customer;
  final String phone;
  final String address;
  final String date;

  Booking({
    required this.worker,
    required this.work,
    required this.customer,
    required this.phone,
    required this.address,
    required this.date,
  });
}

final List<Booking> bookings = [];

// ---------------- HOME SCREEN ----------------

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: brand,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.handyman),
            SizedBox(width: 10),
            Text(
              'Kaam Wala',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
              );
            },
            icon: const Icon(Icons.account_circle),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedTab,
        children: const [
          HomeContent(),
          BookingListScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          setState(() => selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.work_outline),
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
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [brand, Color(0xFF13A18F)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Find trusted workers near you',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Book a worker for your home or business.',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'काम की कैटेगरी',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];

            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        WorkerListScreen(category: category.name),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE5ECEB)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      category.icon,
                      style: const TextStyle(fontSize: 29),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 22),
        const Text(
          'Nearby Workers',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...workers.take(2).map(
          (worker) => WorkerCard(worker: worker),
        ),
      ],
    );
  }
}

// ---------------- WORKER LIST ----------------

class WorkerListScreen extends StatelessWidget {
  final String category;

  const WorkerListScreen({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final list = category == 'All Workers'
        ? workers
        : workers
            .where((w) => w.work.toLowerCase() == category.toLowerCase())
            .toList();

    return Scaffold(
      appBar: AppBar(title: Text('$category Workers')),
      body: list.isEmpty
          ? const Center(
              child: Text('Abhi koi demo worker available nahi hai.'),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: list.map((w) => WorkerCard(worker: w)).toList(),
            ),
    );
  }
}

// ---------------- WORKER CARD ----------------

class WorkerCard extends StatelessWidget {
  final Worker worker;

  const WorkerCard({
    super.key,
    required this.worker,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFE3F3F0),
          child: Icon(Icons.person, color: brand),
        ),
        title: Text(
          worker.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${worker.work}\n${worker.city} • ${worker.experience}\nVisit charge: ${worker.rate}',
        ),
        isThreeLine: true,
        trailing: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: brand),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookingFormScreen(worker: worker),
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
  final Worker worker;

  const BookingFormScreen({
    super.key,
    required this.worker,
  });

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final name = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();
  final date = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    address.dispose();
    date.dispose();
    super.dispose();
  }

  void submitBooking() {
    if (name.text.trim().isEmpty ||
        phone.text.trim().length != 10 ||
        address.text.trim().isEmpty ||
        date.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sabhi details sahi se bhariye.'),
        ),
      );
      return;
    }

    bookings.insert(
      0,
      Booking(
        worker: widget.worker.name,
        work: widget.worker.work,
        customer: name.text.trim(),
        phone: phone.text.trim(),
        address: address.text.trim(),
        date: date.text.trim(),
      ),
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Booking Created'),
        content: const Text(
          'Demo booking save ho gayi. Abhi online worker ko notification nahi jayega.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget input(
    TextEditingController controller,
    String label, {
    bool isPhone = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
        maxLength: isPhone ? 10 : null,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book a Worker')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            '${widget.worker.name} • ${widget.worker.work}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          input(name, 'Your name'),
          input(phone, '10-digit mobile number', isPhone: true),
          input(address, 'Full work address'),
          input(date, 'Preferred date'),
          SizedBox(
            height: 50,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: brand),
              onPressed: submitBooking,
              child: const Text('Send Booking Request'),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- BOOKING LIST ----------------

class BookingListScreen extends StatelessWidget {
  const BookingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: bookings.isEmpty
          ? const Center(child: Text('Abhi koi booking nahi hai.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: bookings.length,
              itemBuilder: (context, index) {
                final b = bookings[index];

                return Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.work_outline),
                    ),
                    title: Text('${b.work} • ${b.worker}'),
                    subtitle: Text('${b.date}\n${b.address}'),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}

// ---------------- PROFILE ----------------

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 42),
            ),
            const SizedBox(height: 12),
            const Text(
              'Welcome to Kaam Wala',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: brand),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(),
                  ),
                );
              },
              child: const Text('Login / Register'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- LOGIN SCREEN ----------------

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String selectedRole = 'Customer';

  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  bool otpSent = false;
  bool phoneVerified = false;

  String verificationId = '';
  int? resendToken;

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // SEND OTP

  Future<void> sendOtp({bool resend = false}) async {
    final phone = phoneController.text.trim();

    if (phone.length != 10 || int.tryParse(phone) == null) {
      showMessage('10 digit mobile number sahi se bhariye.');
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: '+91$phone',
        timeout: const Duration(seconds: 60),
        forceResendingToken: resend ? resendToken : null,

        verificationCompleted: (PhoneAuthCredential credential) async {
          await loginWithCredential(credential);
        },

        verificationFailed: (FirebaseAuthException error) {
          if (!mounted) return;

          setState(() => isLoading = false);
          showMessage(error.message ?? 'OTP bhejne mein problem hui.');
        },

        codeSent: (String id, int? token) {
          if (!mounted) return;

          setState(() {
            verificationId = id;
            resendToken = token;
            otpSent = true;
            isLoading = false;
          });

          showMessage('OTP aapke mobile par bhej diya gaya hai.');
        },

        codeAutoRetrievalTimeout: (String id) {
          verificationId = id;
        },
      );
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage(error.message ?? 'Firebase OTP error.');
    } catch (_) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage('Kuch problem hui. Internet check kijiye.');
    }
  }

  // VERIFY OTP

  Future<void> verifyOtp() async {
    final otp = otpController.text.trim();

    if (otp.length != 6 || int.tryParse(otp) == null) {
      showMessage('6 digit OTP sahi se daliye.');
      return;
    }

    if (verificationId.isEmpty) {
      showMessage('Pehle OTP mangwaye.');
      return;
    }

    setState(() => isLoading = true);

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otp,
      );

      await loginWithCredential(credential);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage(error.message ?? 'OTP verify nahi hua.');
    } catch (_) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage('OTP verify karne mein problem hui.');
    }
  }

  // LOGIN WITH PHONE

  Future<void> loginWithCredential(
    PhoneAuthCredential credential,
  ) async {
    try {
      final result = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      if (!mounted || result.user == null) return;

      if (selectedRole == 'Admin') {
        setState(() {
          isLoading = false;
          phoneVerified = true;
        });

        showMessage(
          'Phone OTP verified. Ab Admin email aur password dijiye.',
        );
      } else {
        setState(() => isLoading = false);

        showMessage('Login successful! Welcome to Kaam Wala.');
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage(error.message ?? 'Login nahi ho paya.');
    } catch (_) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage('Login mein problem hui.');
    }
  }

  // ADMIN EMAIL AND PASSWORD LINK

  Future<void> linkAdminEmailPassword() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || !email.contains('@')) {
      showMessage('Valid Admin email daliye.');
      return;
    }

    if (password.length < 6) {
      showMessage('Password kam se kam 6 characters ka hona chahiye.');
      return;
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      showMessage('Pehle phone OTP se login kijiye.');
      return;
    }

    setState(() => isLoading = true);

    try {
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );

      await user.linkWithCredential(credential);
      await user.getIdToken(true);

      final tokenResult = await user.getIdTokenResult(true);
      final isAdmin = tokenResult.claims?['admin'] == true;

      if (!mounted) return;

      setState(() => isLoading = false);

      if (isAdmin) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const AdminDashboardScreen(),
          ),
        );
      } else {
        showMessage(
          'Email aur password same account se link ho gaye. '
          'Admin access abhi authorize nahi hua hai.',
        );
      }
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage(error.message ?? 'Admin account link nahi hua.');
    } catch (_) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage('Kuch problem hui. Dobara try kijiye.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login / Register')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),

          const Icon(
            Icons.handyman,
            size: 60,
            color: brand,
          ),

          const SizedBox(height: 12),

          const Text(
            'Welcome to Kaam Wala',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Choose account type and enter your mobile number.',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 28),

          const Text(
            'I want to continue as',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 10,
            children: ['Customer', 'Worker', 'Admin'].map((role) {
              return ChoiceChip(
                label: Text(role),
                selected: selectedRole == role,
                onSelected: (otpSent || phoneVerified)
                    ? null
                    : (_) {
                        setState(() => selectedRole = role);
                      },
              );
            }).toList(),
          ),

          const SizedBox(height: 25),

          TextField(
            controller: phoneController,
            enabled: !otpSent && !isLoading,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            decoration: InputDecoration(
              labelText: '10 digit mobile number',
              prefixText: '+91 ',
              prefixIcon: const Icon(Icons.phone_android),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          if (!otpSent && !phoneVerified)
            SizedBox(
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: brand,
                ),
                onPressed: isLoading ? null : sendOtp,
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text('Send OTP'),
              ),
            ),

          if (otpSent && !phoneVerified) ...[
            const SizedBox(height: 12),

            TextField(
              controller: otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(
                labelText: 'Enter 6 digit OTP',
                prefixIcon: const Icon(Icons.lock_outline),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: brand,
                ),
                onPressed: isLoading ? null : verifyOtp,
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text('Verify OTP & Login'),
              ),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: isLoading
                  ? null
                  : () {
                      otpController.clear();
                      sendOtp(resend: true);
                    },
              child: const Text('Resend OTP'),
            ),

            TextButton(
              onPressed: isLoading
                  ? null
                  : () {
                      setState(() {
                        otpSent = false;
                        verificationId = '';
                        otpController.clear();
                      });
                    },
              child: const Text('Change Mobile Number'),
            ),
          ],

          if (phoneVerified && selectedRole == 'Admin') ...[
            const SizedBox(height: 20),

            const Text(
              'Admin Verification',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Admin Email',
                prefixIcon: Icon(Icons.email_outlined),
                filled: true,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Admin Password',
                prefixIcon: Icon(Icons.lock_outline),
                filled: true,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: brand,
                ),
                onPressed: isLoading ? null : linkAdminEmailPassword,
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text('Verify Admin Account'),
              ),
            ),
          ],

          const SizedBox(height: 20),

          const Text(
            'OTP verification is powered by Firebase.',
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kaam Wala Admin'),
        backgroundColor: brand,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Admin Dashboard',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
