import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../providers/auth_provider.dart';
import '../../providers/artist_provider.dart';
import '../../utils/theme.dart';
import '../../widgets/stats_card.dart';
import '../../widgets/animated_icon_button.dart';

class ArtistDashboard extends StatefulWidget {
  const ArtistDashboard({super.key});

  @override
  State<ArtistDashboard> createState() => _ArtistDashboardState();
}

class _ArtistDashboardState extends State<ArtistDashboard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final artistProvider = Provider.of<ArtistProvider>(context, listen: false);
      artistProvider.loadProfile();
      artistProvider.loadStats();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final artistProvider = Provider.of<ArtistProvider>(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryColor.withOpacity(0.1),
              AppTheme.secondaryColor.withOpacity(0.05),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                expandedHeight: 200,
                floating: false,
                pinned: true,
                backgroundColor: AppTheme.primaryColor,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    'Dashboard',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppTheme.primaryColor,
                          AppTheme.primaryColor.withOpacity(0.8),
                          AppTheme.secondaryColor.withOpacity(0.3),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Animated background pattern
                        Positioned.fill(
                          child: CustomPaint(
                            painter: WavePainter(),
                          ),
                        ),
                        // Profile section
                        Positioned(
                          bottom: 20,
                          left: 20,
                          right: 20,
                          child: Row(
                            children: [
                              // Profile Avatar
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  border: Border.all(
                                    color: AppTheme.secondaryColor,
                                    width: 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.secondaryColor.withOpacity(0.5),
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/images/icon.png',
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.person,
                                        size: 40,
                                        color: AppTheme.primaryColor,
                                      );
                                    },
                                  ),
                                ),
                              )
                                  .animate()
                                  .scale(delay: 200.ms, duration: 500.ms, curve: Curves.elasticOut),
                              const SizedBox(width: 16),
                              // Welcome Text
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome Back!',
                                      style: theme.textTheme.headlineSmall?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                        .animate()
                                        .fadeIn(delay: 300.ms, duration: 600.ms)
                                        .slideX(begin: -0.2, end: 0),
                                    const SizedBox(height: 4),
                                    Text(
                                      artistProvider.profile?.firstName ?? authProvider.user?.email ?? 'Artist',
                                      style: theme.textTheme.bodyLarge?.copyWith(
                                        color: Colors.white.withOpacity(0.9),
                                      ),
                                    )
                                        .animate()
                                        .fadeIn(delay: 400.ms, duration: 600.ms)
                                        .slideX(begin: -0.2, end: 0),
                                  ],
                                ),
                              ),
                              // Settings Button
                              AnimatedIconButton(
                                icon: FontAwesomeIcons.gear,
                                onPressed: () {
                                  // TODO: Navigate to settings
                                },
                                color: Colors.white,
                              )
                                  .animate()
                                  .fadeIn(delay: 500.ms, duration: 600.ms)
                                  .rotate(delay: 500.ms, duration: 600.ms),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.bell, color: Colors.white),
                    onPressed: () {
                      // TODO: Show notifications
                    },
                  )
                      .animate()
                      .fadeIn(delay: 600.ms, duration: 600.ms),
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.rightFromBracket, color: Colors.white),
                    onPressed: () async {
                      await authProvider.logout();
                      if (context.mounted) {
                        context.go('/login');
                      }
                    },
                  )
                      .animate()
                      .fadeIn(delay: 700.ms, duration: 600.ms),
                ],
              ),

              // Stats Cards
              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  delegate: SliverChildListDelegate([
                    StatsCard(
                      title: 'Total Music',
                      value: '${artistProvider.music.length}',
                      icon: FontAwesomeIcons.music,
                      color: AppTheme.primaryColor,
                      gradient: [AppTheme.primaryColor, AppTheme.primaryColor.withOpacity(0.7)],
                    )
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),
                    StatsCard(
                      title: 'Approved',
                      value: '${artistProvider.music.where((m) => m.status?['status'] == 'APPROVED').length}',
                      icon: FontAwesomeIcons.circleCheck,
                      color: AppTheme.successColor,
                      gradient: [AppTheme.successColor, AppTheme.successColor.withOpacity(0.7)],
                    )
                        .animate()
                        .fadeIn(delay: 300.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),
                    StatsCard(
                      title: 'Pending',
                      value: '${artistProvider.music.where((m) => m.status?['status'] == 'PENDING').length}',
                      icon: FontAwesomeIcons.clock,
                      color: AppTheme.warningColor,
                      gradient: [AppTheme.warningColor, AppTheme.warningColor.withOpacity(0.7)],
                    )
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),
                    StatsCard(
                      title: 'IPI Number',
                      value: artistProvider.profile?.ipiNumber ?? 'N/A',
                      icon: FontAwesomeIcons.idCard,
                      color: AppTheme.accentColor,
                      gradient: [AppTheme.accentColor, AppTheme.accentColor.withOpacity(0.7)],
                    )
                        .animate()
                        .fadeIn(delay: 500.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),
                  ]),
                ),
              ),

              // Quick Actions
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick Actions',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      )
                          .animate()
                          .fadeIn(delay: 600.ms, duration: 600.ms),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.5,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  delegate: SliverChildListDelegate([
                    _buildActionCard(
                      context,
                      'Upload Music',
                      FontAwesomeIcons.upload,
                      AppTheme.primaryColor,
                      () {
                        // TODO: Navigate to upload
                      },
                    )
                        .animate()
                        .fadeIn(delay: 700.ms, duration: 600.ms)
                        .slideX(begin: -0.2, end: 0),
                    _buildActionCard(
                      context,
                      'My Music',
                      FontAwesomeIcons.music,
                      AppTheme.accentColor,
                      () {
                        // TODO: Navigate to my music
                      },
                    )
                        .animate()
                        .fadeIn(delay: 800.ms, duration: 600.ms)
                        .slideX(begin: 0.2, end: 0),
                    _buildActionCard(
                      context,
                      'Profile',
                      FontAwesomeIcons.user,
                      AppTheme.secondaryColor,
                      () {
                        // TODO: Navigate to profile
                      },
                    )
                        .animate()
                        .fadeIn(delay: 900.ms, duration: 600.ms)
                        .slideX(begin: -0.2, end: 0),
                    _buildActionCard(
                      context,
                      'Performance',
                      FontAwesomeIcons.chartLine,
                      AppTheme.successColor,
                      () {
                        // TODO: Navigate to performance
                      },
                    )
                        .animate()
                        .fadeIn(delay: 1000.ms, duration: 600.ms)
                        .slideX(begin: 0.2, end: 0),
                  ]),
                ),
              ),

              const SliverPadding(padding: EdgeInsets.only(bottom: 20)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color,
              color.withOpacity(0.7),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              icon,
              size: 32,
              color: Colors.white,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Wave Painter for animated background
class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.secondaryColor.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.6,
      size.width * 0.5,
      size.height * 0.7,
    );
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height * 0.8,
      size.width,
      size.height * 0.7,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

