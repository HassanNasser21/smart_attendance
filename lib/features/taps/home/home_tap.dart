/*
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:smart_attendance/features/auth/data/models/user_model.dart';
import 'package:smart_attendance/features/taps/home/graph_circle.dart';
import 'package:smart_attendance/shared/app_theme.dart';
import 'package:smart_attendance/shared/widgets/custom_num_container.dart';
import 'package:smart_attendance/shared/widgets/custom_tap_container.dart';

class HomeTap extends StatefulWidget {
  final UserModel user;
  final Function(int) onNavigate;
  HomeTap({Key? key, required this.user, required this.onNavigate})
    : super(key: key);

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(height: 10),
            AutoSizeText(
              "Hello, ${widget.user.fullName}! 👋",
              maxLines: 1,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                CustomNumContainer(
                  num: "25",
                  description: "Present",
                  color: AppTheme.green,
                ),

                SizedBox(width: 18),
                CustomNumContainer(
                  num: "7",
                  description: "Absent",
                  color: AppTheme.red,
                ),
              ],
            ),
            SizedBox(height: 10),

            GraphCircle(
              key: ValueKey(DateTime.now().millisecondsSinceEpoch),

              presentTotal: 25,
              absentTotal: 7,
            ),
            SizedBox(height: 10),
            InkWell(
              onTap: () => widget.onNavigate(2),
              child: CustomTapContainer(
                nameTap: "My Lectures",
                iconTap: Icons.menu_book_rounded,
              ),
            ),
            SizedBox(height: 15),
            InkWell(
              onTap: () => widget.onNavigate(1),
              child: CustomTapContainer(
                nameTap: "Scan Qr",
                iconTap: Icons.qr_code_scanner,
              ),
            ),
            SizedBox(height: 15),
            InkWell(
              onTap: () => widget.onNavigate(2),
              child: CustomTapContainer(
                nameTap: "Attendance History",
                iconTap: Icons.history,
              ),
            ),
            SizedBox(height: 15),
            InkWell(
              onTap: () => widget.onNavigate(3),
              child: CustomTapContainer(
                nameTap: "Profile",
                iconTap: Icons.person,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

*/

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:smart_attendance/features/auth/data/models/user_model.dart';
import 'package:smart_attendance/features/taps/home/graph_circle.dart';
import 'package:smart_attendance/shared/app_theme.dart';

class HomeTap extends StatefulWidget {
  final UserModel user;
  final Function(int) onNavigate;

  const HomeTap({super.key, required this.user, required this.onNavigate});

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  @override
  Widget build(BuildContext context) {
    const double presentCount = 25;
    const double absentCount = 7;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),

            _buildAttendanceCard(context, presentCount, absentCount),

            const SizedBox(height: 20),

            _buildQuickActions(),

            const SizedBox(height: 20),

            _buildUpcomingLecture(),

            const SizedBox(height: 20),

            _buildRecentActivity(),

            const SizedBox(height: 20),

            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: AppTheme.primaryColor,
          child: const Icon(Icons.person, color: Colors.white, size: 28),
        ),
        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoSizeText(
                "Hello, ${widget.user.fullName}! 👋",
                maxLines: 1,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                "Welcome back",
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAttendanceCard(
    BuildContext context,
    double presentCount,
    double absentCount,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            color: Colors.black.withOpacity(.06),
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Attendance Overview",
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          GraphCircle(presentTotal: presentCount, absentTotal: absentCount),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildInfoBox(
                  title: "Present",
                  value: presentCount.toInt().toString(),
                  color: AppTheme.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoBox(
                  title: "Absent",
                  value: absentCount.toInt().toString(),
                  color: AppTheme.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBox({
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: color.withOpacity(.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(title),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Quick Actions",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                title: "Scan QR",
                icon: Icons.qr_code_scanner,
                color: AppTheme.primaryColor,
                onTap: () => widget.onNavigate(1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                title: "History",
                icon: Icons.history,
                color: AppTheme.green,
                onTap: () => widget.onNavigate(2),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        height: 95,
        decoration: BoxDecoration(
          color: color.withOpacity(.10),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingLecture() {
    return _buildCardSection(
      title: "Next Lecture",
      icon: Icons.menu_book_rounded,
      color: AppTheme.primaryColor,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Mobile App Development",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 6),
          Text("10:30 AM"),
          SizedBox(height: 4),
          Text("Room 204"),
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    return _buildCardSection(
      title: "Recent Activity",
      icon: Icons.check_circle,
      color: AppTheme.green,
      child: const Column(
        children: [
          _ActivityRow(
            text: "Present in Flutter yesterday",
            icon: Icons.check_circle,
          ),
          SizedBox(height: 10),
          _ActivityRow(text: "Absent in AI lecture", icon: Icons.cancel),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Text(
        "Keep going! Your attendance is excellent 🔥",
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildCardSection({
    required String title,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withOpacity(.05),
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final String text;
  final IconData icon;

  const _ActivityRow({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    );
  }
}
