import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/features/models/notification_content.dart';

import 'package:trader_jorney/features/widgets/dialogs/confirmation_dialog.dart';
import 'package:trader_jorney/features/widgets/notification/empty_notification_state.dart';
import 'package:trader_jorney/features/widgets/notification/notification_category_header.dart';
import 'package:trader_jorney/features/widgets/notification/notification_title.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  List<NotificationItem> notifications = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    setState(() => isLoading = true);

    // Simuler un chargement (remplacer par appel réel si besoin)
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      notifications = _generateDummyNotifications();
      isLoading = false;
    });
  }

  List<NotificationItem> _generateDummyNotifications() {
    return [
      NotificationItem(
        id: '1',
        title: 'Lorem ipsu',
        message:
            'Lorem ipsum dolor sit amet consectetur. Libero nec id nulla ornare aliquam enim nunc viverra....',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        isRead: false,
        category: NotificationCategory.today,
      ),
      NotificationItem(
        id: '2',
        title: 'Lorem ipsu',
        message:
            'Lorem ipsum dolor sit amet consectetur. Libero nec id nulla ornare aliquam enim nunc viverra....',
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
        isRead: false,
        category: NotificationCategory.week,
      ),
      NotificationItem(
        id: '3',
        title: 'Lorem ipsu',
        message:
            'Lorem ipsum dolor sit amet consectetur. Libero nec id nulla ornare aliquam enim nunc viverra....',
        timestamp: DateTime.now().subtract(const Duration(days: 5)),
        isRead: false,
        category: NotificationCategory.week,
      ),
      NotificationItem(
        id: '4',
        title: 'Lorem ipsu',
        message:
            'Lorem ipsum dolor sit amet consectetur. Libero nec id nulla ornare aliquam enim nunc viverra....',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: false,
        category: NotificationCategory.week,
      ),
      NotificationItem(
        id: '5',
        title: 'Lorem ipsu',
        message:
            'Lorem ipsum dolor sit amet consectetur. Libero nec id nulla ornare aliquam enim nunc viverra....',
        timestamp: DateTime.now().subtract(const Duration(days: 30)),
        isRead: false,
        category: NotificationCategory.month,
      ),
      NotificationItem(
        id: '6',
        title: 'Lorem ipsu',
        message:
            'Lorem ipsum dolor sit amet consectetur. Libero nec id nulla ornare aliquam enim nunc viverra....',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: false,
        category: NotificationCategory.week,
      ),
      NotificationItem(
        id: '7',
        title: 'Lorem ipsu',
        message:
            'Lorem ipsum dolor sit amet consectetur. Libero nec id nulla ornare aliquam enim nunc viverra....',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: false,
        category: NotificationCategory.week,
      ),
      NotificationItem(
        id: '8',
        title: 'Lorem ipsu',
        message:
            'Lorem ipsum dolor sit amet consectetur. Libero nec id nulla ornare aliquam enim nunc viverra....',
        timestamp: DateTime.now().subtract(const Duration(days: 35)),
        isRead: false,
        category: NotificationCategory.older,
      ),
    ];
  }

  Map<NotificationCategory, List<NotificationItem>> _groupNotifications() {
    final Map<NotificationCategory, List<NotificationItem>> grouped = {};
    for (var n in notifications) {
      grouped.putIfAbsent(n.category, () => []).add(n);
    }
    return grouped;
  }

  String _getCategoryTitle(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.today:
        return 'Hier';
      case NotificationCategory.week:
        return '7 derniers jours';
      case NotificationCategory.month:
        return '30 derniers jours';
      case NotificationCategory.older:
        return 'Antérieures';
    }
  }

  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final diff = now.difference(timestamp);
    if (diff.inDays > 0) return 'Il y a ${diff.inDays} j';
    if (diff.inHours > 0) return 'Il y a ${diff.inHours} h';
    return 'Il y a ${diff.inMinutes} min';
  }

  Future<void> _showMarkAllAsReadDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => ConfirmationDialog(
        title: 'Marquer comme lu(s)',
        message: 'Marquer toutes les notifications comme lues ?',
        icon: Icons.warning_amber_outlined,
        iconColor: Colors.blue, onConfirm: () {  }, 
        onCancel: () { Navigator.of(ctx).pop();
          },
      ),
    );

    if (result == true) {
      setState(() {
        for (var n in notifications) {
          n.isRead = true;
        }
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Toutes les notifications marquées comme lues')),
        );
      }
    }
  }

  void _onNotificationTap(NotificationItem item) {
    // Exemple simple : marquer individuelle comme lue et ouvrir détail si nécessaire
    setState(() => item.isRead = true);
    // TODO: Naviguer vers le detail de notification si besoin
  }

  @override
  Widget build(BuildContext context) {
    final grouped = _groupNotifications();
    final categories = [
      NotificationCategory.today,
      NotificationCategory.week,
      NotificationCategory.month,
      NotificationCategory.older,
    ];

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Notifications', style: TextStyle(color: Colors.white)),
        actions: [
          if (notifications.isNotEmpty)
            IconButton(
              icon: Icon(Icons.check_circle_outline, color: AppTheme.primaryColor),
              onPressed: _showMarkAllAsReadDialog,
            ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: AppTheme.primaryColor))
          : notifications.isEmpty
              ? const EmptyNotificationState()
              : RefreshIndicator(
                  onRefresh: _loadNotifications,
                  color: AppTheme.primaryColor,
                  child: ListView.builder(
                    padding: EdgeInsets.all(AppTheme.spacing16),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final items = grouped[category];
                      if (items == null || items.isEmpty) return const SizedBox.shrink();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          NotificationCategoryHeader(title: _getCategoryTitle(category)),
                          Card(
                            color: AppTheme.surfaceColor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: AppTheme.spacing12, vertical: AppTheme.spacing8),
                              child: Column(
                                children: items.map((n) {
                                  return NotificationTile(
                                    title: n.title,
                                    message: n.message,
                                    timeAgo: _getTimeAgo(n.timestamp),
                                    isRead: n.isRead,
                                    onTap: () => _onNotificationTap(n),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                          SizedBox(height: AppTheme.spacing12),
                        ],
                      );
                    },
                  ),
                ),
    );
  }
}
