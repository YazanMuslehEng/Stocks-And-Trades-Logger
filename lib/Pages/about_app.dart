
import 'package:flutter/material.dart';

class AboutContent extends StatelessWidget {
  const AboutContent({super.key});
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final String version =  '1.1.0' ; 

    return SizedBox(
      height: height,
      width: width,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // App logo or icon
            CircleAvatar(
              radius: 60,
             // backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
              child: Icon(
                Icons.show_chart,
                size: 60,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
      
            // App name
            Text(
              'Financial Stocks Logger',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
      
            // Tagline
            Text(
              'Track your stock transactions effortlessly and analyze your investments with ease.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 32),
      
            // Features
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                FeatureTile(
                  icon: Icons.add_circle_outline,
                  title: 'Add Transactions',
                  subtitle: 'Record your buys and sells quickly.',
                ),
                SizedBox(height: 16),
                FeatureTile(
                  icon: Icons.edit,
                  title: 'Edit Transactions',
                  subtitle: 'Update your transaction details anytime.',
                ),
                SizedBox(height: 16),
                FeatureTile(
                  icon: Icons.delete_forever,
                  title: 'Delete Transactions',
                  subtitle: 'Remove any transaction safely from your log.',
                ),
                SizedBox(height: 16),
                FeatureTile(
                  icon: Icons.pie_chart,
                  title: 'Reports & Analytics',
                  subtitle: 'View summaries and insights about your investments.',
                ),
              ],
            ),
            const SizedBox(height: 32),
      
            // Footer / version
            Text(
              'Version $version',
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '© 2026 Eng.Yazan S.Musleh All rights reserved.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
          //  color: theme.colorScheme.primary.
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: theme.colorScheme.primary,
            size: 28,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
