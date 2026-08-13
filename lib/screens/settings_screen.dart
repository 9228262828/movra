import 'package:flutter/material.dart';

import '../services/routine_service.dart';

class SettingsScreen extends StatelessWidget {
  final RoutineService service;

  const SettingsScreen({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFFFFBF7,
      ),

      appBar: AppBar(
        backgroundColor: const Color(
          0xFFFFFBF7,
        ),
        surfaceTintColor: Colors.transparent,
        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
          ),
        ),

        title: const Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.w900,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          20,
          10,
          20,
          40,
        ),
        children: [
          /// Brand Header
          Container(
            padding: const EdgeInsets.all(
              22,
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(
                    0xFF5B67F1,
                  ),
                  Color(
                    0xFF8C72F6,
                  ),
                ],
              ),
              borderRadius: BorderRadius.circular(
                30,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 66,
                  height: 66,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(
                      alpha: .16,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.loop_rounded,
                    color: Colors.white,
                    size: 34,
                  ),
                ),
                const SizedBox(
                  width: 16,
                ),
                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Movra',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                          FontWeight.w900,
                          fontSize: 22,
                        ),
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Text(
                        'Move through your routine.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 28,
          ),

          const _SectionTitle(
            title: 'YOUR MOVRA',
          ),

          const SizedBox(
            height: 10,
          ),

          _SettingsCard(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.favorite_rounded,
                  iconColor: const Color(
                    0xFFFF7A59,
                  ),
                  title: 'Favorite Routine',
                  subtitle:
                  service.firstFavorite?.name ??
                      'No favorite routine yet',
                  onTap: null,
                ),

                const Divider(
                  height: 1,
                  indent: 62,
                ),

                _SettingsTile(
                  icon: Icons.history_rounded,
                  iconColor: const Color(
                    0xFF24B8A6,
                  ),
                  title: 'Completed Sessions',
                  subtitle:
                  '${service.runs.length} completed',
                  onTap: null,
                ),

                const Divider(
                  height: 1,
                  indent: 62,
                ),

                _SettingsTile(
                  icon:
                  Icons.radio_button_checked_rounded,
                  iconColor: const Color(
                    0xFF5B67F1,
                  ),
                  title: 'Routine Loops',
                  subtitle:
                  '${service.routines.length} routines',
                  onTap: null,
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 28,
          ),

          const _SectionTitle(
            title: 'LEGAL',
          ),

          const SizedBox(
            height: 10,
          ),

          _SettingsCard(
            child: Column(
              children: [
                _SettingsTile(
                  icon:
                  Icons.privacy_tip_outlined,
                  iconColor: const Color(
                    0xFF5B67F1,
                  ),
                  title: 'Privacy Policy',
                  subtitle:
                  'How Movra handles your data',
                  onTap: () {
                    _openLegalPage(
                      context,
                      title: 'Privacy Policy',
                      sections: const [
                        (
                        'Overview',
                        'Movra is an offline-first routine timer designed to help you create and complete step-by-step personal routines.',
                        ),
                        (
                        'Local Storage',
                        'Routine names, steps, durations, favorite status, and local completion history may be stored on your device.',
                        ),
                        (
                        'Accounts',
                        'No account is required for the core Movra experience.',
                        ),
                        (
                        'Permissions',
                        'The core version of Movra does not require access to your contacts, camera, microphone, precise location, or photos.',
                        ),
                        (
                        'Data Sharing',
                        'Movra does not sell or rent your locally stored routine information.',
                        ),
                        (
                        'Security',
                        'Reasonable measures are used to protect locally stored information, but no storage method can guarantee absolute security.',
                        ),
                      ],
                    );
                  },
                ),

                const Divider(
                  height: 1,
                  indent: 62,
                ),

                _SettingsTile(
                  icon:
                  Icons.description_outlined,
                  iconColor: const Color(
                    0xFFAA74F8,
                  ),
                  title: 'Terms & Conditions',
                  subtitle:
                  'Rules for using Movra',
                  onTap: () {
                    _openLegalPage(
                      context,
                      title:
                      'Terms & Conditions',
                      sections: const [
                        (
                        'Acceptance',
                        'By using Movra, you agree to these Terms and Conditions.',
                        ),
                        (
                        'Purpose',
                        'Movra provides tools for creating routines, timing steps, and keeping a local history of completed sessions.',
                        ),
                        (
                        'Responsibility',
                        'You are responsible for the routines and activities you create and for deciding whether they are appropriate for you.',
                        ),
                        (
                        'Timer Accuracy',
                        'Movra is intended as a general routine timer. Device interruptions or operating-system behavior may affect timing.',
                        ),
                        (
                        'Health Notice',
                        'Movra is not a medical, fitness-treatment, or healthcare service.',
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 28,
          ),

          const _SectionTitle(
            title: 'ABOUT',
          ),

          const SizedBox(
            height: 10,
          ),

          _SettingsCard(
            child: Column(
              children: [
                const _SettingsTile(
                  icon:
                  Icons.info_outline_rounded,
                  iconColor: Color(
                    0xFFFFB347,
                  ),
                  title: 'Version',
                  subtitle: '1.0.0',
                  onTap: null,
                ),

                const Divider(
                  height: 1,
                  indent: 62,
                ),

                _SettingsTile(
                  icon: Icons.mail_outline_rounded,
                  iconColor: const Color(
                    0xFF24B8A6,
                  ),
                  title: 'Contact',
                  subtitle:
                  'jpgloballlc4@gmail.com',
                  onTap: null,
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 28,
          ),

          /// Local storage notice
          Container(
            padding: const EdgeInsets.all(
              18,
            ),
            decoration: BoxDecoration(
              color: const Color(
                0xFFF1F2FF,
              ),
              borderRadius: BorderRadius.circular(
                22,
              ),
            ),
            child: const Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.lock_outline_rounded,
                  color: Color(
                    0xFF5B67F1,
                  ),
                ),
                SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: Text(
                    'Movra is designed as an offline-first app. Your core routines and completion history remain stored locally on your device.',
                    style: TextStyle(
                      color: Color(
                        0xFF666A7E,
                      ),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static void _openLegalPage(
      BuildContext context, {
        required String title,
        required List<(String, String)> sections,
      }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: const Color(
            0xFFFFFBF7,
          ),
          appBar: AppBar(
            backgroundColor:
            const Color(
              0xFFFFFBF7,
            ),
            surfaceTintColor:
            Colors.transparent,
            title: Text(
              title,
              style: const TextStyle(
                fontWeight:
                FontWeight.w900,
              ),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(
              18,
              8,
              18,
              30,
            ),
            children: sections.map(
                  (section) {
                return Container(
                  margin: const EdgeInsets.only(
                    bottom: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(
                      20,
                    ),
                  ),
                  child: ExpansionTile(
                    shape:
                    const Border(),
                    collapsedShape:
                    const Border(),
                    title: Text(
                      section.$1,
                      style: const TextStyle(
                        fontWeight:
                        FontWeight.w800,
                      ),
                    ),
                    childrenPadding:
                    const EdgeInsets.fromLTRB(
                      18,
                      0,
                      18,
                      18,
                    ),
                    children: [
                      Text(
                        section.$2,
                        style: const TextStyle(
                          color: Color(
                            0xFF707382,
                          ),
                          height: 1.55,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ).toList(),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(
          0xFF9A98A8,
        ),
        fontSize: 11,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.5,
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final Widget child;

  const _SettingsCard({
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          26,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: .035,
            ),
            blurRadius: 24,
            offset: const Offset(
              0,
              10,
            ),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minTileHeight: 72,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 3,
      ),
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: iconColor.withValues(
            alpha: .10,
          ),
          borderRadius: BorderRadius.circular(
            14,
          ),
        ),
        child: Icon(
          icon,
          color: iconColor,
          size: 21,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
        ),
      ),
      subtitle: Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: onTap == null
          ? null
          : const Icon(
        Icons.chevron_right_rounded,
        color: Color(
          0xFFAAA7B5,
        ),
      ),
    );
  }
}