import 'package:flutter/material.dart';
import 'package:vi_fire_ui/vi_fire_ui.dart';
import 'package:vi_foundation/vi_foundation.dart';

void main() {
  runApp(const ViFireUiShowcaseApp());
}

class ViFireUiShowcaseApp extends StatelessWidget {
  const ViFireUiShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'vi_fire_ui example',
      debugShowCheckedModeBanner: false,
      theme: ViFireTheme.light(),
      home: const ViFireShowcaseShell(),
    );
  }
}

enum _ShowcaseTab { dashboard, components, form, profile }

class ViFireShowcaseShell extends StatefulWidget {
  const ViFireShowcaseShell({super.key});

  @override
  State<ViFireShowcaseShell> createState() => _ViFireShowcaseShellState();
}

class _ViFireShowcaseShellState extends State<ViFireShowcaseShell> {
  static const _identity = ViAppIdentity(
    name: 'Vi Fire UI',
    slogan: 'Utility-first app shell for Vi products',
    domain: 'ui.viuniverse.com',
  );

  final _emailController = TextEditingController(text: 'team@viuniverse.com');
  final _projectController = TextEditingController(text: 'ViAce Mobile');

  _ShowcaseTab _currentTab = _ShowcaseTab.dashboard;
  bool _extractAssets = true;
  bool _compactMode = false;
  bool _releaseCandidate = true;
  double _quality = 80;
  int _selectedSegment = 0;

