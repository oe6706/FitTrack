import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app_constants.dart';
import '../providers/user_provider.dart';
import '../widgets/common_widgets.dart';
import '../widgets/weight_dialog.dart';
import '../providers/fittrack_provider.dart';

class ProfileScreen extends ConsumerWidget {
  final double currentWeight;
  final ValueChanged<double> onWeightChanged;

  const ProfileScreen({
    super.key,
    required this.currentWeight,
    required this.onWeightChanged,
  });

  Future<void> _editWeight(BuildContext context) async {
    final newWeight = await showDialog<double>(
      context: context,
      builder: (_) => WeightDialog(currentWeight: currentWeight),
    );

    if (newWeight != null) onWeightChanged(newWeight);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider).value;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'حسابي 👤',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'تابع بياناتك وأهدافك الرياضية',
            style: TextStyle(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 30),
          _ProfileHeader(name: user?.name ?? 'مستخدم FitTrack'),
          const SizedBox(height: 28),
          const SectionTitle(title: 'بياناتك الشخصية'),
          const SizedBox(height: 15),
          StatCard(
            title: 'وزنك الحالي',
            value: '${currentWeight.toStringAsFixed(1)} KG',
            icon: Icons.monitor_weight_outlined,
          ),
          if (user != null) ...[
            const SizedBox(height: 12),
            StatCard(
              title: 'طولك',
              value: '${user.height.toStringAsFixed(0)} سم',
              icon: Icons.height,
            ),
          ],
          const SizedBox(height: 15),
          _UpdateWeightButton(onPressed: () => _editWeight(context)),
          const SizedBox(height: 28),
          const SectionTitle(title: 'أهدافك الرياضية'),
          const SizedBox(height: 15),
          const _GoalCard(),
          const SizedBox(height: 25),
          OutlinedButton.icon(
            onPressed: () async {
              ref.read(fitTrackProvider.notifier).resetForLogout();
              await ref.read(userProvider.notifier).clearUser();
            },
            icon: const Icon(Icons.logout),
            label: const Text('تسجيل الخروج'),
          ),
          const SizedBox(height: 25),
          Center(
            child: Text(
              'FitTrack • Train Hard, Stay Strong',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.35),
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final String name;

  const _ProfileHeader({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: orange, width: 2),
            ),
            child: const CircleAvatar(
              radius: 42,
              backgroundColor: Color(0xFF303030),
              child: Icon(Icons.person, size: 48, color: orange),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            'رحلتك نحو جسم أقوى تبدأ هنا 💪',
            style: TextStyle(color: Colors.white60, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _UpdateWeightButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _UpdateWeightButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: orange,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
        icon: const Icon(Icons.edit_outlined),
        label: const Text(
          'تحديث الوزن',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        onPressed: onPressed,
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: const Row(
        children: [
          Icon(Icons.flag_rounded, color: orange, size: 30),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'الهدف الرياضي',
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
                SizedBox(height: 5),
                Text(
                  'بناء العضلات',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
