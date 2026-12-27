// TODO(API): توحيد صيغة استجابة الإشعارات مع الفريق قبل الربط
enum NotificationType { purchase, offer }

class NotificationModel {
  final String id;
  final NotificationType type;
  final String title;
  final String? description;
  final String imageUrl;
  final String timeAgo;
  final double? newPrice;
  final double? oldPrice;
  final bool isHighlighted;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.timeAgo,
    this.newPrice,
    this.oldPrice,
    this.isHighlighted = false,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final rawType = (json['type'] ?? '').toString().toLowerCase();
    return NotificationModel(
      id: (json['id'] ?? '').toString(),
      type: rawType == 'purchase'
          ? NotificationType.purchase
          : NotificationType.offer,
      title: (json['title'] ?? '') as String,
      description: json['description'] as String?,
      imageUrl: (json['imageUrl'] ?? json['image'] ?? '') as String,
      timeAgo: (json['timeAgo'] ?? '') as String,
      newPrice: (json['newPrice'] as num?)?.toDouble(),
      oldPrice: (json['oldPrice'] as num?)?.toDouble(),
      isHighlighted: (json['isHighlighted'] ?? false) as bool,
    );
  }
}
