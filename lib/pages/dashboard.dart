import 'package:material_ui/material_ui.dart';
import 'package:classwork_app/pages/arithmetic_page.dart';
import 'package:classwork_app/pages/area_of_circle.dart';
import 'package:classwork_app/pages/simple_interest.dart';
import 'package:classwork_app/pages/student_details_page.dart';

class Classwork3Dashboard extends StatelessWidget {
  const Classwork3Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F0E8),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Color(0xFF394B59),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Choose an option below',
              style: TextStyle(fontSize: 16, color: Color(0xFF77736B)),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildDashboardCard(
                    context,
                    title: 'Arithmetic',
                    subtitle: 'Add, subtract, multiply and divide',
                    icon: Icons.exposure,
                    colors: [Color(0xFF7FA7A0), Color(0xFF5D8982)],
                    page: const ArithmeticPage(),
                  ),
                  const SizedBox(height: 18),
                  _buildDashboardCard(
                    context,
                    title: 'Area of Circle',
                    subtitle: 'Calculate a circle’s area',
                    icon: Icons.donut_large,
                    colors: [Color(0xFFE5B66B), Color(0xFFC99147)],
                    page: const AreaOfCirclePage(),
                  ),
                  const SizedBox(height: 18),
                  _buildDashboardCard(
                    context,
                    title: 'Simple Interest',
                    subtitle: 'Calculate simple interest',
                    icon: Icons.account_balance_wallet_outlined,
                    colors: [Color(0xFF8799B0), Color(0xFF647992)],
                    page: const SimpleInterestPage(),
                  ),
                  const SizedBox(height: 18),
                  _buildDashboardCard(
                    context,
                    title: 'Student Details',
                    subtitle: 'View and manage student details',
                    icon: Icons.school_outlined,
                    colors: [Color(0xFFCC8C86), Color(0xFFAF6D68)],
                    page: const StudentDetailsPage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> colors,
    required Widget page,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, size: 32, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}
