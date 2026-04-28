class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String experience;
  final String imageUrl;
  final double rating;
  final int reviewsCount;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experience,
    required this.imageUrl,
    required this.rating,
    required this.reviewsCount,
  });
}

class TimeSlot {
  final String time;
  final bool isBooked;

  TimeSlot({
    required this.time,
    required this.isBooked,
  });
}
