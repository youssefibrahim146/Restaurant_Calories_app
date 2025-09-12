class Story {
  final String name;
  final String imageUrl;

  Story({required this.name, required this.imageUrl});
}

List<Story> stories = List.generate(10, (index) {
  return Story(name: "Person $index", imageUrl: "assets/images/download.jpeg");
});
