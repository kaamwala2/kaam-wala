import 'package:flutter/material.dart';

void main() => runApp(const KaamWalaApp());

const brand = Color(0xFF087F73);

class KaamWalaApp extends StatelessWidget {
  const KaamWalaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kaam Wala',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        scaffoldBackgroundColor: const Color(0xFFF5F7F7),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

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
  WorkCategory('🔧', 'Mechanic'),
  WorkCategory('🧹', 'Cleaner'),
  WorkCategory('🏗️', 'Labour'),
  WorkCategory('❄️', 'AC Repair'),
  WorkCategory('🪟', 'Glass Work'),
  WorkCategory('🔩', 'Welder'),
  WorkCategory('👷', 'All Workers'),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedRole = 'Worker';
  final phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: brand,
        foregroundColor: Colors.white,
        title: const Text(
          '🛠️ Kaam Wala',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => openLogin(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [brand, Color(0xFF159F8E)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Find trusted workers near you',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Painter, Electrician, Plumber aur bahut kuch.',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search worker or work...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 22),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'काम की कैटेगरी',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text('12 categories'),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.90,
            ),
            itemBuilder: (context, index) {
              final item = categories[index];
              return InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => openRegistration(item.name),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(item.icon, style: const TextStyle(fontSize: 32)),
                      const SizedBox(height: 8),
                      Text(
                        item.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 55,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: brand),
              onPressed: () => openLogin(),
              child: const Text('Register as Worker'),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.work_outline), label: 'Jobs'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
        onDestinationSelected: (index) {
          if (index != 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('This feature will be added next!')),
            );
          }
        },
      ),
    );
  }

  void openLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void openRegistration(String work) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RegistrationScreen(initialWork: work)),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String role = 'Worker';
  final phone = TextEditingController();

  @override
  void dispose() {
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login / Register')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.handyman, size: 60, color: brand),
            const SizedBox(height: 15),
            const Text(
              'Welcome to Kaam Wala',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text('Choose account type'),
            Wrap(
              spacing: 8,
              children: ['Customer', 'Worker', 'Admin'].map((r) {
                return ChoiceChip(
                  label: Text(r),
                  selected: role == r,
                  onSelected: (_) => setState(() => role = r),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              decoration: const InputDecoration(
                labelText: 'Mobile number',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: () {
                  if (phone.text.length != 10) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Enter a valid 10-digit mobile number'),
                      ),
                    );
                    return;
                  }

                  if (role == 'Worker') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegistrationScreen(),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('This account feature will be added next.'),
                      ),
                    );
                  }
                },
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RegistrationScreen extends StatefulWidget {
  final String? initialWork;

  const RegistrationScreen({super.key, this.initialWork});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final phone = TextEditingController();
  final city = TextEditingController();
  final address = TextEditingController();
  final experience = TextEditingController();
  final wage = TextEditingController();

  String? work;

  @override
  void initState() {
    super.initState();
    work = widget.initialWork;
  }

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    city.dispose();
    address.dispose();
    experience.dispose();
    wage.dispose();
    super.dispose();
  }

  Widget field(
    String label,
    TextEditingController controller, {
    TextInputType type = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Worker Registration')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Icon(Icons.engineering, size: 60, color: brand),
            const Text(
              'Register as a Worker',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 22),
            field('Full name', name),
            field(
              'Mobile number',
              phone,
              type: TextInputType.phone,
            ),
            DropdownButtonFormField<String>(
              value: work,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: 'Select work category',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: categories
                  .where((c) => c.name != 'All Workers')
                  .map((c) => DropdownMenuItem(
                        value: c.name,
                        child: Text('${c.icon} ${c.name}'),
                      ))
                  .toList(),
              onChanged: (v) => setState(() => work = v),
              validator: (v) => v == null ? 'Select your work' : null,
            ),
            const SizedBox(height: 16),
            field('Village / City', city),
            field('Full address', address, maxLines: 2),
            field(
              'Experience (years)',
              experience,
              type: TextInputType.number,
            ),
            field(
              'Daily wage (₹)',
              wage,
              type: TextInputType.number,
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 55,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: brand),
                onPressed: () {
                  if (!formKey.currentState!.validate()) return;

                  if (phone.text.length != 10) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Enter a 10-digit mobile number'),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Registration successful! Database will be connected next.',
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Register',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