  @override
  void dispose() {
    _emailController.dispose();
    _projectController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titleForTab(_currentTab)),
        actions: _buildActions(context),
      ),
      body: IndexedStack(
        index: _currentTab.index,
        children: [
          _DashboardView(identity: _identity, onShowMessage: _showMessage),
          _ComponentsView(
            selectedSegment: _selectedSegment,
            onSegmentChanged: (index) {
              setState(() {
                _selectedSegment = index;
              });
            },
            onShowMessage: _showMessage,
          ),
          _FormView(
            emailController: _emailController,
            projectController: _projectController,
            extractAssets: _extractAssets,
            compactMode: _compactMode,
            releaseCandidate: _releaseCandidate,
            quality: _quality,
            onExtractAssetsChanged: (value) {
              setState(() {
                _extractAssets = value;
              });
            },
            onCompactModeChanged: (value) {
              setState(() {
                _compactMode = value;
              });
            },
            onReleaseCandidateChanged: (value) {
              setState(() {
                _releaseCandidate = value ?? false;
              });
            },
            onQualityChanged: (value) {
              setState(() {
                _quality = value;
              });
            },
            onShowMessage: _showMessage,
          ),
          _ProfileView(onShowMessage: _showMessage),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTab.index,
        onDestinationSelected: (index) {
          setState(() {
            _currentTab = _ShowcaseTab.values[index];
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets_rounded),
            label: 'Components',
          ),
          NavigationDestination(
            icon: Icon(Icons.upload_file_outlined),
            selectedIcon: Icon(Icons.upload_file_rounded),
            label: 'Form',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    switch (_currentTab) {
      case _ShowcaseTab.dashboard:
        return [
          IconButton(
            onPressed: () => _showMessage('Dashboard refreshed'),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ];
      case _ShowcaseTab.components:
        return [
          IconButton(
            onPressed: () => _showMessage('Copied component tokens'),
            icon: const Icon(Icons.content_copy_rounded),
          ),
        ];
      case _ShowcaseTab.form:
        return [
          IconButton(
            onPressed: () => _showMessage('Form draft saved'),
            icon: const Icon(Icons.save_outlined),
          ),
        ];
      case _ShowcaseTab.profile:
        return [
          IconButton(
            onPressed: () => _showMessage('Profile synced'),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ];
    }
  }

  String _titleForTab(_ShowcaseTab tab) {
    switch (tab) {
      case _ShowcaseTab.dashboard:
        return 'Dashboard';
      case _ShowcaseTab.components:
        return 'Components';
      case _ShowcaseTab.form:
        return 'Upload & Settings';
      case _ShowcaseTab.profile:
        return 'Profile & Upgrade';
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView({required this.identity, required this.onShowMessage});

  final ViAppIdentity identity;
  final void Function(String message) onShowMessage;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  identity.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(identity.slogan),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    _InfoPill(label: 'Domain', value: 'ui.viuniverse.com'),
                    _InfoPill(label: 'Package', value: 'vi_fire_ui'),
                    _InfoPill(label: 'Mode', value: 'Workspace'),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = _cardWidth(constraints.maxWidth);
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                SizedBox(
                  width: width,
                  child: const ViFireMetricCard(
                    label: 'Ready components',
                    value: '14',
                    icon: Icons.widgets_rounded,
                    caption: 'Cards, panels, quick actions, tokens',
                  ),
                ),
                SizedBox(
                  width: width,
                  child: const ViFireMetricCard(
                    label: 'App shells',
                    value: '4',
                    icon: Icons.space_dashboard_rounded,
                    caption: 'Dashboard, upload, result, profile',
                    accentColor: Color(0xFF0EA5E9),
                  ),
                ),
                SizedBox(
                  width: width,
                  child: const ViFireMetricCard(
                    label: 'Theme parity',
                    value: '92%',
                    icon: Icons.color_lens_outlined,
                    caption: 'Aligned to converter_v5 utility language',
                    accentColor: Color(0xFF22C55E),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        Text('Recent patterns', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        ViFireQuickAction(
          title: 'Open dashboard cards',
          subtitle:
              'Compact card spacing and subtle borders from converter_v5.',
          icon: Icons.dashboard_customize_rounded,
          onTap: () => onShowMessage('Opened dashboard cards'),
        ),
        const SizedBox(height: 12),
        ViFireQuickAction(
          title: 'Review upload flow',
          subtitle:
              'Form controls tuned for utility apps and state-heavy screens.',
          icon: Icons.cloud_upload_rounded,
          onTap: () => onShowMessage('Opened upload flow'),
        ),
        const SizedBox(height: 16),
        ViFirePanel(
          title: 'Release checklist',
          subtitle:
              'The example now mirrors a production utility app shell instead of a landing page.',
          child: const Column(
            children: [
              _ChecklistRow(
                title: 'High-contrast white background',
                status: 'Done',
              ),
              Divider(),
              _ChecklistRow(
                title: 'Converter-style card and section rhythm',
                status: 'Done',
              ),
              Divider(),
              _ChecklistRow(
                title: 'Bottom navigation with task-oriented tabs',
                status: 'Done',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ComponentsView extends StatelessWidget {
  const _ComponentsView({
    required this.selectedSegment,
    required this.onSegmentChanged,
    required this.onShowMessage,
  });

  final int selectedSegment;
  final ValueChanged<int> onSegmentChanged;
  final void Function(String message) onShowMessage;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ViFirePanel(
          title: 'Buttons',
          subtitle:
              'Primary, secondary and tertiary actions using the shared theme.',
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: () => onShowMessage('Create conversion'),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Create New Conversion'),
              ),
              OutlinedButton.icon(
                onPressed: () => onShowMessage('Estimate cost'),
                icon: const Icon(Icons.calculate_rounded),
                label: const Text('Estimate Cost'),
              ),
              TextButton(
                onPressed: () => onShowMessage('View all states'),
                child: const Text('View all states'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ViFirePanel(
          title: 'State chips',
          subtitle:
              'Compact chips and pills for filters, quick status and routing state.',
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ChoiceChip(
                label: const Text('Overview'),
                selected: selectedSegment == 0,
                onSelected: (_) => onSegmentChanged(0),
              ),
              ChoiceChip(
                label: const Text('Tokens'),
                selected: selectedSegment == 1,
                onSelected: (_) => onSegmentChanged(1),
              ),
              ChoiceChip(
                label: const Text('Navigation'),
                selected: selectedSegment == 2,
                onSelected: (_) => onSegmentChanged(2),
              ),
              const _StatusChip(
                label: 'Stable',
                icon: Icons.verified_rounded,
                tone: _StatusTone.success,
              ),
              const _StatusChip(
                label: 'Needs review',
                icon: Icons.schedule_rounded,
                tone: _StatusTone.warning,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ViFirePanel(
          title: 'Reusable tiles',
          subtitle:
              'A utility-first alternative to the previous landing-style sections.',
          child: Column(
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Result detail row'),
                  subtitle: const Text(
                    'Use for lists, recent jobs, or release notes.',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => onShowMessage('Opened result detail row'),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.person_outline_rounded),
                  title: const Text('Profile plan row'),
                  subtitle: const Text(
                    'Good for subscription cards and account settings.',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => onShowMessage('Opened profile plan row'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FormView extends StatelessWidget {
  const _FormView({
    required this.emailController,
    required this.projectController,
    required this.extractAssets,
    required this.compactMode,
    required this.releaseCandidate,
    required this.quality,
    required this.onExtractAssetsChanged,
    required this.onCompactModeChanged,
    required this.onReleaseCandidateChanged,
    required this.onQualityChanged,
    required this.onShowMessage,
  });

  final TextEditingController emailController;
  final TextEditingController projectController;
  final bool extractAssets;
  final bool compactMode;
  final bool releaseCandidate;
  final double quality;
  final ValueChanged<bool> onExtractAssetsChanged;
  final ValueChanged<bool> onCompactModeChanged;
  final ValueChanged<bool?> onReleaseCandidateChanged;
  final ValueChanged<double> onQualityChanged;
  final void Function(String message) onShowMessage;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ViFirePanel(
          title: 'Input file',
          subtitle:
              'The form section now follows the same clear hierarchy as converter_v5.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('No file selected.'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: () => onShowMessage('Pick PDF'),
                    icon: const Icon(Icons.file_open_rounded),
                    label: const Text('Pick PDF'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => onShowMessage('Clear selection'),
                    icon: const Icon(Icons.clear_rounded),
                    label: const Text('Clear'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ViFirePanel(
          title: 'Project settings',
          subtitle:
              'Compact inputs, toggles and action bars for state-heavy forms.',
          child: Column(
            children: [
              TextField(
                controller: projectController,
                decoration: const InputDecoration(
                  labelText: 'Project name',
                  prefixIcon: Icon(Icons.folder_outlined),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Delivery email',
                  prefixIcon: Icon(Icons.mail_outline_rounded),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: 'premium',
                items: const [
                  DropdownMenuItem(value: 'free', child: Text('FREE')),
                  DropdownMenuItem(value: 'premium', child: Text('PREMIUM')),
                ],
                onChanged: (_) {},
                decoration: const InputDecoration(
                  labelText: 'Model',
                  prefixIcon: Icon(Icons.tune_rounded),
                ),
              ),
              const SizedBox(height: 8),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: extractAssets,
                onChanged: onExtractAssetsChanged,
                title: const Text('Extract images'),
                subtitle: const Text('Export embedded assets with file links'),
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: compactMode,
                onChanged: onCompactModeChanged,
                title: const Text('Compact result view'),
                subtitle: const Text(
                  'Reduce whitespace for table-heavy screens',
                ),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: releaseCandidate,
                onChanged: onReleaseCandidateChanged,
                title: const Text('Release candidate approved'),
                subtitle: const Text(
                  'Enable the highlighted primary CTA state',
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Output quality',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Text('${quality.round()}%'),
                ],
              ),
              Slider(
                value: quality,
                min: 0,
                max: 100,
                divisions: 10,
                label: quality.round().toString(),
                onChanged: onQualityChanged,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => onShowMessage('Estimate cost'),
                      icon: const Icon(Icons.calculate_rounded),
                      label: const Text('Estimate Cost'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => onShowMessage('Create convert job'),
                      icon: const Icon(Icons.cloud_upload_rounded),
                      label: const Text('Create Convert Job'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView({required this.onShowMessage});

  final void Function(String message) onShowMessage;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Signed in as design@viuniverse.com',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Your account can sync tokens, preview states and release notes across Vi apps.',
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => onShowMessage('Logout'),
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Logout'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFFFF1E9), Color(0xFFE8F0FF)],
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.workspace_premium_rounded,
                        size: 18,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Upgrade your conversion limits',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose a subscription layout that matches the converter_v5 paywall language.',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        _PlanCard(
          title: 'Starter',
          price: '\$9 / month',
          credits: '120 premium credits',
          highlighted: false,
          onTap: () => onShowMessage('Selected Starter plan'),
        ),
        const SizedBox(height: 12),
        _PlanCard(
          title: 'Growth',
          price: '\$19 / month',
          credits: '320 premium credits',
          highlighted: true,
          onTap: () => onShowMessage('Selected Growth plan'),
        ),
      ],
    );
  }
}

class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({required this.title, required this.status});

  final String title;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title)),
        const SizedBox(width: 12),
        _StatusChip(
          label: status,
          icon: Icons.check_circle_rounded,
          tone: _StatusTone.success,
        ),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.price,
    required this.credits,
    required this.highlighted,
    required this.onTap,
  });

  final String title;
  final String price;
  final String credits;
  final bool highlighted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = highlighted
        ? Theme.of(context).colorScheme.primary
        : const Color(0xFFE2E8F0);

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: borderColor,
              width: highlighted ? 1.5 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (highlighted) ...[
                const _StatusChip(
                  label: 'Best value',
                  icon: Icons.local_fire_department_rounded,
                  tone: _StatusTone.warning,
                ),
                const SizedBox(height: 10),
              ],
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(price, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 6),
              Text(credits),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.bodySmall,
          children: [
            TextSpan(text: '$label: '),
            TextSpan(
              text: value,
              style: const TextStyle(
                color: Color(0xFF0F172A),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _StatusTone { success, warning }

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.icon,
    required this.tone,
  });

  final String label;
  final IconData icon;
  final _StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final palette = switch (tone) {
      _StatusTone.success => (
        background: const Color(0xFFF0FDF4),
        border: const Color(0xFFBBF7D0),
        foreground: const Color(0xFF166534),
      ),
      _StatusTone.warning => (
        background: const Color(0xFFFFF7ED),
        border: const Color(0xFFFED7AA),
        foreground: const Color(0xFF9A3412),
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: palette.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: palette.foreground),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: palette.foreground,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

double _cardWidth(double availableWidth) {
  if (availableWidth >= 1120) {
    return (availableWidth - 32) / 3;
  }
  if (availableWidth >= 760) {
    return (availableWidth - 16) / 2;
  }
  return availableWidth;
}
