import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../providers/auth_provider.dart';
import '../../providers/company_provider.dart';
import '../../utils/theme.dart';
import '../../widgets/stats_card.dart';
import '../../widgets/animated_icon_button.dart';

class CompanyDashboard extends StatefulWidget {
  const CompanyDashboard({super.key});

  @override
  State<CompanyDashboard> createState() => _CompanyDashboardState();
}

class _CompanyDashboardState extends State<CompanyDashboard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final companyProvider = Provider.of<CompanyProvider>(context, listen: false);
      companyProvider.loadProfile();
      companyProvider.loadStats();
      companyProvider.loadApprovedMusic();
      companyProvider.loadLogSheets();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final companyProvider = Provider.of<CompanyProvider>(context);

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
                    'Company Dashboard',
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
                        Positioned.fill(
                          child: CustomPaint(
                            painter: WavePainter(),
                          ),
                        ),
                        Positioned(
                          bottom: 20,
                          left: 20,
                          right: 20,
                          child: Row(
                            children: [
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
                                  child: Icon(
                                    FontAwesomeIcons.building,
                                    size: 40,
                                    color: AppTheme.primaryColor,
                                  ),
                                ),
                              )
                                  .animate()
                                  .scale(delay: 200.ms, duration: 500.ms, curve: Curves.elasticOut),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      companyProvider.profile?.companyName ?? 'Company',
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
                                      companyProvider.profile?.companyEmail ?? authProvider.user?.email ?? '',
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
                              AnimatedIconButton(
                                icon: FontAwesomeIcons.gear,
                                onPressed: () {},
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
                    onPressed: () {},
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
                      title: 'Music Library',
                      value: '${companyProvider.approvedMusic.length}',
                      icon: FontAwesomeIcons.music,
                      color: AppTheme.primaryColor,
                      gradient: [AppTheme.primaryColor, AppTheme.primaryColor.withOpacity(0.7)],
                    )
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),
                    StatsCard(
                      title: 'Log Sheets',
                      value: '${companyProvider.logSheets.length}',
                      icon: FontAwesomeIcons.fileLines,
                      color: AppTheme.accentColor,
                      gradient: [AppTheme.accentColor, AppTheme.accentColor.withOpacity(0.7)],
                    )
                        .animate()
                        .fadeIn(delay: 300.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),
                    StatsCard(
                      title: 'Total Plays',
                      value: '${companyProvider.logSheets.fold(0, (sum, sheet) => sum + (sheet.selectedMusic?.length ?? 0))}',
                      icon: FontAwesomeIcons.play,
                      color: AppTheme.successColor,
                      gradient: [AppTheme.successColor, AppTheme.successColor.withOpacity(0.7)],
                    )
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),
                    StatsCard(
                      title: 'Active',
                      value: '${companyProvider.logSheets.length}',
                      icon: FontAwesomeIcons.chartLine,
                      color: AppTheme.secondaryColor,
                      gradient: [AppTheme.secondaryColor, AppTheme.secondaryColor.withOpacity(0.7)],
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
                      'Browse Music',
                      FontAwesomeIcons.music,
                      AppTheme.primaryColor,
                      () {},
                    )
                        .animate()
                        .fadeIn(delay: 700.ms, duration: 600.ms)
                        .slideX(begin: -0.2, end: 0),
                    _buildActionCard(
                      context,
                      'Create Log Sheet',
                      FontAwesomeIcons.fileLines,
                      AppTheme.accentColor,
                      () {},
                    )
                        .animate()
                        .fadeIn(delay: 800.ms, duration: 600.ms)
                        .slideX(begin: 0.2, end: 0),
                    _buildActionCard(
                      context,
                      'My Log Sheets',
                      FontAwesomeIcons.list,
                      AppTheme.secondaryColor,
                      () {},
                    )
                        .animate()
                        .fadeIn(delay: 900.ms, duration: 600.ms)
                        .slideX(begin: -0.2, end: 0),
                    _buildActionCard(
                      context,
                      'Statistics',
                      FontAwesomeIcons.chartBar,
                      AppTheme.successColor,
                      () {},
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
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Wave Painter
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

