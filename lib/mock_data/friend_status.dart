enum FriendStatus { added, notAdded }

class Friend {
  final String name;
  final String username;
  final String? imageUrl;
  final FriendStatus status;

  Friend({
    required this.name,
    required this.username,
    this.imageUrl,
    required this.status,
  });
}

List<Friend> friends = List.generate(10, (index) {
  return Friend(
    name: "Laila Ahmed $index",
    username: "LailaAhmed$index",
    imageUrl: index % 2 == 0 ? "assets/images/avatar.png" : null,
    status: index % 2 == 0 ? FriendStatus.added : FriendStatus.notAdded,
  );
});
