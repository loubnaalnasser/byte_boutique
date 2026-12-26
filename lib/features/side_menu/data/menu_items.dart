/// route == null: لا يوجد تصميم لهذه الشاشة
const menuItems = <({String icon, String title, String? route})>[
  (icon: 'profile', title: 'Profile', route: '/profile'),
  (icon: 'cart', title: 'My Cart', route: '/cart'),
  (icon: 'favorite', title: 'Favorite', route: '/favorite'),
  (icon: 'orders', title: 'Orders', route: null),
  (icon: 'notifications', title: 'Notifications', route: '/notifications'),
  (icon: 'settings', title: 'Settings', route: null),
];
