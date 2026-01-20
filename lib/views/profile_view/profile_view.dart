import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/colors.dart';
import 'package:bankit/cubits/theme_cubit.dart';
import 'widgets/profile_header.dart';
import 'widgets/account_info_card.dart';
import 'widgets/section_header.dart';
import 'widgets/settings_group.dart';
import 'widgets/settings_tile.dart';
import 'widgets/switch_tile.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool _biometricsEnabled = true;
  bool _twoFactorEnabled = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return BlocBuilder<ThemeCubit, ThemeCubitState>(
      builder: (context, themeState) {
        final darkModeEnabled = themeState.themeMode == ThemeMode.dark;

        return Scaffold(
          appBar: AppBar(
            title: const Text("Profile & Settings"),
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 40),
            child: Column(
              children: [
                const ProfileHeader(),
                const SizedBox(height: 24),
                const AccountInfoCard(),
                const SizedBox(height: 24),
                const SectionHeader(title: "Security"),
                SettingsGroup(
                  children: [
                    SettingsTile(
                      icon: Icons.lock_outline,
                      title: "Change Password",
                      onTap: () {},
                    ),
                    SwitchTile(
                      icon: Icons.fingerprint,
                      title: "Biometric Auth",
                      value: _biometricsEnabled,
                      onChanged: (v) => setState(() => _biometricsEnabled = v),
                    ),
                    SwitchTile(
                      icon: Icons.security,
                      title: "Two-Factor Auth (2FA)",
                      value: _twoFactorEnabled,
                      onChanged: (v) => setState(() => _twoFactorEnabled = v),
                    ),
                    SettingsTile(
                      icon: Icons.devices,
                      title: "Trusted Devices",
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const SectionHeader(title: "Preferences"),
                SettingsGroup(
                  children: [
                    SwitchTile(
                      icon: Icons.dark_mode_outlined,
                      title: "Dark Mode",
                      value: darkModeEnabled,
                      onChanged: (v) =>
                          context.read<ThemeCubit>().toggleTheme(),
                    ),
                    SettingsTile(
                      icon: Icons.language,
                      title: "Language",
                      trailing: Text(
                        "English",
                        style: context.textStyles.bodyMedium,
                      ),
                      onTap: () {},
                    ),
                    SettingsTile(
                      icon: Icons.notifications_outlined,
                      title: "Notifications",
                      onTap: () {},
                    ),
                    SettingsTile(
                      icon: Icons.accessibility_new_outlined,
                      title: "Accessibility",
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const SectionHeader(title: "Support"),
                SettingsGroup(
                  children: [
                    SettingsTile(
                      icon: Icons.headset_mic_outlined,
                      title: "Contact Support",
                      onTap: () {},
                    ),
                    SettingsTile(
                      icon: Icons.help_outline,
                      title: "FAQs",
                      onTap: () {},
                    ),
                    SettingsTile(
                      icon: Icons.bug_report_outlined,
                      title: "Report a Problem",
                      onTap: () {},
                    ),
                    SettingsTile(
                      icon: Icons.policy_outlined,
                      title: "Privacy & Terms",
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: isDark
                            ? AppColors.errorDarkModeLight
                            : AppColors.errorLight,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Log Out",
                        style: TextStyle(
                          color: isDark
                              ? AppColors.errorDarkMode
                              : AppColors.error,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
