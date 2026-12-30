import 'package:flutter/material.dart';

import '../../../../core/services/profile_service.dart';
import '../../../../core/widget/app_button.dart';
import '../../../../core/widget/custom_back_button.dart';
import '../../../../core/widget/custom_bottom_navigation_bar.dart';
import '../../../../core/widget/user_avatar.dart';
import '../../../notifications/presentation/view/notifications_page.dart';
import '../../data/model/profile_model.dart';
import '../widget/profile_form.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    this.profileService,
    this.onBack,
    this.bottomNavigationBar,
  });

  static const routeName = '/profile';

  final ProfileService? profileService;
  final VoidCallback? onBack;
  final Widget? bottomNavigationBar;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final _service = widget.profileService ?? ProfileService();
  late Future<ProfileModel?> _profile = _service.getProfile();

  void _retry() => setState(() {
        _profile = _service.getProfile();
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: widget.bottomNavigationBar ??
          AppBottomNavBar(
            currentIndex: 3, 
            onTap: (index) {
              if (index == 0) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home',
                  (_) => false,
                );
              } else if (index == 1) {
                Navigator.pushReplacementNamed(context, '/favorite');
              } else if (index == 2) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsPage(),
                  ),
                );
              } else if (index == 3) {
                return; 
              }
            },
            onCartTap: () => Navigator.pushNamed(context, '/cart'),
          ),
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 430,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              children: [
                SizedBox(
                  height: 44,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (widget.bottomNavigationBar == null)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: SizedBox.square(
                            dimension: 44,
                            child: CustomBackButton(onPressed: widget.onBack),
                          ),
                        ),
                      Text(
                        'Profile',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                const Center(child: UserAvatar(size: 80, showBadge: true)),
                const SizedBox(height: 24),
                FutureBuilder<ProfileModel?>(
                  future: _profile,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState != ConnectionState.done) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final profile = snapshot.data;
                    if (profile == null) {
                      return Column(
                        children: [const Text('Unable to load your profile.'),
                          const SizedBox(height: 16),
                          AppButton(text: 'Try Again', onPressed: _retry),
                        ],
                      );
                    }
                    return ProfileForm(
                      name: profile.fullName.isEmpty
                          ? profile.username
                          : profile.fullName,
                      email: profile.email,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}