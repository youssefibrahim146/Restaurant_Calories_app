class Story {
  final String name;
  final String imageUrl;
  final String title;

  Story({required this.name, required this.title, required this.imageUrl});
}

List<Story> stories = List.generate(10, (index) {
  return Story(
    name: "Person $index",
    title: "burger vibes 🍔 10/10 @MacDonald’s",
    imageUrl: "assets/images/caribou.jpg",
  );
});
