// Modelo para los datos del usuario de la API randomuser.me
class RandomUser {
  final String fullName;
  final String email;
  final String country;
  final String imageUrl;

  RandomUser({
    required this.fullName,
    required this.email,
    required this.country,
    required this.imageUrl,
  });

  // Convierte el JSON de la API a un objeto RandomUser
  factory RandomUser.fromJson(Map<String, dynamic> json) {
    final name = json["name"];
    final location = json["location"];
    final picture = json["picture"];

    final firstName = name["first"];
    final lastName = name["last"];
    final countryName = location["country"];
    final image = picture["large"];

    return RandomUser(
      fullName: "$firstName $lastName",
      email: json["email"],
      country: countryName,
      imageUrl: image,
    );
  }
}

