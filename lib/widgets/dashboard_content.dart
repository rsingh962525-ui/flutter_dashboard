import 'package:flutter/material.dart';
import 'top_bar.dart';
import 'top_ranking_project.dart';
import 'ai_projects_section.dart';
import 'birthday_anniversary.dart';
import 'performance_chart.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final isTablet =
        MediaQuery.of(context).size.width >= 768 &&
        MediaQuery.of(context).size.width < 1024;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Top Bar
          const TopBar(),

          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Main Content Area - Responsive Grid
                if (isMobile)
                  _buildMobileLayout()
                else if (isTablet)
                  _buildTabletLayout()
                else
                  _buildDesktopLayout(),

                const SizedBox(height: 24),

                // Performance Chart
                const PerformanceChart(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() => Column(
      children: [
        const TopRankingProject(),
        const SizedBox(height: 16),
        const AIProjectsSection(),
        const SizedBox(height: 16),
        const BirthdayAnniversary(),
      ],
    );

  Widget _buildTabletLayout() => Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: const TopRankingProject(),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 1,
              child: const BirthdayAnniversary(),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const AIProjectsSection(),
      ],
    );

  Widget _buildDesktopLayout() => Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  const TopRankingProject(),
                  const SizedBox(height: 16),
                  const AIProjectsSection(),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 1,
              child: const BirthdayAnniversary(),
            ),
          ],
        ),
      ],
    );
}
