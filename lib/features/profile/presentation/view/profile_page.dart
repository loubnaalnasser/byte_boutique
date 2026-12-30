import 'package:flutter/material.dart';

import '../../../../core/services/profile_service.dart';
import '../../../../core/widget/app_button.dart';
import '../../../../core/widget/custom_back_button.dart';
import '../../../../core/widget/user_avatar.dart';
import '../../data/model/profile_model.dart';
import '../widget/profile_form.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, this.profileService, this.onBack});

  static const routeName = '/profile';

  final ProfileService? profileService;
  final VoidCallback? onBack;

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
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 430,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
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
                        children: [
                          const Text('Unable to load your profile.'),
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
