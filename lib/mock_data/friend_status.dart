enum FriendStatus { added, notAdded }

class FriendStatusModel {
  final String name;
  final String username;
  final String? imageUrl;
  final FriendStatus status;

  FriendStatusModel({
    required this.name,
    required this.username,
    this.imageUrl,
    required this.status,
  });
}

List<FriendStatusModel> friends = List.generate(10, (index) {
  return FriendStatusModel(
    name: "Laila Ahmed $index",
    username: "LailaAhmed$index",
    imageUrl: index % 2 == 0 ? "assets/images/avatar.png" : null,
    status: index % 2 == 0 ? FriendStatus.added : FriendStatus.notAdded,
  );
});
