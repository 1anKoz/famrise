enum GuidanceAge {
  babies,
  toddlers,
  preschoolers,
  gradeSchoolers,
  teens,
  youngAdults
}

class GuidanceAgeValues {
  static const Map<GuidanceAge, String> names = {
    GuidanceAge.babies: 'Babies',
    GuidanceAge.toddlers: 'Toddlers',
    GuidanceAge.preschoolers: 'Pre-schoolers',
    GuidanceAge.gradeSchoolers: 'Grade-schoolers',
    GuidanceAge.teens: 'Teens',
    GuidanceAge.youngAdults: 'Young Adults',
  };

  static const Map<GuidanceAge, String> imageUrls = {
    GuidanceAge.babies:
        'https://img.freepik.com/free-vector/sleeping-baby-concept-illustration_114360-8121.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
    GuidanceAge.toddlers:
        'https://img.freepik.com/free-vector/hand-drawn-illustration-children-playing-with-dough_23-2149679698.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
    GuidanceAge.preschoolers:
        'https://img.freepik.com/free-vector/kids-playing-with-dolls-concept-illustration_114360-3014.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
    GuidanceAge.gradeSchoolers:
        'https://img.freepik.com/free-vector/recess-concept-illustration_114360-5908.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
    GuidanceAge.teens:
        'https://img.freepik.com/free-vector/young-people_23-2148446951.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
    GuidanceAge.youngAdults:
        'https://img.freepik.com/free-vector/illustration-young-people_52683-34426.jpg?ga=GA1.1.1254697672.1743771147&semt=ais_hybrid&w=740',
  };
}
