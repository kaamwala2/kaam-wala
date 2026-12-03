import 'package:flutter/material.dart';

void main() => runApp(const KaamWalaApp());

const brand = Color(0xFF087F73);

class KaamWalaApp extends StatelessWidget {
  const KaamWalaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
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

class WorkCategory {
  final String icon;
  final String name;
  const WorkCategory(this.icon, this.name);
}

const categories = <WorkCategory>[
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

class Worker {
  final String name;
  final String work;
  final String area;
  final String experience;
  final String rate;

  const Worker(this.name, this.work, this.area, this.experience, this.rate);
}

const demoWorkers = <Worker>[
  Worker('Raju Das', 'Electrician', 'Guwahati', '5 years experience', 'Visit charge from ₹199'),
  Worker('Amit Ali', 'Plumber', 'Dispur', '4 years experience', 'Visit charge from ₹199'),
  Worker('Bikash Das', 'Painter', 'Six Mile', '7 years experience', 'Visit charge from ₹299'),
  Worker('Sanjay Nath', 'Carpenter', 'Beltola', '6 years experience', 'Visit charge from ₹249'),
  Worker('Rahul Sharma', 'AC Repair', 'Guwahati', '3 years experience', 'Visit charge from ₹249'),
];

class Booking {
  final String worker;
  final String work;
  final String customer;
  final String phone;
  final String address;
  final String date;
  final String details;
  String status;

  Booking({
    required this.worker,
    required this.work,
    required this.customer,
    required this.phone,
    required this.address,
    required this.date,
    required this.details,
    this.status = 'Request sent',
  });
}

final List<Booking> demoBookings = [];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void openWorkers(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WorkerListScreen(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: brand,
        foregroundColor: Colors.white,
        title: const Row(children: [
          Icon(Icons.handyman_rounded, size: 27),
          SizedBox(width: 9),
          Text('Kaam Wala', style: TextStyle(fontWeight: FontWeight.bold)),
        ]),
        actions: [
          IconButton(
            tooltip: 'Login / Register',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            ),
            icon: const Icon(Icons.account_circle_outlined, size: 28),
          ),
        ],
      ),
      body: tab == 0
          ? ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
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
                      SizedBox(height: 6),
                      Text(
                        'Book a worker for your home or business.',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: searchController,
                  onSubmitted: (value) => openWorkers(
                    value.trim().isEmpty ? 'All Workers' : value.trim(),
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search worker or work...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'काम की कैटेगरी',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                    childAspectRatio: 1.04,
                  ),
                  itemBuilder: (context, index) {
                    final item = categories[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => openWorkers(item.name),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFE5ECEB)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(item.icon, style: const TextStyle(fontSize: 29)),
                            const SizedBox(height: 7),
                            Text(
                              item.name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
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
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ...demoWorkers.take(2).map(
                  (w) => WorkerCard(
                    worker: w,
                    onBook: () => openBooking(context, w),
                  ),
                ),
              ],
            )
          : tab == 1
              ? const BookingListScreen()
              : const ProfileScreen(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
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

class WorkerListScreen extends StatelessWidget {
  final String category;

  const WorkerListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final list = category == 'All Workers'
        ? demoWorkers
        : demoWorkers
            .where(
              (w) =>
                  w.work.toLowerCase().contains(category.toLowerCase()) ||
                  category.toLowerCase().contains(w.work.toLowerCase()),
            )
            .toList();

    return Scaffold(
      appBar: AppBar(title: Text('$category Workers')),
      body: list.isEmpty
          ? const Center(
              child: Text(
                'Abhi is category mein demo worker available nahi hai.',
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: list
                  .map(
                    (w) => WorkerCard(
                      worker: w,
                      onBook: () => openBooking(context, w),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}

class WorkerCard extends StatelessWidget {
  final Worker worker;
  final VoidCallback onBook;

  const WorkerCard({
    super.key,
    required this.worker,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) => Card(
        color: Colors.white,
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(color: Color(0xFFE5ECEB)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundColor: Color(0xFFE3F3F0),
                child: Icon(Icons.person, color: brand, size: 29),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      worker.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      worker.work,
                      style: const TextStyle(
                        color: brand,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${worker.area} • ${worker.experience}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(worker.rate, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: brand),
                onPressed: onBook,
                child: const Text('Book'),
              ),
            ],
          ),
        ),
      );
}

void openBooking(BuildContext context, Worker worker) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BookingFormScreen(worker: worker),
    ),
  );
}

class BookingFormScreen extends StatefulWidget {
  final Worker worker;

  const BookingFormScreen({super.key, required this.worker});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final name = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();
  final date = TextEditingController();
  final details = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    address.dispose();
    date.dispose();
    details.dispose();
    super.dispose();
  }

  void submit() {
    if (name.text.trim().isEmpty ||
        phone.text.trim().length != 10 ||
        address.text.trim().isEmpty ||
        date.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Name, 10-digit mobile, address aur date bhariye.'),
        ),
      );
      return;
    }

    demoBookings.insert(
      0,
      Booking(
        worker: widget.worker.name,
        work: widget.worker.work,
        customer: name.text.trim(),
        phone: phone.text.trim(),
        address: address.text.trim(),
        date: date.text.trim(),
        details: details.text.trim(),
      ),
    );

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Booking request created'),
        content: const Text(
          'Demo request save ho gayi. Abhi worker ko real notification nahi jayega.',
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

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Book a Worker')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Card(
              color: Colors.white,
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.handyman)),
                title: Text(widget.worker.name),
                subtitle: Text('${widget.worker.work} • ${widget.worker.area}'),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Booking details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _input(name, 'Your name', Icons.person),
            _input(phone, '10-digit mobile number', Icons.phone, phone: true),
            _input(address, 'Full work address', Icons.location_on),
            _input(date, 'Preferred date (e.g. 15 Dec 2026)', Icons.calendar_month),
            _input(details, 'Work details (optional)', Icons.notes, lines: 3),
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: brand),
                onPressed: submit,
                child: const Text('Send Booking Request'),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Demo only: booking abhi isi phone ki memory mein rahegi. Online server/payment abhi connect nahi hai.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      );
}

Widget _input(
  TextEditingController controller,
  String label,
  IconData icon, {
  bool phone = false,
  int lines = 1,
}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: TextField(
        controller: controller,
        keyboardType: phone ? TextInputType.phone : TextInputType.text,
        maxLength: phone ? 10 : null,
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );

class BookingListScreen extends StatelessWidget {
  const BookingListScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('My Bookings')),
        body: demoBookings.isEmpty
            ? const Center(
                child: Text(
                  'Abhi koi booking nahi hai.\nHome se worker select karke Book karein.',
                  textAlign: TextAlign.center,
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: demoBookings.length,
                itemBuilder: (context, i) {
                  final b = demoBookings[i];
                  return Card(
                    color: Colors.white,
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.work_outline),
                      ),
                      title: Text('${b.work} • ${b.worker}'),
                      subtitle: Text(
                        '${b.date}\n${b.address}\nStatus: ${b.status}',
                      ),
                      isThreeLine: true,
                    ),
                  );
                },
              ),
      );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 38,
                  child: Icon(Icons.person, size: 42),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Welcome to Kaam Wala',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Customer aur Worker account registration next stage mein connect hoga.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 14),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: brand),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                  ),
                  child: const Text('Login / Register'),
                ),
              ],
            ),
          ),
        ),
      );

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String selectedRole = 'Customer';
  final phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Login / Register')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            const Icon(Icons.handyman_rounded, size: 58, color: brand),
            const SizedB
