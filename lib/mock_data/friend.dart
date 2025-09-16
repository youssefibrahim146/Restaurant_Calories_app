class Friend {
  final String avatar;
  final String name;
  final String username;

  Friend({required this.avatar, required this.name, required this.username});
}

final List<Friend> friends = List.generate(
  10,
  (index) => Friend(
    avatar: 'https://i.pravatar.cc/150?img=5',
    name: 'Name $index',
    username: 'Username$index',
  ),
);
